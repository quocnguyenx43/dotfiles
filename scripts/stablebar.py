#!/usr/bin/env python3
# Set up what StableBar's config.json cannot: Store packages, agent hooks, the login item and the menu bar icon.
from __future__ import annotations

import json
import shutil
import subprocess
import sys
from pathlib import Path
from typing import Any

HOME = Path.home()
APP = Path("/Applications/StableBar.app")
BINARY = APP / "Contents/MacOS/StableBar"
CONFIG = HOME / ".config/stablebar/config.json"

# The events that StableBar's own Connect button uses (AgentKind.swift, v0.26.0).
CLAUDE_EVENTS = [
    "SessionStart",
    "UserPromptSubmit",
    "PermissionRequest",
    "PostToolUse",
    "PostToolUseFailure",
    "Notification",
    "Stop",
    "StopFailure",
    "SubagentStart",
    "SubagentStop",
    "SessionEnd",
]
CODEX_EVENTS = [
    "SessionStart",
    "UserPromptSubmit",
    "PermissionRequest",
    "PostToolUse",
    "Stop",
    "SubagentStart",
    "SubagentStop",
    "SessionEnd",
]
ANTIGRAVITY_EVENTS = ["SessionStart", "PreInvocation", "PreToolUse", "PostToolUse", "Stop"]
ANTIGRAVITY_MATCHERS = {"PreToolUse": "ask_question", "PostToolUse": "*"}


def hook_command(agent: str) -> str:
    """Return the command that reports an agent's events to the bar."""
    return f"'{BINARY}' hook {agent}"


def read_json(path: Path) -> dict[str, Any]:
    """Return the JSON object in a file, or an empty one when there is no file."""
    return json.loads(path.read_text()) if path.exists() else {}


def write_json(path: Path, data: dict[str, Any]) -> None:
    """Replace a JSON file in one step and keep its permissions."""
    path.parent.mkdir(parents=True, exist_ok=True)
    temporary = path.with_name(path.name + ".stablebar-tmp")
    temporary.write_text(json.dumps(data, indent=2, ensure_ascii=False) + "\n")
    if path.exists():
        shutil.copymode(path, temporary)
    temporary.replace(path)


def add_hook(hooks: dict[str, Any], event: str, command: str) -> None:
    """Add a command to an event, unless the event already runs it."""
    groups = hooks.setdefault(event, [])
    if any(hook.get("command") == command for group in groups for hook in group.get("hooks", [])):
        return
    handler: dict[str, Any] = {"type": "command", "command": command}
    if event == "PermissionRequest":
        handler["timeout"] = 7200  # It waits for an answer on the bar.
    groups.append({"hooks": [handler]})


def install_packages() -> None:
    """Install the theme and the packages that config.json names, at the versions it names."""
    config = read_json(CONFIG)
    for package in [config["theme"], *config["packages"]]:
        name, version = package["id"], package["version"]
        if (CONFIG.parent / "packages" / name / version).exists():
            continue
        # config.json does not load until its packages exist, so install through an empty one beside it.
        bootstrap = CONFIG.with_name("bootstrap.json")
        write_json(bootstrap, {"widgets": []})
        try:
            command = [BINARY, "--config", bootstrap, "--install-package", name]
            subprocess.run(command, check=True, stdout=subprocess.DEVNULL)
        finally:
            bootstrap.unlink()
        if not (CONFIG.parent / "packages" / name / version).exists():
            sys.exit(f"The Store no longer has {name} {version}: update macos/stablebar/config.json")


def connect_claude() -> None:
    """Report Claude Code sessions to the Agents widget."""
    path = HOME / ".claude/settings.json"
    settings = read_json(path)
    hooks = settings.setdefault("hooks", {})
    for event in CLAUDE_EVENTS:
        add_hook(hooks, event, hook_command("claude"))
    write_json(path, settings)


def connect_codex() -> None:
    """Report Codex sessions to the Agents widget."""
    path = HOME / ".codex/hooks.json"
    settings = read_json(path)
    for event in CODEX_EVENTS:
        add_hook(settings.setdefault("hooks", {}), event, hook_command("codex"))
    write_json(path, settings)
    trust_codex_hooks(path)


def trust_codex_hooks(path: Path) -> None:
    """Trust StableBar's hooks in Codex, as its /hooks command does. Other hooks keep their state."""
    with subprocess.Popen(
        ["codex", "app-server"], stdin=subprocess.PIPE, stdout=subprocess.PIPE, stderr=subprocess.DEVNULL, text=True
    ) as server:
        assert server.stdin and server.stdout

        def call(number: int, method: str, params: dict[str, Any]) -> dict[str, Any]:
            """Send one request and return its result."""
            print(json.dumps({"id": number, "method": method, "params": params}), file=server.stdin, flush=True)
            for line in server.stdout:
                reply = json.loads(line)
                if reply.get("id") == number:
                    if "error" in reply:
                        sys.exit(f"Codex {method}: {reply['error']}")
                    return reply["result"]
            sys.exit(f"Codex stopped before it answered {method}")

        call(1, "initialize", {"clientInfo": {"name": "dotfiles", "version": "1"}})
        print(json.dumps({"method": "initialized"}), file=server.stdin, flush=True)
        listed = call(2, "hooks/list", {"cwds": [str(HOME)]})
        ours = [
            hook
            for entry in listed["data"]
            for hook in entry["hooks"]
            if hook["key"].startswith(f"{path}:") and hook.get("command") == hook_command("codex")
        ]
        if len(ours) != len(CODEX_EVENTS):
            sys.exit(f"Codex lists {len(ours)} of {len(CODEX_EVENTS)} StableBar hooks: trust them with /hooks in Codex")
        state = {
            hook["key"]: {"trusted_hash": hook["currentHash"]} for hook in ours if hook["trustStatus"] != "trusted"
        }
        if state:
            edit = {"keyPath": "hooks.state", "value": state, "mergeStrategy": "upsert"}
            call(3, "config/batchWrite", {"edits": [edit], "reloadUserConfig": True})
        server.terminate()


def connect_antigravity() -> None:
    """Report Antigravity CLI sessions to the Agents widget."""
    path = HOME / ".gemini/config/hooks.json"
    settings = read_json(path)
    hook = {"type": "command", "command": hook_command("antigravity")}
    settings["stablebar"] = {
        event: [{"matcher": ANTIGRAVITY_MATCHERS[event], "hooks": [hook]} if event in ANTIGRAVITY_MATCHERS else hook]
        for event in ANTIGRAVITY_EVENTS
    }
    write_json(path, settings)


def open_at_login() -> None:
    """Add StableBar to the login items, unless it is there."""
    script = f'''tell application "System Events" to if not (exists login item "StableBar") then \
make login item at end with properties {{path:"{APP}", hidden:false}}'''
    subprocess.run(["osascript", "-e", script], check=True, stdout=subprocess.DEVNULL)


def hide_menu_bar_icon() -> None:
    """Hide StableBar's own icon in the macOS menu bar, from its next launch."""
    command = ["defaults", "write", "org.stablebar.app", "NSStatusItem VisibleCC Item-0", "-bool", "false"]
    subprocess.run(command, check=True)


def main() -> None:
    """Run each step for the agents that this Mac has."""
    if not BINARY.exists():
        sys.exit("skip: StableBar is not installed")
    install_packages()
    for command, connect in (("claude", connect_claude), ("codex", connect_codex), ("agy", connect_antigravity)):
        if shutil.which(command):
            connect()
            print(f"connected: {command}")
    open_at_login()
    hide_menu_bar_icon()


if __name__ == "__main__":
    main()

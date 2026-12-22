#!/usr/bin/env bash
# Agent Reach: CLI (uv tool) + SKILL.md for each agent it detects.
# Called by `make agents`, or run standalone: <script> install|uninstall [--dry-run].
#
# Usage: agent-reach.sh install|uninstall [--dry-run]
#
# The skill is off globally via skillOverrides in common/claude/settings.json.
# Enable per project: {"skillOverrides": {"agent-reach": "on"}} in <project>/.claude/settings.json.
# ~/.agent-reach (config, cookies) is never touched here.

set -u

URL="https://github.com/Panniantong/agent-reach/archive/main.zip"
DRY="${DRY:-0}"
ACTION="${1:-}"
export PATH="$HOME/.local/bin:$PATH"

[[ "${2:-}" == "--dry-run" ]] && DRY=1

# Agent Reach <= 1.5 has `skill --install|--uninstall`; later versions place the
# skill in `setup` and have `skill link|unlink <skills-dir>`.
old_cli() {
    agent-reach skill --help 2>&1 | grep -q -- '--install'
}

run() {
    if [[ $DRY -eq 1 ]]; then
        echo "  [dry-run] $*"
    else
        "$@"
    fi
}

case "$ACTION" in
install)
    if command -v agent-reach >/dev/null 2>&1; then
        echo "  = ok: agent-reach CLI"
    else
        run uv tool install "$URL"
    fi
    if old_cli; then
        run agent-reach skill --install
    else
        run agent-reach setup
    fi
    ;;
uninstall)
    if command -v agent-reach >/dev/null 2>&1; then
        if old_cli; then
            run agent-reach skill --uninstall
        else
            for d in "$HOME/.claude/skills" "$HOME/.agents/skills"; do
                [[ -e "$d/agent-reach" ]] && run agent-reach skill unlink "$d"
            done
        fi
        run uv tool uninstall agent-reach
    else
        echo "  = ok: agent-reach not installed"
    fi
    ;;
*)
    echo "Usage: $0 install|uninstall [--dry-run]"
    exit 1
    ;;
esac

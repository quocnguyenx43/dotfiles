#!/usr/bin/env bash
# Agent Reach: CLI (uv tool) + SKILL.md for each agent it detects.
# Called by scripts/agents.sh, or run standalone.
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
    run agent-reach skill --install
    ;;
uninstall)
    if command -v agent-reach >/dev/null 2>&1; then
        run agent-reach skill --uninstall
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

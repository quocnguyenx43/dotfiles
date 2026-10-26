#!/usr/bin/env bash
# REA (Reverse Engineer Anything): CLI (npm global) + SKILL.md for Claude Code only.
# Called by scripts/agents.sh, or run standalone.
#
# Usage: rea.sh install|uninstall [--dry-run]
#
# Needs Node >= 22.23.4 (fnm default). No MCP server is registered here.
# The skill is off globally via skillOverrides in common/claude/settings.json.
# Enable per project, from the project dir:
#   1. {"skillOverrides": {"reverse-engineer-anything": "on"}} in <project>/.claude/settings.json
#   2. claude mcp add --scope local rea -- rea mcp
# Disable per project: claude mcp remove --scope local rea (from the project dir).

set -u

DRY="${DRY:-0}"
ACTION="${1:-}"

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
    if command -v rea >/dev/null 2>&1; then
        echo "  = ok: rea CLI"
    else
        run npm install --global rea-agents
    fi
    run rea setup --skill-client claude_code --yes
    ;;
uninstall)
    if command -v rea >/dev/null 2>&1; then
        run rea uninstall
        run npm uninstall --global rea-agents
    else
        echo "  = ok: rea not installed"
    fi
    ;;
*)
    echo "Usage: $0 install|uninstall [--dry-run]"
    exit 1
    ;;
esac

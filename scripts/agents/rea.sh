#!/usr/bin/env bash
# REA (Reverse Engineer Anything): CLI (npm global) + SKILL.md for Claude Code only.
# Called by `make agents`, or run standalone: <script> install|uninstall [--dry-run].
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

# REA refuses odd Node majors (e.g. 23), so put fnm's Node 22 first in PATH
# instead of whatever node the calling shell finds (/usr/local, Homebrew).
if command -v fnm >/dev/null 2>&1; then
    eval "$(fnm env --shell bash)"
    fnm use --install-if-missing 22 >/dev/null || exit 1
else
    echo "  ! fnm not found; using $(node --version 2>/dev/null || echo 'no node')"
fi

case "$ACTION" in
install)
    # `rea --version` (not `command -v`) also catches a broken global install
    # (ERR_MODULE_NOT_FOUND), and reinstalls it.
    if rea --version >/dev/null 2>&1; then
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

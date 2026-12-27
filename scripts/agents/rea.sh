#!/usr/bin/env bash
# REA: reverse engineering CLI (npm) and its skill, for Claude Code only.
# The skill is off globally (skillOverrides in common/claude/settings.json). To enable it in a
# project, set "reverse-engineer-anything" to "on" in the skillOverrides of
# <project>/.claude/settings.json, then: claude mcp add --scope local rea -- rea mcp
source "$(dirname "${BASH_SOURCE[0]}")/common.sh"

# REA refuses odd Node versions, so use fnm's Node 22 and not the Node of the calling shell.
use_node_22() {
    has fnm || return 0
    eval "$(fnm env --shell bash)"
    fnm use --install-if-missing 22 >/dev/null
}

tool_install() {
    use_node_22 || return
    # --version also catches a broken install, which `has` does not.
    rea --version >/dev/null 2>&1 || run npm install --global rea-agents || return
    run rea setup --skill-client claude_code --yes
}

tool_uninstall() {
    use_node_22 || return
    has rea || return 0
    run rea uninstall
    run npm uninstall --global rea-agents
}

main "$@"

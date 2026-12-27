#!/usr/bin/env bash
# Agent Reach: web research CLI (uv) and its skill. ~/.agent-reach is never touched.
# The skill is off globally (skillOverrides in common/claude/settings.json). To enable it in a
# project, set "agent-reach" to "on" in the skillOverrides of <project>/.claude/settings.json.
source "$(dirname "${BASH_SOURCE[0]}")/common.sh"

# Up to 1.5 the CLI has `skill --install`; later versions have `setup` and `skill unlink`.
is_old() { [[ "$(agent-reach skill --help 2>&1)" == *--install* ]]; }

tool_install() {
    has agent-reach || run uv tool install https://github.com/Panniantong/agent-reach/archive/main.zip || return
    if is_old; then run agent-reach skill --install; else run agent-reach setup; fi
}

tool_uninstall() {
    has agent-reach || return 0
    if is_old; then
        run agent-reach skill --uninstall
    else
        for dir in ~/.claude/skills ~/.agents/skills; do
            [[ ! -e "$dir/agent-reach" ]] || run agent-reach skill unlink "$dir"
        done
    fi
    run uv tool uninstall agent-reach
}

main "$@"

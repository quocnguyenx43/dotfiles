#!/usr/bin/env bash
# Install or remove every agent tool in scripts/agents.
# Usage: agents.sh install|uninstall [--dry-run]
set -uo pipefail
: "${1:?usage: agents.sh install|uninstall [--dry-run]}"
cd "$(dirname "${BASH_SOURCE[0]}")/agents" || exit

# One failed tool does not stop the others. Show the output only for a failure or a dry run.
status=0
for tool in agent-reach gog rea; do
    if output="$("./$tool.sh" "$@" 2>&1)"; then
        echo "ok: $tool"
        [[ "${2:-}" != --dry-run ]] || echo "$output"
    else
        echo "FAILED: $tool"
        echo "$output"
        status=1
    fi
done
exit $status

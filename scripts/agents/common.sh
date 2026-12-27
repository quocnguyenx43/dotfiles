#!/usr/bin/env bash
# Shared by the tool files in this folder. Each one defines tool_install and
# tool_uninstall, then calls: main "$@"
# Usage of every tool file: <tool>.sh install|uninstall [--dry-run]
set -uo pipefail
export PATH="$HOME/.local/bin:$PATH"

dry="${2:-}"

has() { command -v "$1" >/dev/null 2>&1; }

# Run a command, or only print it in a dry run.
run() {
    if [[ "$dry" == --dry-run ]]; then echo "  [dry-run] $*"; else "$@"; fi
}

main() {
    case "${1:-}" in
    install | uninstall) "tool_$1" ;;
    *)
        echo "Usage: $0 install|uninstall [--dry-run]" >&2
        exit 1
        ;;
    esac
}

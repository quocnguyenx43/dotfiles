#!/usr/bin/env bash
# Anatomy: isometric machine/system illustration skill (git clone into Claude's skills dir).
# Called by scripts/agents.sh, or run standalone.
#
# Usage: anatomy.sh install|uninstall [--dry-run]
#
# Upstream is a plain Agent Skill (no plugin manifest), so it is cloned, not enabled via enabledPlugins.
# Update: re-run install (git pull --ff-only).

set -u

REPO="https://github.com/wheresryan22/anatomy.git"
DEST="$HOME/.claude/skills/anatomy"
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
    if [[ -d "$DEST/.git" ]]; then
        run git -C "$DEST" pull --ff-only --quiet
        echo "  = ok: anatomy skill"
    elif [[ -e "$DEST" ]]; then
        echo "  ! skip: $DEST exists and is not a git clone"
    else
        run git clone --depth 1 "$REPO" "$DEST"
    fi
    ;;
uninstall)
    if [[ -d "$DEST/.git" ]]; then
        run rm -rf "$DEST"
    else
        echo "  = ok: anatomy not installed"
    fi
    ;;
*)
    echo "Usage: $0 install|uninstall [--dry-run]"
    exit 1
    ;;
esac

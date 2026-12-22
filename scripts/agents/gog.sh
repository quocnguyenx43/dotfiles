#!/usr/bin/env bash
# gogcli: Google Workspace CLI `gog` (GitHub release binary) + the umbrella `gog` skill for Claude Code only.
# Called by `make agents`, or run standalone: <script> install|uninstall [--dry-run].
#
# Usage: gog.sh install|uninstall [--dry-run]
#
# Upstream has no plugin manifest, so the skill is downloaded, not enabled via enabledPlugins.
# Only .agents/skills/gog is installed; the 31 per-service skills are skipped.
# No MCP server is registered here. Enable per project, from the project dir:
#   claude mcp add --scope local gog -- gog mcp
# Auth (once, by hand): gog auth add <email> --services <list>
# Release binary, not Homebrew: the tap formula needs current Command Line Tools.
# Update: rm ~/.local/bin/gog, then re-run install.

set -u

URL="https://codeload.github.com/openclaw/gogcli/tar.gz/main"
RELEASES="https://github.com/openclaw/gogcli/releases/latest/download"
BIN="$HOME/.local/bin/gog"
DEST="$HOME/.claude/skills/gog"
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
    if command -v gog >/dev/null 2>&1; then
        echo "  = ok: gog CLI"
    elif [[ $DRY -eq 1 ]]; then
        echo "  [dry-run] download latest gog release -> $BIN"
    else
        arch=$(uname -m)
        [[ "$arch" == "x86_64" ]] && arch="amd64"
        version=$(curl -fsSL https://api.github.com/repos/openclaw/gogcli/releases/latest | jq -r .tag_name)
        asset="gogcli_${version#v}_darwin_${arch}.tar.gz"
        tmp=$(mktemp -d)
        curl -fsSL -o "$tmp/$asset" "$RELEASES/$asset"
        curl -fsSL -o "$tmp/checksums.txt" "$RELEASES/checksums.txt"
        if (cd "$tmp" && grep " $asset\$" checksums.txt | shasum -a 256 -c - >/dev/null); then
            mkdir -p "$(dirname "$BIN")"
            tar -xzf "$tmp/$asset" -C "$tmp" gog
            mv "$tmp/gog" "$BIN"
            chmod +x "$BIN"
            echo "  + gog $version -> $BIN"
        else
            echo "  ! skip: checksum mismatch for $asset"
        fi
        rm -rf "$tmp"
    fi
    if [[ -e "$DEST" && ! -f "$DEST/SKILL.md" ]]; then
        echo "  ! skip: $DEST exists and is not a skill"
    elif [[ $DRY -eq 1 ]]; then
        echo "  [dry-run] download .agents/skills/gog -> $DEST"
    else
        mkdir -p "$DEST"
        curl -fsSL "$URL" | tar -xz -C "$DEST" --strip-components=4 gogcli-main/.agents/skills/gog
        echo "  = ok: gog skill"
    fi
    ;;
uninstall)
    if [[ -f "$DEST/SKILL.md" ]]; then
        run rm -rf "$DEST"
    fi
    if [[ -f "$BIN" ]]; then
        run rm "$BIN"
    else
        echo "  = ok: gog not installed"
    fi
    ;;
*)
    echo "Usage: $0 install|uninstall [--dry-run]"
    exit 1
    ;;
esac

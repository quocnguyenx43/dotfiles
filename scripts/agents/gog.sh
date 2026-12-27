#!/usr/bin/env bash
# gog: Google Workspace CLI and its skill, for Claude Code only.
# Release binary, not Homebrew: the formula needs current Command Line Tools.
# Log in once by hand: gog auth add <email> --services <list>
# To update: rm ~/.local/bin/gog, then install again.
# MCP server, per project: claude mcp add --scope local gog -- gog mcp
source "$(dirname "${BASH_SOURCE[0]}")/common.sh"

download_cli() {
    local url=https://github.com/openclaw/gogcli/releases/latest/download tmp version asset
    version="$(curl -fsSL https://api.github.com/repos/openclaw/gogcli/releases/latest | jq -r .tag_name)" || return
    asset="gogcli_${version#v}_darwin_$(uname -m | sed s/x86_64/amd64/).tar.gz"
    tmp="$(mktemp -d)" || return
    (cd "$tmp" &&
        curl -fsSL -O "$url/$asset" -O "$url/checksums.txt" &&
        grep " $asset\$" checksums.txt | shasum -a 256 -c - &&
        tar -xzf "$asset" gog &&
        mkdir -p ~/.local/bin &&
        install -m 755 gog ~/.local/bin/gog)
    local result=$?
    rm -rf "$tmp"
    return "$result"
}

download_skill() {
    mkdir -p ~/.claude/skills/gog
    curl -fsSL https://codeload.github.com/openclaw/gogcli/tar.gz/main |
        tar -xz -C ~/.claude/skills/gog --strip-components=4 gogcli-main/.agents/skills/gog
}

tool_install() { { has gog || run download_cli; } && run download_skill; }
tool_uninstall() { run rm -rf ~/.claude/skills/gog ~/.local/bin/gog; }

main "$@"

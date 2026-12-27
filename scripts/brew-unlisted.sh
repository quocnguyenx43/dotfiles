#!/usr/bin/env bash
# List the Homebrew packages that are installed but not named in a Brewfile.
# A name in a Brewfile comment counts as listed, so that is how to leave one out on purpose.
set -euo pipefail

here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
files=("$here/../Brewfile")
work="${DOTFILES_PRIVATE:-$here/../../dotfiles-private}/work/Brewfile"
[[ ! -f "$work" ]] || files+=("$work")

installed="$(brew leaves --installed-on-request && brew list --cask -1)"
# shellcheck disable=SC2001 # one name per line needs sed
unlisted="$(comm -23 <(sed 's#.*/##' <<<"$installed" | sort -u) <(cat "${files[@]}" | tr -cs 'A-Za-z0-9@._+-' '\n' | sort -u))"

[[ -z "$unlisted" ]] || echo "Not in a Brewfile: ${unlisted//$'\n'/ }"

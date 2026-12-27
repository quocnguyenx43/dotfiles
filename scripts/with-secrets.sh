#!/usr/bin/env bash
# Run a command with only the keys that secret-profiles.conf lists for a profile.
# Usage: with-secrets.sh <profile> <command> [args...]
set -euo pipefail

here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
keys="${DOTFILES_PRIVATE:-$here/../../dotfiles-private}/keys"
profile="${1:?usage: with-secrets.sh <profile> <command> [args...]}"
shift

names="$(sed -n "s/^$profile *= *//p" "$here/../secret-profiles.conf")"
[[ -n "$names" ]] || {
    echo "error: no profile '$profile' in $here/../secret-profiles.conf" >&2; exit 1
}

for name in $names; do
    value="$(dotenvx get "$name" -f "$keys/.env.encrypted" -fk "$keys/.env.keys")"
    [[ -n "$value" ]] || {
        echo "error: no key '$name' in $keys/.env.encrypted" >&2; exit 1
    }
    export "$name=$value"
done

exec "$@"

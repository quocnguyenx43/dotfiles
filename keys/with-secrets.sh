#!/usr/bin/env bash
# Run a command with ONLY a selected subset of secrets injected from
# keys/.env.encrypted (decrypted in memory by dotenvx — no plaintext .env is
# ever written to disk, and unrelated secrets are never decrypted).
#
# keys/.env.encrypted in dotfiles-private is the single source of truth for all secrets.
# keys/profiles.conf decides which secrets each profile is allowed to see.
#
# Usage:
#   ./keys/with-secrets.sh <profile> [--] <command> [args...]
#
# Example (DeepSeek Harness, web profile):
#   ./keys/with-secrets.sh dsh dsh web
set -euo pipefail

ROOT="${DOTFILES_PRIVATE:-$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)/dotfiles-private}"
ENC="$ROOT/keys/.env.encrypted"
KEYS="$ROOT/keys/.env.keys"
PROFILES="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/profiles.conf"

if ! command -v dotenvx >/dev/null 2>&1; then
  echo "error: dotenvx not found. Install it:" >&2
  echo "  brew install dotenvx/brew/dotenvx   # or: npm i -g @dotenvx/dotenvx" >&2
  exit 1
fi
[ -f "$ENC" ]      || { echo "error: $ENC not found (run ./keys/encrypt.sh first)." >&2; exit 1; }
[ -f "$KEYS" ]     || { echo "error: $KEYS not found — cannot decrypt secrets." >&2; exit 1; }
[ -f "$PROFILES" ] || { echo "error: $PROFILES not found." >&2; exit 1; }

PROFILE="${1:-}"
if [ -z "$PROFILE" ]; then
  echo "usage: ./keys/with-secrets.sh <profile> [--] <command> [args...]" >&2
  exit 1
fi
shift
[ "${1:-}" = "--" ] && shift
if [ -z "${1:-}" ]; then
  echo "error: no command given after profile '$PROFILE'." >&2
  exit 1
fi

# Resolve the allowlist for this profile from profiles.conf.
# Match "<profile> = ...", strip the "name =" prefix, leave space-separated names.
allow="$(sed -n "s/^[[:space:]]*${PROFILE}[[:space:]]*=[[:space:]]*//p" "$PROFILES" | head -n1)"
if [ -z "$allow" ]; then
  echo "error: profile '$PROFILE' not defined in $PROFILES." >&2
  exit 1
fi

# Inject only the allowlisted keys that actually exist in the encrypted file.
# `dotenvx get KEY` prints the decrypted value to stdout (empty + rc 0 when the
# key is absent), so missing keys are silently skipped.
env_kv=()
injected=0
for key in $allow; do
  val="$(dotenvx get "$key" -f "$ENC" -fk "$KEYS" 2>/dev/null || true)"
  if [ -n "$val" ]; then
    env_kv+=("$key=$val")
    injected=$((injected + 1))
  fi
done

if [ "$injected" -eq 0 ]; then
  echo "[with-secrets] WARNING: profile '$PROFILE' matched no keys present in $ENC." >&2
fi

# ${env_kv[@]+...} guards the empty-array case under `set -u` (macOS bash 3.2).
exec env ${env_kv[@]+"${env_kv[@]}"} "$@"

#!/usr/bin/env bash
# Encrypt the plaintext values in .env.encrypted, in place.

set -euo pipefail

ROOT="${DOTFILES_PRIVATE:-$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)/dotfiles-private}/keys"
cd "$ROOT"

if ! command -v dotenvx >/dev/null 2>&1; then
  echo "error: dotenvx not found. Install it:" >&2
  echo "  brew install dotenvx/brew/dotenvx   # or: npm i -g @dotenvx/dotenvx" >&2
  exit 1
fi

if [ ! -f .env.encrypted ]; then
  if [ -f .env.example ]; then
    cp .env.example .env.encrypted
    echo "No .env.encrypted found — created one from .env.example."
    echo "Fill in your secrets in .env.encrypted, then run this script again."
    exit 1
  fi
  echo "error: .env.encrypted not found (and no .env.example to bootstrap from)." >&2
  exit 1
fi

# Fail closed: never write a plaintext secret file that Git can commit.
if git rev-parse --is-inside-work-tree >/dev/null 2>&1 && ! git check-ignore -q .env.keys; then
  echo "error: .env.keys is not ignored by Git in $ROOT - add it to .gitignore first." >&2
  exit 1
fi

dotenvx encrypt -f .env.encrypted -fk .env.keys

echo
echo "✓ .env.encrypted encrypted in place — safe to commit."
echo "  Keep .env.keys private (already gitignored)."

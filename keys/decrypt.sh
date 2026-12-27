#!/usr/bin/env bash
# Reveal secrets: decrypt .env.encrypted -> .env (plaintext, gitignored) so
# tools can read them / you can inspect values.

set -euo pipefail

ROOT="${DOTFILES_PRIVATE:-$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)/dotfiles-private}/keys"
cd "$ROOT"

if ! command -v dotenvx >/dev/null 2>&1; then
  echo "error: dotenvx not found. Install it:" >&2
  echo "  brew install dotenvx/brew/dotenvx   # or: npm i -g @dotenvx/dotenvx" >&2
  exit 1
fi

if [ ! -f .env.encrypted ]; then
  echo "error: .env.encrypted not found." >&2
  exit 1
fi

if [ ! -f .env.keys ]; then
  echo "error: .env.keys not found — cannot decrypt." >&2
  echo "  This file is private and never committed; copy it from your secure backup." >&2
  exit 1
fi

# Fail closed: never write a plaintext secret file that Git can commit.
if git rev-parse --is-inside-work-tree >/dev/null 2>&1 && ! git check-ignore -q .env; then
  echo "error: .env is not ignored by Git in $ROOT - add it to .gitignore first." >&2
  exit 1
fi

dotenvx decrypt -f .env.encrypted -fk .env.keys --stdout > .env

echo "✓ Decrypted to .env (plaintext, gitignored)."

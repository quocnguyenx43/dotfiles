#!/usr/bin/env bash
# Link ~/.agents (single source of truth) into each agent's native location.
# ~/.agents itself is installed by the normal stow pipeline (common/agents).
#
# Usage: agents.sh [--unlink] [--dry-run]
#
# Scope: user instruction, skills, rules, subagents. Nothing else.
# Never overwrites a real file/dir; only creates, replaces, or removes symlinks
# that point into ~/.agents.
#
# Flow: common/agents/X is stowed to ~/.agents/X, then linked to each agent:
#
#   1. Instruction
#      common/agents/AGENTS.md
#        -> ~/.claude/CLAUDE.md
#        -> ~/.codex/AGENTS.md
#        -> ~/.gemini/GEMINI.md                    (Antigravity)
#        -> Cursor: none (UI User Rules only)
#
#   2. Skills (per skill dir)
#      common/agents/skills/<n>/
#        -> ~/.claude/skills/<n>
#        -> ~/.codex/skills/<n>
#        -> ~/.cursor/skills/<n>
#        -> ~/.gemini/config/skills/<n>            (Antigravity IDE)
#        -> ~/.gemini/antigravity-cli/skills/<n>   (Antigravity CLI)
#
#   3. Rules (per file)
#      common/agents/rules/<r>.md
#        -> ~/.claude/rules/<r>.md
#        -> Codex, Cursor: none (they read rules via the AGENTS.md pointer)
#        -> Antigravity: not linked yet. Its global dirs are
#           ~/.gemini/config/rules and ~/.gemini/antigravity-cli/rules, but
#           files need a `trigger:` frontmatter key first.
#
#   4. Agents (per file; source dir not created yet)
#      common/agents/agents/<a>.md
#        -> ~/.claude/agents/<a>.md
#        -> ~/.cursor/agents/<a>.md
#        -> Codex: none (needs TOML). Antigravity: none.

set -u

SRC="$HOME/.agents"
MODE=link
DRY=0

for arg in "$@"; do
    case "$arg" in
    --unlink) MODE=unlink ;;
    --dry-run) DRY=1 ;;
    *)
        echo "Usage: $0 [--unlink] [--dry-run]"
        exit 1
        ;;
    esac
done

run() {
    if [[ $DRY -eq 1 ]]; then
        echo "  [dry-run] $*"
    else
        "$@"
    fi
}

# link_one <source> <link>
link_one() {
    local src="$1" dst="$2"

    if [[ -e "$dst" && ! -L "$dst" ]]; then
        echo "  ! skip (real file/dir, not a symlink): $dst"
        return
    fi
    if [[ -L "$dst" && "$(readlink "$dst")" == "$src" ]]; then
        echo "  = ok: $dst"
        return
    fi
    run mkdir -p "$(dirname "$dst")"
    run ln -sfn "$src" "$dst"
    echo "  + $dst -> $src"
}

# prune <dir>: remove our symlinks in <dir>. Link mode: dangling ones only. Unlink mode: all.
prune() {
    local dir="$1" l
    [[ -d "$dir" ]] || return 0
    for l in "$dir"/* "$dir"/.[!.]*; do
        [[ -L "$l" ]] || continue
        [[ "$(readlink "$l")" == "$SRC"/* ]] || continue
        if [[ "$MODE" == unlink || ! -e "$l" ]]; then
            run rm "$l"
            echo "  - removed: $l"
        fi
    done
}

# sync_instruction <target_file>...: ~/.agents/AGENTS.md under each agent's own filename.
sync_instruction() {
    local src="$SRC/AGENTS.md" dst
    echo "instruction: $src"
    for dst in "$@"; do
        if [[ "$MODE" == unlink ]]; then
            if [[ -L "$dst" && "$(readlink "$dst")" == "$src" ]]; then
                run rm "$dst"
                echo "  - removed: $dst"
            fi
        else
            link_one "$src" "$dst"
        fi
    done
}

# sync_set <src_dir> <target_dir>...: one symlink per entry of <src_dir>.
# Valid entry = file (rule/agent) or dir containing SKILL.md (skill). A dangling
# entry (stale stow leftover) is skipped.
sync_set() {
    local src_dir="$1" tgt e
    shift
    for tgt in "$@"; do
        echo "$src_dir -> $tgt"
        prune "$tgt"
        [[ "$MODE" == unlink ]] && continue
        for e in "$src_dir"/*; do
            [[ -f "$e" || -f "$e/SKILL.md" ]] || continue
            link_one "$e" "$tgt/$(basename "$e")"
        done
    done
}

# Instruction filename convention per agent. Cursor: no global file, ignored.
sync_instruction \
    "$HOME/.claude/CLAUDE.md" \
    "$HOME/.codex/AGENTS.md" \
    "$HOME/.gemini/GEMINI.md"

# Skills. Antigravity IDE and CLI have separate global dirs.
sync_set "$SRC/skills" \
    "$HOME/.claude/skills" \
    "$HOME/.codex/skills" \
    "$HOME/.cursor/skills" \
    "$HOME/.gemini/config/skills" \
    "$HOME/.gemini/antigravity-cli/skills"

# Rules. Claude only for now: Codex ~/.codex/rules is exec-policy (Starlark) and
# Cursor has no global rules file. Antigravity is pending (see header).
sync_set "$SRC/rules" \
    "$HOME/.claude/rules"

# Subagents. Markdown format: Claude and Cursor only (Codex uses TOML).
sync_set "$SRC/agents" \
    "$HOME/.claude/agents" \
    "$HOME/.cursor/agents"

# Agent tools: scripts/agents/<tool>.sh, each takes install|uninstall.
# link -> install, unlink -> uninstall. Runs last so unlink prunes symlinks first.
TOOLS_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/agents"
ACTION=install
[[ "$MODE" == unlink ]] && ACTION=uninstall
for tool in "$TOOLS_DIR"/*.sh; do
    [[ -f "$tool" ]] || continue
    echo "tool: $(basename "$tool" .sh) ($ACTION)"
    DRY=$DRY bash "$tool" "$ACTION"
done

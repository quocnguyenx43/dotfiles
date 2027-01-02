#!/usr/bin/env bash
# Install or upgrade the third-party skills that OpenCode loads (scripts/opencode-skills.txt).
# Each run fetches the commit pinned there, so a new run gives an upgrade only after the commit changes.
# The skills go to ~/.local/share/opencode/skills, one folder per skill. That folder is not in Git.
# Each skill folder gets the file .skill-origin, which names the repository that the skill comes from.
# Usage: opencode-skills.sh install [--dry-run]
source "$(dirname "${BASH_SOURCE[0]}")/agents/common.sh"

file="$(dirname "${BASH_SOURCE[0]}")/opencode-skills.txt"
target="$HOME/.local/share/opencode/skills"

trim() {
    local text="$1"
    text="${text#"${text%%[![:space:]]*}"}"
    printf '%s' "${text%"${text##*[![:space:]]}"}"
}

tool_install() {
    status=0
    tmp="$(mktemp -d)"
    trap 'rm -rf "$tmp"' EXIT
    [[ "$dry" == --dry-run ]] || mkdir -p "$target"
    while IFS='|' read -r name repo commit folder; do
        [[ -n "$name" && "$name" != \#* ]] || continue
        name="$(trim "$name")"
        repo="$(trim "$repo")"
        commit="$(trim "$commit")"
        folder="$(trim "$folder")"
        if [[ "$dry" == --dry-run ]]; then
            echo "  [dry-run] $name <- $repo @$commit : $folder"
            continue
        fi
        # A shallow fetch of one commit: the repositories have no tags.
        if ! {
            git init -q "$tmp/$name" &&
                git -C "$tmp/$name" fetch -q --depth 1 "$repo" "$commit" &&
                git -C "$tmp/$name" checkout -q FETCH_HEAD
        }; then
            echo "FAILED: $name"
            status=1
            continue
        fi
        # "owner/repository", read by the Skills section of the OpenCode sidebar
        origin="${repo##*://}"             # drop https://
        origin="${origin#*github.com[:/]}" # drop the host
        origin="${origin%.git}"
        if [[ "$folder" == . ]]; then
            rm -rf "${target:?}/$name"
            mkdir -p "$target/$name"
            for item in "$tmp/$name"/*; do cp -R "$item" "$target/$name/"; done
            targets=("$target/$name")
        else
            targets=()
            for skill in "$tmp/$name/$folder"/*/; do
                [[ -f "$skill/SKILL.md" ]] || continue
                skill="$(basename "$skill")"
                rm -rf "${target:?}/$skill"
                cp -R "$tmp/$name/$folder/$skill" "$target/$skill"
                targets+=("$target/$skill")
            done
        fi
        for skill_dir in "${targets[@]}"; do printf '%s\n' "$origin" >"$skill_dir/.skill-origin"; done
        echo "ok: $name"
    done < <(tr -d '\r' <"$file")
    return $status
}

tool_uninstall() {
    run rm -rf "$target"
}

main "$@"

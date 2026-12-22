#!/usr/bin/env bash

# set -euo pipefail

# Input: /Users/dotfiles/scripts/utils.sh
# Output: /Users/dotfiles/scripts
get_script_dir() {
    local script_path
    local script_dir
    script_path="${BASH_SOURCE[0]}"
    script_dir=$(cd "$(dirname "$script_path")" && pwd)
    echo "$script_dir"
}

# Input: /Users/dotfiles/scripts/../config
# Output: /Users/dotfiles/config
get_clean_absolute_path() {
    local path="$1"
    clean_path="$(cd "$path" 2>/dev/null && pwd -P)"
    echo "$clean_path"
}

make_dir_if_not_exists() {
    local dir="$1"
    if [[ ! -d "$dir" ]]; then
        mkdir -p "$dir"
        return 1 # created
    else
        return 0 # exists
    fi
}

get_path() {
    local section="$1" # common / macos / ubuntu
    local app="$2"

    if [[ "$section" == "common" ]]; then
        # common → pick the OS-specific path
        jq -r ".common.\"$app\".\"$OS\"" "$CONFIG_PATH"
    else
        # macos or ubuntu
        jq -r ".\"$section\".\"$app\"" "$CONFIG_PATH"
    fi
}

get_path_v2() {
    local path="$1"
    echo "get_path_v2: $path"

    jq -r ".\"$path\"" "$CONFIG_PATH"
}

# Resolve profile overlays (WORK / PERSONAL) in <dir> in-place.
# A file carrying a `.work` / `.personal` dot-segment is profile-specific. The tag
# is stripped to get the base name and the active profile ($PC_TYPE) wins. The tag
# may sit before an extension OR be the trailing segment (files with no extension):
#   settings.json          (base / shared)
#   settings.work.json     -> becomes settings.json   when PC_TYPE=WORK
#   settings.personal.json -> becomes settings.json   when PC_TYPE=PERSONAL
#   config.work            -> becomes config           when PC_TYPE=WORK
#   config.personal        -> becomes config           when PC_TYPE=PERSONAL
# Inactive overlays are dropped. This runs BEFORE template rendering, so it works
# for *.tpl too (e.g. mcp.json.tpl base + mcp.json.work.tpl override).
apply_profile_overlays() {
    local dir="$1"

    [[ ! -d "$dir" ]] && return 0

    local profile_lc
    profile_lc=$(printf '%s' "${PC_TYPE:-PERSONAL}" | tr '[:upper:]' '[:lower:]')

    while IFS= read -r -d '' overlay; do
        local fname dir_of name_profile base_name base
        fname=$(basename "$overlay")
        dir_of=$(dirname "$overlay")

        case "$fname" in
        *.work.* | *.work) name_profile="work" ;;
        *.personal.* | *.personal) name_profile="personal" ;;
        *) continue ;;
        esac

        # base = filename with the ".<profile>" tag removed (middle or trailing).
        if [[ "$fname" == *".${name_profile}" ]]; then
            base_name="${fname%.${name_profile}}"
        else
            base_name="${fname/.${name_profile}./.}"
        fi
        base="$dir_of/$base_name"

        if [[ "$name_profile" == "$profile_lc" ]]; then
            mv -f "$overlay" "$base"
            echo "  ⟶ profile[$profile_lc]: $fname -> $base_name"
        else
            rm -f "$overlay"
            echo "  ⟶ profile[$profile_lc]: dropped $fname"
        fi
    done < <(find "$dir" -type f \( -name '*.work.*' -o -name '*.work' -o -name '*.personal.*' -o -name '*.personal' \) -print0)
}

# Render *.tpl files in <dir> in-place using envsubst, replacing each <name>.tpl
# with <name> (the .tpl extension is stripped). Only substitutes the vars in the
# explicit allow-list ($TPL_VARS, built by stow.sh from keys/.env.encrypted) so
# unrelated $VARS in the file (e.g. $HOME in shell configs) are left untouched.
render_template_files() {
    local dir="$1"

    [[ ! -d "$dir" ]] && return 0

    # Quick exit if no .tpl files
    if ! find "$dir" -type f -name '*.tpl' -print -quit | grep -q .; then
        return 0
    fi

    if ! command -v envsubst >/dev/null 2>&1; then
        echo "Warning: 'envsubst' not found, skipping template rendering in $dir"
        echo "         Install: brew install gettext (macOS) | apt install gettext-base (Ubuntu)"
        return 0
    fi

    local var_list="${TPL_VARS:-}"

    while IFS= read -r -d '' tpl; do
        local out="${tpl%.tpl}"
        if [[ -n "$var_list" ]]; then
            envsubst "$var_list" <"$tpl" >"$out"
        else
            envsubst <"$tpl" >"$out"
        fi
        rm -f "$tpl"
        echo "  ⟶ rendered: $(basename "$tpl") -> $(basename "$out")"
    done < <(find "$dir" -type f -name '*.tpl' -print0)
}

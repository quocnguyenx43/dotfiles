#!/usr/bin/env bash

if [ -f ./utils.sh ]; then
    source ./utils.sh
elif [ -f ./scripts/utils.sh ]; then
    source ./scripts/utils.sh
else
    echo "Error: utils.sh not found in the same directory as this script"
    exit 1
fi

SCRIPT_DIR=$(get_script_dir)
STATE_DIR=$(get_clean_absolute_path "$SCRIPT_DIR/../common/state")
COMMON_DIR=$(get_clean_absolute_path "$SCRIPT_DIR/../common")
UBUNTU_DIR=$(get_clean_absolute_path "$SCRIPT_DIR/../ubuntu")
MACOS_DIR=$(get_clean_absolute_path "$SCRIPT_DIR/../macos")
APPS_DIR=$(get_clean_absolute_path "$SCRIPT_DIR/../apps")
CONFIG_PATH=$(get_clean_absolute_path "$SCRIPT_DIR/../config")/paths.json

echo "Script directory: $SCRIPT_DIR"
echo "State directory: $STATE_DIR"
echo "Common directory: $COMMON_DIR"
echo "Ubuntu directory: $UBUNTU_DIR"
echo "MacOS directory: $MACOS_DIR"
echo "Apps directory: $APPS_DIR"
echo "Config file path: $CONFIG_PATH"

echo "----------------------------"
echo "Running stowing script..."
echo "----------------------------"

# Check config file
if [[ ! -f "$CONFIG_PATH" ]]; then
    echo "Error: $CONFIG_PATH not found!"
    exit 1
fi

# All template vars live in keys/.env.encrypted (dotenvx) — the single source of truth.
# They are decrypted on the fly straight into this process's env, never written to disk as
# plaintext. Requires keys/.env.keys (private, gitignored). When it's missing (e.g. a fresh
# machine), each var falls back to a YOUR_<NAME>__UNSET sentinel so templates still render
# (with a visible warning) instead of leaking a literal ${VAR} into configs.
# Keys and private overlays live in a separate private repo (same folder layout as this one).
KEYS_REPO="${DOTFILES_PRIVATE:-$SCRIPT_DIR/../../dotfiles-private}"
KEYS_DIR="$KEYS_REPO/keys"
TPL_KEYS=""
if [[ -f "$KEYS_DIR/.env.encrypted" ]]; then
    # Var NAMES are plaintext in .env.encrypted even without the private key.
    TPL_KEYS=$(grep -oE '^[A-Z_][A-Z_0-9]*' "$KEYS_DIR/.env.encrypted" | grep -v '^DOTENV_' || true)

    if command -v dotenvx >/dev/null 2>&1 && [[ -f "$KEYS_DIR/.env.keys" ]]; then
        secrets_plain=$(dotenvx decrypt -f "$KEYS_DIR/.env.encrypted" -fk "$KEYS_DIR/.env.keys" --stdout 2>/dev/null || true)
        # Parse KEY=value lines literally — no `source`/`eval`, so values containing $(...)
        # or backticks can't trigger shell expansion/injection.
        while IFS= read -r line; do
            [[ "$line" =~ ^[A-Za-z_][A-Za-z_0-9]*= ]] || continue
            key="${line%%=*}"
            [[ "$key" == DOTENV_* ]] && continue
            val="${line#*=}"
            val="${val%\"}" && val="${val#\"}"
            val="${val%\'}" && val="${val#\'}"
            export "$key=$val"
        done <<<"$secrets_plain"
        echo "Injected vars from: $KEYS_DIR/.env.encrypted ($(printf '%s\n' "$TPL_KEYS" | grep -c .) var(s))"
    else
        echo "Warning: dotenvx or $KEYS_DIR/.env.keys missing - vars not decrypted; using UNSET placeholders."
    fi

    # --- Profile selection (WORK / PERSONAL) ---------------------------------
    # Vars defined per profile as WORK_<NAME> / PERSONAL_<NAME> in .env.encrypted
    # are collapsed into a single canonical <NAME>, picked by $PC_TYPE (set in
    # state.sh). Templates only ever reference the canonical ${<NAME>}.
    # This is additive: flat vars with no WORK_/PERSONAL_ twin are left untouched,
    # so existing setups keep working before secrets are migrated.
    PROFILE="${PC_TYPE:-PERSONAL}"
    echo "Resolving profile-scoped vars for PC_TYPE=$PROFILE"

    profile_bases=$(printf '%s\n' "$TPL_KEYS" | grep -E '^(WORK|PERSONAL)_' | sed -E 's/^(WORK|PERSONAL)_//' | sort -u || true)
    while IFS= read -r base; do
        [[ -z "$base" ]] && continue
        src="${PROFILE}_${base}"
        val="${!src:-}"
        # Only adopt real values; skip empties/UNSET sentinels so the fallback
        # below can stamp a proper YOUR_<base>__UNSET placeholder instead.
        if [[ -n "$val" && "$val" != YOUR_*__UNSET ]]; then
            export "$base=$val"
        fi
        # Make the canonical name part of the allow-list + UNSET fallback.
        TPL_KEYS=$(printf '%s\n%s' "$TPL_KEYS" "$base")
    done <<<"$profile_bases"

    # Anything still unset (no key, partial decrypt) gets a sentinel so envsubst has a value.
    while IFS= read -r k; do
        [[ -z "$k" ]] && continue
        [[ -z "${!k:-}" ]] && export "$k=YOUR_${k}__UNSET"
    done <<<"$TPL_KEYS"
else
    echo "Warning: $KEYS_DIR/.env.encrypted not found - templates will keep their placeholders."
fi

# Explicit allow-list for envsubst so unrelated $VARS in configs (e.g. $HOME) stay untouched.
TPL_VARS=$(printf '%s\n' "$TPL_KEYS" | grep -E '^[A-Z_]' | sort -u | awk '{printf "${%s} ", $0}')
export TPL_VARS

echo
$SCRIPT_DIR/clean.sh && wait

# Copy all files and folders from src to dst
copy_all_files_and_folders_from_src_to_dst() {
    local src="$1"
    local dest="$2"

    [[ ! -d "$src" ]] && return 0
    mkdir -p "$dest"

    # normal files/folders
    for item in "$src"/*; do
        [[ -e "$item" ]] && cp -r "$item" "$dest/"
    done

    # hidden files/folders
    for item in "$src"/.[!.]*; do
        [[ -e "$item" ]] && cp -r "$item" "$dest/"
    done
}

# Process function
process_section() {
    local section="$1"
    echo "Section: $section"

    # section must be an object
    if ! jq -e ".\"$section\" | type == \"object\"" "$CONFIG_PATH" >/dev/null; then
        echo "Section '$section' (not an object)"
        exit
    fi

    # get all apps in the section
    local apps
    apps=$(jq -r ".\"$section\" | keys | join(\" \")" "$CONFIG_PATH")
    echo "Apps: $apps"
    echo

    for app in $apps; do
        echo "----------------------------------------"
        echo "Section: $section"
        echo "App: $app"

        echo "----"

        # e.g. config_folder (value): common/state, common/code
        # e.g. config_folder (full path):
        # $HOME/dotfiles/common/state,
        # $HOME/dotfiles/common/code
        local config_folder
        local config_folder_full_path
        config_folder=$section/$(jq -r ".\"$section\".\"$app\".folder" "$CONFIG_PATH")
        config_folder_full_path="$(cd "$config_folder" 2>/dev/null && pwd -P)"
        echo "Config folder (value): $config_folder"
        echo "Config folder (full path): $config_folder_full_path"

        # Same folder in the private repo: its files are copied on top of the public ones.
        local private_folder_full_path="$KEYS_REPO/$config_folder"
        echo "Private folder (full path): $private_folder_full_path"

        if [[ "$config_folder" == "null" ]]; then
            echo "Error: 'config_folder value is null'"
            exit 1
        elif [[ ! -d "$config_folder_full_path" && ! -d "$private_folder_full_path" ]]; then
            echo "  (skip: no config folder in this repo or in $KEYS_REPO)"
            continue
        else
            echo "  = exists:  $config_folder_full_path"
        fi

        echo "----"

        # e.g. target_folder (value): .ssh, .config/nvim, etc
        local target_folder
        target_folder=$(jq -r ".\"$section\".\"$app\".\"$OS\"" "$CONFIG_PATH")
        echo "Target folder (value): $target_folder"

        if [[ "$target_folder" == "null" ]]; then
            echo "section: $section"
            echo "app: $app"
            echo "OS: $OS"
            echo "Error: 'target_folder value is null'"
            exit 1
        fi

        # e.g. target_folder (HOME path): $HOME/.ssh, $HOME/.config/nvim, etc
        local target_folder_home_path
        target_folder_home_path="$HOME/$target_folder"
        echo "Target folder (HOME path): $target_folder_home_path"

        make_dir_if_not_exists "$target_folder_home_path"
        [[ $? -eq 1 ]] && echo "  + created: $target_folder_home_path" || echo "  = exists:  $target_folder_home_path"

        echo "----"

        # e.g. target_folder_app (full path): $HOME/qn/area/repos/dotfiles/apps/.ssh
        local target_folder_app
        target_folder_app="$APPS_DIR/$target_folder"
        echo "App folder: $target_folder_app"

        make_dir_if_not_exists "$target_folder_app"
        [[ $? -eq 1 ]] && echo "  + created: $target_folder_app" || echo "  = exists:  $target_folder_app"

        # Handle absolute path
        # # If path starts with / → absolute
        # if [[ "$path" == /* ]]; then
        #     home_path="$path"
        #     app_path="$APP_DIR$path"
        # fi

        # Copy config files if folder exists
        if [[ -d "$config_folder_full_path" || -d "$private_folder_full_path" ]]; then
            copy_all_files_and_folders_from_src_to_dst "$config_folder_full_path" "$target_folder_app"
            copy_all_files_and_folders_from_src_to_dst "$private_folder_full_path" "$target_folder_app"
            echo "  → copied configs from $config_folder_full_path and $private_folder_full_path to $target_folder_app"

            # Pick profile-specific files (*.work.* / *.personal.*) by $PC_TYPE.
            # Runs before rendering so it also covers *.tpl overrides.
            apply_profile_overlays "$target_folder_app"

            # Render any *.tpl files using vars from keys/.env.encrypted ($TPL_VARS)
            render_template_files "$target_folder_app"
        else
            echo "  (no local config folder: $config_folder_full_path)"
        fi

        echo "----------------------------------------"
    done
}

echo "Processing common..."
process_section "common"

if [[ "$OS" == "macos" ]]; then
    echo "Processing macos..."
    process_section "macos"
elif [[ "$OS" == "ubuntu" ]]; then
    echo "Processing ubuntu..."
    process_section "ubuntu"
else
    echo "Error: OS must be macos or ubuntu"
    exit 1
fi

# Fix SSH dir permissions
fix_ssh_permissions() {
    make_dir_if_not_exists "$HOME/.ssh"

    if [[ "$OS" == "macos" ]]; then
        chown -R "$USER" "$HOME/.ssh"
    else
        chown -R "$USER":"$USER" "$HOME/.ssh"
    fi

    chmod 700 "$HOME/.ssh"
}

fix_ssh_permissions

exit 0

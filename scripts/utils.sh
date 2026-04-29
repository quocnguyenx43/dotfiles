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

# Render *.tpl files in <dir> in-place using envsubst, replacing each <name>.tpl
# with <name> (the .tpl extension is stripped). Only substitutes vars listed in
# $STATE_DIR/.env so unrelated $VARS in the file (e.g. $HOME in shell configs)
# are left untouched.
render_template_files() {
	local dir="$1"
	local env_file="${STATE_DIR}/.env"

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

	# Build explicit var list from .env so envsubst only touches our vars
	local var_list=""
	if [[ -f "$env_file" ]]; then
		var_list=$(grep -oE '^[A-Z_][A-Z_0-9]*' "$env_file" | awk '{printf "${%s} ", $0}')
	fi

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

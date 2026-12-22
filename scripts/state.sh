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
echo "Running state script..."
echo "----------------------------"

# ensure directory exists
make_dir_if_not_exists "$STATE_DIR"

OS_FILE="$STATE_DIR/.zsh_os"
OS_VERSION_FILE="$STATE_DIR/.zsh_os_version"
OS_ARCH_FILE="$STATE_DIR/.zsh_os_arch"
PC_TYPE_FILE="$STATE_DIR/.zsh_pc_type"

# Helpers

clear_state_dir() {
    local dir="$STATE_DIR"
    find "$dir" -mindepth 1 -maxdepth 1 ! -name '.gitkeep' -exec rm -rf {} +
}

save_var() {
    local value="$1"
    local file="$2"
    echo "$value" >"$file"
}

load_var() {
    local file="$1"
    [[ -f "$file" ]] && cat "$file"
}

# OS Detection

detect_macos() {
    OS="macos"
    OS_VERSION=$(sw_vers -productVersion)
    OS_ARCH=$(uname -m)

    [[ "$OS_ARCH" == "arm64" ]] && OS_ARCH="arm64" || OS_ARCH="amd64"
}

detect_ubuntu() {
    OS="ubuntu"
    OS_VERSION=$(lsb_release -rs)
    OS_ARCH=$(uname -m)

    [[ "$OS_ARCH" == "aarch64" ]] && OS_ARCH="arm64" || OS_ARCH="amd64"
}

get_os_info() {
    if [[ -f "$OS_FILE" && -f "$OS_VERSION_FILE" && -f "$OS_ARCH_FILE" ]]; then
        OS=$(load_var "$OS_FILE")
        OS_VERSION=$(load_var "$OS_VERSION_FILE")
        OS_ARCH=$(load_var "$OS_ARCH_FILE")
        return
    fi

    case "$(uname)" in
    Darwin)
        detect_macos
        ;;
    Linux)
        if [[ -f "/etc/lsb-release" ]] && grep -q "Ubuntu" /etc/lsb-release; then
            detect_ubuntu
        else
            echo "Error: Unsupported Linux distro (only Ubuntu supported)."
            exit 1
        fi
        ;;
    *)
        echo "Error: Unsupported OS"
        exit 1
        ;;
    esac

    save_var "$OS" "$OS_FILE"
    save_var "$OS_VERSION" "$OS_VERSION_FILE"
    save_var "$OS_ARCH" "$OS_ARCH_FILE"
}

# PC type selection (WORK / PERSONAL).
# Interactive: 1 -> WORK, 2 -> PERSONAL. Empty input (just Enter) -> PERSONAL.
# Any other value is rejected and re-prompted. Falls back to PERSONAL when no TTY.
get_pc_type() {
    if [[ -f "$PC_TYPE_FILE" ]]; then
        PC_TYPE=$(load_var "$PC_TYPE_FILE")
        return
    fi

    local choice
    while true; do
        printf "Select PC type — 1) WORK  2) PERSONAL [default: 2/PERSONAL]: "
        if ! read -r choice </dev/tty 2>/dev/null; then
            choice=""
        fi

        case "$choice" in
        1)
            PC_TYPE="WORK"
            break
            ;;
        2 | "")
            PC_TYPE="PERSONAL"
            break
            ;;
        *)
            echo "Invalid input '$choice'. Enter 1 (WORK) or 2 (PERSONAL), or press Enter for PERSONAL."
            ;;
        esac
    done

    save_var "$PC_TYPE" "$PC_TYPE_FILE"
}

# Run
clear_state_dir
get_os_info
get_pc_type

echo "OS          = $OS"
echo "OS_VERSION  = $OS_VERSION"
echo "OS_ARCH     = $OS_ARCH"
echo "PC_TYPE     = $PC_TYPE"
echo "STATE_DIR   = $STATE_DIR"

export OS OS_VERSION OS_ARCH PC_TYPE STATE_DIR

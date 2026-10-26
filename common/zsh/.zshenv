OS_FILE="$HOME/.zsh_os"
OS_VERSION_FILE="$HOME/.zsh_os_version"
OS_ARCH_FILE="$HOME/.zsh_os_arch"
PC_TYPE_FILE="$HOME/.zsh_pc_type"

export GOG_ACCOUNT=quocnguyenx43@gmail.com

if [[ -f "$OS_FILE" ]]; then
    OS="$(cat "$OS_FILE")"
fi

if [[ -f "$OS_VERSION_FILE" ]]; then
    OS_VERSION="$(cat "$OS_VERSION_FILE")"
fi

if [[ -f "$OS_ARCH_FILE" ]]; then
    OS_ARCH="$(cat "$OS_ARCH_FILE")"
fi

if [[ -f "$PC_TYPE_FILE" ]]; then
    PC_TYPE="$(cat "$PC_TYPE_FILE")"
fi

export OS
export OS_VERSION
export OS_ARCH
export PC_TYPE

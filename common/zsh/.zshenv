export GOG_ACCOUNT=quocnguyenx43@gmail.com

# Machine-specific locations
[[ -f ~/.config/zsh/machine.zsh ]] && source ~/.config/zsh/machine.zsh

[[ -f ~/.zsh_os ]] && OS="$(<~/.zsh_os)"
[[ -f ~/.zsh_os_version ]] && OS_VERSION="$(<~/.zsh_os_version)"
[[ -f ~/.zsh_os_arch ]] && OS_ARCH="$(<~/.zsh_os_arch)"
[[ -f ~/.zsh_pc_type ]] && PC_TYPE="$(<~/.zsh_pc_type)"

export OS OS_VERSION OS_ARCH PC_TYPE

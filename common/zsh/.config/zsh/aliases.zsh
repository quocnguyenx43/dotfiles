# Shell
alias c='clear'
alias cd='z'

# Apps
alias m='make'
alias cld='claude'
alias dup='docker ps -a --format "table {{.Names}}\t{{.Status}}" | sort -k3'
alias oc='opencode'
alias zd='zed'

# Homebrew: a reminder to keep the Brewfile in sync
brew() {
    command brew "$@" || return
    case "$1" in
        install) "$DOTFILES/scripts/brew-unlisted.sh" ;;
        uninstall|remove|rm) echo "If it is in a Brewfile, remove it there too, or make install brings it back" ;;
    esac
}

# Hermes Agent
hermes() { "$DOTFILES/scripts/with-secrets.sh" hermes hermes "$@"; }

# DSH
dsh() { "$DOTFILES/scripts/with-secrets.sh" dsh dsh "$@"; }
alias dshw='dsh web'
alias dsht='dsh dsh-tui'
alias dshh='dsh headless'

# Change directory
alias dl='cd "$HOME/Downloads" && echo "$HOME/Downloads"'
alias dc='cd "$HOME/Documents" && echo "$HOME/Documents"'

# Oh my ZSH
export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="robbyrussell"
plugins=(
    git
    fzf
    sublime
    docker
    vscode
    uv
    extract
    zsh-syntax-highlighting
    zsh-autosuggestions
    zsh-interactive-cd
)
source $ZSH/oh-my-zsh.sh

# History
HISTFILE=$HOME/.cache/.zhistory
setopt inc_append_history share_history hist_expire_dups_first hist_ignore_dups hist_verify

export LANG=en_US.UTF-8

# Key bindings (Emacs style)
bindkey -e
bindkey '^I'    complete-word       # tab          | complete
bindkey '^[[Z'  autosuggest-accept  # shift + tab  | autosuggest

# Environment, aliases, scripts (order matters: os.sh sets PATH and EDITOR)
for f in ~/.zshenv ~/.zshalias ~/.scripts/os.sh ~/.scripts/dev.sh; do
    [[ -f $f ]] && source $f
done
unset f

if [[ "$PC_TYPE" == "WORK" && -f ~/.scripts/work.sh ]]; then
    source ~/.scripts/work.sh
fi

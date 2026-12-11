# Oh My Zsh
export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="robbyrussell"
plugins=(
    git
    fzf
    docker
    uv
    zsh-syntax-highlighting
    zsh-autosuggestions
)
source $ZSH/oh-my-zsh.sh

# History
HISTFILE=$HOME/.cache/.zhistory
setopt inc_append_history share_history hist_expire_dups_first hist_ignore_dups hist_verify

export LANG=en_US.UTF-8

# Key bindings (Emacs style); tab is fzf completion from the fzf plugin
bindkey -e
bindkey '^[[Z'  autosuggest-accept  # shift + tab  | autosuggest

# Modules in ~/.config/zsh (zsh loads ~/.zshenv by itself)
for f in ~/.config/zsh/{path,tools,aliases,functions}.zsh; do
    source $f
done
unset f

if [[ "$PC_TYPE" == "WORK" ]]; then
    source ~/.config/zsh/work.zsh
fi

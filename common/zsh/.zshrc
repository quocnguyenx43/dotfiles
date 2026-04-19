# Colors
# export TERM="tmux-256color"

# Oh my ZSH
export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="robbyrussell"
plugins=(
    ubuntu
    tmux
    tmuxinator
    git
    fzf
    sublime
    docker
    vscode
    uv
    mvn
    dbt
    extract
    zsh-syntax-highlighting
    zsh-autosuggestions
    zsh-interactive-cd
)

zstyle ':omz:plugins:alias-finder' autoload yes
zstyle ':omz:plugins:alias-finder' longer yes
zstyle ':omz:plugins:alias-finder' exact yes
zstyle ':omz:plugins:alias-finder' cheaper yes

source $ZSH/oh-my-zsh.sh

# History settings
HISTFILE=$HOME/.cache/.zhistory
setopt inc_append_history
setopt share_history
setopt hist_expire_dups_first
setopt hist_ignore_dups
setopt hist_verify

# Lang settings
export LANG=en_US.UTF-8

# Key bindings (Emacs style)
bindkey -e

## zsh-auto-suggestions
bindkey '^I'    complete-word       # tab          | complete
bindkey '^[[Z'  autosuggest-accept  # shift + tab  | autosuggest

# Environments
ZSH_ENV="$HOME/.zshenv"
if [ -f "$ZSH_ENV" ]; then
    source "$ZSH_ENV"
fi

# Aliases
ZSH_ALIAS="$HOME/.zshalias"
if [ -f "$ZSH_ALIAS" ]; then
    source "$ZSH_ALIAS"
fi

# Custom scripts
OS_SCRIPT="$HOME/.scripts/os.sh"
DSV_SCRIPT="$HOME/.scripts/dsv.sh"
DEV_SCRIPT="$HOME/.scripts/dev.sh"
SECRET_SCRIPT="$HOME/.scripts/secrets.sh"

if [ -f "$OS_SCRIPT" ]; then
    source "$OS_SCRIPT"
fi

if [ -f "$DSV_SCRIPT" ]; then
    source "$DSV_SCRIPT"
fi

if [ -f "$DEV_SCRIPT" ]; then
    source "$DEV_SCRIPT"
fi

if [ -f "$SECRET_SCRIPT" ]; then
    source "$SECRET_SCRIPT"

    if ! grep -q "GITHUB_PERSONAL_ACCESS_TOKEN" "$SECRET_SCRIPT"; then
        echo "WARNING: GITHUB_PERSONAL_ACCESS_TOKEN not found in the secret script. Github MCP (Claude Code) may not work."
    fi
else
    echo "Secret script ($SECRET_SCRIPT) not found! Please create it."
fi

CURSOR_MCP_JSON="$HOME/.cursor/mcp.json"
if [[ -f "$CURSOR_MCP_JSON" ]] && grep -q "YOUR_GITHUB_PAT__UNSET" "$CURSOR_MCP_JSON"; then
    echo "WARNING: YOUR_GITHUB_PAT__UNSET found in $CURSOR_MCP_JSON. Please set it to your Github Personal Access Token."
fi

tmux new-session -d -s "default"
tmux new-session -d -s "projects"
tmux new-session -d -s "coding"

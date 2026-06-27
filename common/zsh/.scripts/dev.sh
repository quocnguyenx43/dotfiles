#!/bin/bash

# Local binaries
export PATH="$HOME/.local/bin:$PATH"

# Linux
if [[ "$OS" == "ubuntu" || "$OS" == "arch" ]]; then
    # Neovim
    if [[ "$OS_ARCH" == "amd64" && -d "/opt/nvim/nvim-linux-x86_64/bin" ]]; then
        export PATH="$PATH:/opt/nvim/nvim-linux-x86_64/bin"
    fi

    # Cargo
    export PATH="$HOME/.cargo/bin:$PATH"

    # Coursier
    export PATH="$PATH:$HOME/.local/share/coursier/bin"
elif [[ "$OS" == "macos" ]]; then
    # Brew binaries
    export PATH="$(brew --prefix)/opt/curl/bin:$PATH"
    export PATH="$(brew --prefix)/opt/git/bin:$PATH"
    export PATH="$(brew --prefix)/opt/openssh/bin:$PATH"
    export PATH="$(brew --prefix)/opt/make/libexec/gnubin:$PATH" # Using GNU binaries

    # Antigravity
    export PATH="$PATH:$HOME/.antigravity/antigravity/bin"

    # Coursier
    export PATH="$PATH:$HOME/Library/Application Support/Coursier/bin"
fi

# # JVM (via Coursier)
# cs java --jvm temurin:17 --env

# Python
PYTHON_DEFAULT_VER="3.12"
function create_virtual_python_environment() {
    local use_uv="$1"

    if [[ "$use_uv" == "uv" ]]; then
        echo "Initializing project with 'uv' (Python $PYTHON_DEFAULT_VER)..."
        uv init -p "$PYTHON_DEFAULT_VER"
        uv venv -p "$PYTHON_DEFAULT_VER"
        uv sync
        uv add pip

        # Activate
        source .venv/bin/activate
        echo "uv environment created and activated."
    else 
        echo "Creating standard 'venv' (Python $PYTHON_DEFAULT_VER)..."
        "python${PYTHON_DEFAULT_VER}" -m venv .venv

        # Activate & Update
        source .venv/bin/activate
        pip install --upgrade pip
        echo "venv environment created and activated."
    fi
}
alias cpyv="create_virtual_python_environment"  # Create (usage: cpyv or cpyv uv)
alias apyv="source ./.venv/bin/activate"        # Activate
alias dpyv="deactivate"                         # Deactivate

# NodeJS, fnm
FNM_PATH="$HOME/.local/share/fnm"
if [ -d "$FNM_PATH" ]; then
  export PATH="$FNM_PATH:$PATH"
  eval "$(fnm env --shell bash)"
fi

# Docker
alias dkc-stop='docker stop $(docker ps -aq)'
alias dkc-rm='docker rm $(docker ps -aq)'
alias dkv-prune='docker volume prune -f'
alias dup='docker ps -a --format "table {{.Names}}\t{{.Status}}" | sort -k3'
alias per='pnpm exec nx run'

# Kubernetes
alias k='kubectl'
alias kc='kubectl-convert'
alias kind='kind'
alias mkb='minikube'

# 9router Codex
codex() { CODEX_HOME="$HOME/.codex" command codex "$@"; }
codex-9r() { mkdir -p "$HOME/.codex-9router" && CODEX_HOME="$HOME/.codex-9router" command codex "$@"; }

# 9router Claude
claude-9r() {
    ANTHROPIC_BASE_URL="http://127.0.0.1:20128/v1" \
    ANTHROPIC_AUTH_TOKEN="sk_9router" \
    ANTHROPIC_DEFAULT_OPUS_MODEL="9r-claude-opus" \
    ANTHROPIC_DEFAULT_SONNET_MODEL="9r-claude-sonnet" \
    ANTHROPIC_DEFAULT_HAIKU_MODEL="9r-claude-sonnet" \
    command claude "$@"
}

# zoxide (cd is aliased to z in aliases.zsh)
eval "$(zoxide init zsh)"

# fzf (key bindings come from the oh-my-zsh fzf plugin)
show_preview="
if [ -d {} ]; then
    eza --tree --all --level=1 --color=always {} | head -200
else
    bat -n --color=always --line-range :500 {}
fi"

export FZF_DEFAULT_COMMAND="fd . --type file --exclude .git --no-ignore --ignore-case --hidden --follow"
export FZF_DEFAULT_OPTS="--height 70% --layout reverse --border --preview '$show_preview'"
export FZF_CTRL_R_OPTS="--height 70% --preview 'echo {2..} | bat --color=always -pl sh' --preview-window 'wrap,up,5'"
export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
export FZF_ALT_C_COMMAND="fd --type directory . $HOME"

export FZF_COMPLETION_TRIGGER='*'
export FZF_COMPLETION_OPTS='--border --info=inline'
export FZF_COMPLETION_PATH_OPTS='--walker file,dir,follow,hidden'
export FZF_COMPLETION_DIR_OPTS='--walker dir,follow'

_fzf_comprun() {
    local command=$1
    shift

    case "$command" in
        cd)           fzf --preview 'eza --tree --all --level=1 --color=always {} | head -200' "$@" ;;
        export|unset) fzf --preview "eval 'echo \$'{}" "$@" ;;
        ssh)          fzf --preview 'dig {}' "$@" ;;
        *)            fzf --preview "$show_preview" "$@" ;;
    esac
}

_fzf_compgen_path() {
    fd --hidden --follow --exclude ".git" . "$1"
}

_fzf_compgen_dir() {
    fd --type d --hidden --follow --exclude ".git" . "$1"
}

# Node.js via fnm (switches version on cd)
eval "$(fnm env --use-on-cd --shell zsh)"

# Python: activate only $PWD/.venv on cd (never parent, sibling, or other project venvs)
_local_venv_deactivate() {
    [[ -z "$VIRTUAL_ENV" ]] && return 0

    local python_version
    python_version=$("$VIRTUAL_ENV/bin/python" --version 2>/dev/null)
    print -P "Deactivating Python %F{cyan}v${python_version#Python }%f ($VIRTUAL_ENV)"

    if typeset -f deactivate > /dev/null; then
        deactivate 2>/dev/null
        return 0
    fi

    # Cursor can inject VIRTUAL_ENV without sourcing activate
    local venv_bin="$VIRTUAL_ENV/bin"
    export PATH="${PATH//:$venv_bin/}"
    export PATH="${PATH//$venv_bin:/}"
    export PATH="${PATH//$venv_bin/}"
    unset VIRTUAL_ENV
    [[ -n "${VIRTUAL_ENV_PROMPT:-}" ]] && unset VIRTUAL_ENV_PROMPT
}

_local_venv_activate() {
    local local_venv="$PWD/.venv"
    local activate_script="$local_venv/bin/activate"

    if [[ -n "$VIRTUAL_ENV" && "$VIRTUAL_ENV" != "$local_venv" ]]; then
        _local_venv_deactivate
    fi

    if [[ -f "$activate_script" && "$VIRTUAL_ENV" != "$local_venv" ]]; then
        local python_version
        python_version=$("$local_venv/bin/python" --version 2>/dev/null)
        print -P "Using Python %F{cyan}v${python_version#Python }%f ($local_venv)"
        source "$activate_script"
    fi
}

autoload -U add-zsh-hook
add-zsh-hook -D chpwd _local_venv_activate
add-zsh-hook chpwd _local_venv_activate
_local_venv_activate

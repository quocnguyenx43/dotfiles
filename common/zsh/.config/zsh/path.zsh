# Homebrew (Apple Silicon, then Intel)
if [[ -x /opt/homebrew/bin/brew ]]; then
    eval "$(/opt/homebrew/bin/brew shellenv)"
elif [[ -x /usr/local/bin/brew ]]; then
    eval "$(/usr/local/bin/brew shellenv)"
fi

# Brew's GNU make, openssh, git, curl, python before the macOS ones; no duplicate entries
typeset -U path PATH
path=(
    $HOMEBREW_PREFIX/opt/make/libexec/gnubin
    $HOMEBREW_PREFIX/opt/openssh/bin
    $HOMEBREW_PREFIX/opt/git/bin
    $HOMEBREW_PREFIX/opt/curl/bin
    $HOME/.local/bin
    $HOMEBREW_PREFIX/bin
    $HOMEBREW_PREFIX/sbin
    $HOMEBREW_PREFIX/opt/python@3/bin
    $path
)

export EDITOR="$HOMEBREW_PREFIX/bin/cursor"

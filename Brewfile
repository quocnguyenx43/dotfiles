# Everything Homebrew installs. `make install` adds what is missing and never upgrades.
# Work-only packages: dotfiles-private/work/Brewfile.
# Left out on purpose: stow, openjdk, cursor (old name of grok-build-app).

# For tools that may already be here from another source (npm, an old tap, a manual install).
installed = ->(name) { File.exist?("#{HOMEBREW_PREFIX}/bin/#{name}") }

# Desktop
brew "asmvik/formulae/yabai", trusted: true unless installed["yabai"]
brew "asmvik/formulae/skhd", trusted: true unless installed["skhd"]
brew "felixkratz/formulae/sketchybar", trusted: true
cask "raycast"
cask "font-fira-code-nerd-font"
cask "font-sketchybar-app-font" unless File.exist?(File.expand_path("~/Library/Fonts/sketchybar-app-font.ttf"))
cask "sf-symbols"

# Shell
brew "zsh-autosuggestions"
brew "zsh-syntax-highlighting"

# This repo needs these
brew "mise"
brew "dotenvx/brew/dotenvx", trusted: true unless installed["dotenvx"]
brew "make"

# Command line
brew "bat"
brew "eza"
brew "fd"
brew "ffmpeg"
brew "fzf"
brew "htop"
brew "imagemagick"
brew "jq"
brew "poppler"
brew "ripgrep"
brew "sevenzip"
brew "typst"
brew "yq"
brew "yt-dlp"
brew "zoxide"

# Network
brew "curl"
brew "openssh"
brew "wget"

# Git
brew "actionlint"
brew "gh"
brew "git"
brew "git-delta"
brew "git-lfs"
brew "gitleaks"
brew "pre-commit"

# Languages
brew "bun"
brew "fnm"
brew "lua"
brew "uv"

# Containers, cloud and databases
brew "awscli"
brew "mongosh"
cask "docker-desktop"
cask "gcloud-cli"
cask "mongodb-compass"
cask "redis-insight"

# AI
brew "opencode"
cask "antigravity"
cask "antigravity-cli" unless installed["agy"]
cask "antigravity-ide"
cask "chatgpt"
cask "claude"
cask "claude-code@latest"
cask "codex"
cask "grok-build-app" # Cursor
cask "stablyai/orca/orca", trusted: true
cask "zed-delta"

# Apps
cask "cloudflare-warp"
cask "google-chrome"
cask "spotify"
cask "sublime-text"
cask "zed"
cask "zoom"

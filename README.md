# quocnguyen's dotfiles

Personal dotfiles for macOS: the stack I actively use and how it's set up.

## Fonts

- [JetBrains Mono & JetBrains Mono NL (no ligatures)](https://github.com/podkovyrin/JetBrainsMono/blob/feature/no-ligatures-1-0-3/no-ligatures/JetBrainsMonoNL-Medium.ttf)
- [FiraCode Nerd Font](https://github.com/tonsky/FiraCode) (Used by iTerm2)
- [sketchybar-app-font](https://github.com/kvndrsslr/sketchybar-app-font) (Used by sketchybar)
- [SF Symbols](https://developer.apple.com/sf-symbols/) (Used by sketchybar)

## Core Tools

- **GNU Stow** — symlink/dotfile manager
- **zsh & Oh My Zsh**
  - [zsh-autosuggestions](https://github.com/zsh-users/zsh-autosuggestions)
  - [zsh-syntax-highlighting](https://github.com/zsh-users/zsh-syntax-highlighting)
- **tmux** — terminal multiplexer



## CLI Utilities

- `fzf` — fuzzy finder
- `fd` — file finder
- `eza` — `ls` replacement
- `zoxide` — smarter `cd`
- `ripgrep` — recursive search
- `bat` — `cat` with syntax highlighting
- `jq` / `yq` — JSON / YAML processors
- `fastfetch` — system info
- `htop` — process viewer
- `ffmpeg` / `imagemagick` — media / image processing
- `7zip` — archives
- `poppler` — PDF utilities
- `yazi` — terminal file manager



## Development Stack

- **System** — `curl`, `wget`, `openssh`, `make`
- **Git** — `git`, `lazygit`, `git-delta`
- **Containers** — `docker`, `lazydocker`
- **Python** — `uv`, `ruff`
- **JavaScript** — `node`, `npm`, `fnm`
- **Lua** — `lua` (Used by sketchybar)
- **DevOps** — `kubectl` (Optional)
- **Cloud** — `gcloud`, `bq`, `aws-cli`, `rclone` (Optional)
- **Other** — `pre-commit` with `sqlfmt` (Optional)



## AI

- **Editors** — [Antigravity](https://www.antigravity.google/), [Cursor](https://www.cursor.so/)
- **Agents** — Claude, Codex, Antigravity CLI, OpenCode, Grokbot, DSH.
- **MCPs** — Context7, GitHub, Playwright, Notion, Filesystem, Hugging Face, MongoDB, ClickHouse, Langfuse, Datadog, Linear, Slack
- **Orchestration** — Orca (*notice: back up Orca settings manually — they can't be stored in dotfiles*)
- **Memory** — claude-mem
- **Harness** — superpowers



## Desktop Apps

- **Dev** — [Docker Desktop](https://www.docker.com/products/docker-desktop/)
- **Databases** — [MongoDB Compass](https://www.mongodb.com/try/download/compass), [RedisInsight](https://redis.com/redis-enterprise/redis-insight/)
- **Browsers** — [Chrome](https://www.google.com/chrome/), Safari
- **Notes** — [Sublime Text](https://www.sublimetext.com/), [Notion & Notion Calendar](https://www.notion.so/), [Obsidian](https://obsidian.md/)
- **Network** — [Cloudflare](https://www.cloudflare.com/)
- **Secrets** — Apple Passwords
- **Media & Social** — [Spotify](https://www.spotify.com/)



## Operating Systems

- **macOS** — `brew`, `zsh` (Details: `macos/MACOS.md`)



## Repository Layout

- `common/` — cross-platform configs
- `macos/` — macOS-only configs and docs
- `config/paths.json` — app → `$HOME` path per OS (read by `scripts/stow.sh`)
- `apps/` — generated stow target (don't edit by hand)
- `scripts/` — helper scripts
- `archive/` — retired configs



## Usage

1. `scripts/state.sh` — detect and save machine type
2. `scripts/stow.sh` — apply configs from `config/paths.json`
3. `scripts/clean.sh` — clean up generated folders

To add a tool: put its config in `common/` or `macos/`, add a key to `config/paths.json`, then re-run `scripts/stow.sh`.

## Author

**Quoc Nguyen** — [GitHub](https://github.com/quocnguyenx43/) · [LinkedIn](https://www.linkedin.com/in/quocnguyenx43/) · [Email](mailto:quocnguyenx43@gmail.com)
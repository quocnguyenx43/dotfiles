# quocnguyen's dotfiles

Personal dotfiles for macOS and Arch Linux: the stack I actively use and how it's set up.

## Fonts

- [JetBrains Mono &amp; JetBrains Mono NL (no ligatures)](https://github.com/podkovyrin/JetBrainsMono/blob/feature/no-ligatures-1-0-3/no-ligatures/JetBrainsMonoNL-Medium.ttf) (Used by iTerm2)
- [FiraCode Nerd Font](https://github.com/tonsky/FiraCode) (Used by iTerm2)
- [sketchybar-app-font](https://github.com/kvndrsslr/sketchybar-app-font) (Used by sketchybar)
- [SF Symbols](https://developer.apple.com/sf-symbols/) (Used by sketchybar)

## Core Tools

- **GNU Stow** — symlink/dotfile manager
- **zsh &amp; Oh My Zsh**
  - [zsh-autosuggestions](https://github.com/zsh-users/zsh-autosuggestions)
  - [zsh-syntax-highlighting](https://github.com/zsh-users/zsh-syntax-highlighting)
- **tmux** — terminal multiplexer

## CLI Utilities

- `fzf` — fuzzy finder
- `fd` / `fdfind` — file finder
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
- `wl-clipboard` — clipboard (Linux only)

## Development Stack

- **System** — `curl`, `wget`, `openssh`, `make`
- **Git** — `git`, `lazygit`, `git-delta`
- **Containers** — `docker`, `lazydocker`
- **Python** — `uv`, `ruff`
- **JavaScript** — `node`, `npm`, `fnm`
- **Lua** — `lua` (Used by sketchybar)
- **JVM** — `coursier` (`cs`, JDK, scala, sbt) (Optional, for Spark/Flink)
- **Go** — `go` (Optional)
- **Rust** — `cargo` (Optional)
- **DevOps** — `kind` / `minikube`, `kubectl`, `kubectx` / `kubens`, `k9s`, `helm`, `kustomize`, `terraform` (Optional)
- **Cloud** — `gcloud`, `bq`, `aws-cli`, `rclone` (Optional)
- **Other** — `pre-commit` with [`sqlfmt`](https://github.com/tconbeer/sqlfmt) (Optional)

## AI Tooling

- **Editors** — [Antigravity](https://www.antigravity.google/), [Cursor](https://www.cursor.so/)
- **AI** — Claude (Desktop, `claude`), Codex (Desktop, `codex`), Gemini CLI / Antigravity CLI, OpenCode, Grokbot, DSH
- **MCPs** — Context7, GitHub, Playwright, Notion, Filesystem, Docker, Hugging Face, Exa, MongoDB, ClickHouse, Langfuse, Datadog, Linear, Slack
- **Agent tools** — `yt-dlp`
- **Orchestration** — Orca (back up Orca settings manually — they can't be stored in dotfiles), superset.sh, vibe-kanban
- **Memory** — claude-mem (Alternatives: ByteRover CLI, Ruflo)
- **Harness manager** — `npx skills ls` (skills.sh), `npx -y -p ecc-universal@latest ecc` (everything-claude-code)
- **Harness** — superpowers, OpenSpec, spec-kit, everything-claude-code, last30days-skill, vercel-labs/skills (`find-skills`)
- **Proxy** — 9Router
  - `9r-gpt-5.5` — cx/gpt-5.5, cx/gpt-5.5-review
  - `9r-gpt-5.4` — cx/gpt-5.4, cx/gpt-5.4-review
  - `9r-claude-opus` — ag/claude-opus-4-6-thinking, ag/claude-sonnet-4-6, cx/gpt-5.5
  - `9r-claude-sonnet` — ag/claude-sonnet-4-6, ag/gemini-pro-agent
- **Menubar** — ClaudeBar, CodexBar, AgentPet

## Desktop Apps

- **Dev** — [Docker Desktop](https://www.docker.com/products/docker-desktop/), [VMware Fusion](https://www.vmware.com/), [Postman](https://www.postman.com/)
- **Databases** — [DataGrip](https://www.jetbrains.com/datagrip/), [TablePlus](https://tableplus.com/), [Navicat](https://www.navicat.com/), [MongoDB Compass](https://www.mongodb.com/try/download/compass), [RedisInsight](https://redis.com/redis-enterprise/redis-insight/)
- **Browsers** — [Brave](https://brave.com/), [Firefox](https://www.mozilla.org/firefox/), [Chrome](https://www.google.com/chrome/), Safari
- **Notes** — [Sublime Text](https://www.sublimetext.com/), [Notion &amp; Notion Calendar](https://www.notion.so/), [Obsidian](https://obsidian.md/)
- **Network** — [Cloudflare](https://www.cloudflare.com/), [TeamViewer](https://www.teamviewer.com/)
- **Secrets** — Apple Passwords
- **Media &amp; Social** — [CapCut](https://capcut.com/), [Spotify](https://www.spotify.com/), [Zalo](https://zalo.vn/), [Telegram](https://www.telegram.org/), [Discord](https://discord.com/)

## Operating Systems

- **macOS** — `brew`, `zsh` (Details: `os/macos/MACOS.md`)
- **Arch Linux** — `pacman`, `zsh` (Details: `os/arch/ARCH.md`)

## Repository Layout

- `common/` — cross-platform configs
- `macos/` / `arch/` — OS-only configs
- `os/` — OS-specific docs and package lists
- `config/paths.json` — app → `$HOME` path per OS (read by `scripts/stow.sh`)
- `apps/` — generated stow target (don't edit by hand)
- `scripts/` — helper scripts
- `archive/` — retired configs

## Usage

1. `scripts/state.sh` — detect and save machine type
2. `scripts/stow.sh` — apply configs from `config/paths.json`
3. `scripts/clean.sh` — clean up generated folders

To add a tool: put its config in `common/`, `macos/`, or `arch/`, add a key to `config/paths.json`, then re-run `scripts/stow.sh`.

## Author

**Quoc Nguyen** — [GitHub](https://github.com/quocnguyenx43/) · [LinkedIn](https://www.linkedin.com/in/quocnguyenx43/) · [Email](mailto:quocnguyenx43@gmail.com)
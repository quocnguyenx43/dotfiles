# quocnguyen's dotfiles

My personal dotfiles for macOS and Arch Linux. This README documents the stack I **actively use** and how it is set up.

For a broader catalog of tools worth knowing (AI agents, MCPs, proxies, orchestrators, etc.), see [`AI-TOOLBOX.md`](./AI-TOOLBOX.md).

## Table of Contents

- [Fonts](#fonts)
- [Core Tools](#core-tools)
- [CLI Utilities](#cli-utilities)
- [Development Stack](#development-stack)
- [Desktop Applications](#desktop-applications)
- [Operating Systems](#operating-systems)
- [Repository Layout](#repository-layout)
- [Configuration: `config/paths.json`](#configuration-configpathsjson)
- [Scripts](#scripts)
- [Archived](#archived)
- [Author](#author)

---

## Fonts

- [JetBrains Mono & JetBrains Mono NL (no ligatures)](https://github.com/podkovyrin/JetBrainsMono/blob/feature/no-ligatures-1-0-3/no-ligatures/JetBrainsMonoNL-Medium.ttf)
    - Used by iTerm2
- [FiraCode Nerd Font](https://github.com/tonsky/FiraCode)
    - Used by iTerm2
- [sketchybar-app-font](https://github.com/kvndrsslr/sketchybar-app-font)
    - Used by sketchybar
- [SF Symbols](https://developer.apple.com/sf-symbols/)
    - Used by sketchybar

## Core Tools

- **GNU Stow** — symlink/dotfile manager
- **zsh & Oh My Zsh**
    - [zsh-autosuggestions](https://github.com/zsh-users/zsh-autosuggestions)
    - [zsh-syntax-highlighting](https://github.com/zsh-users/zsh-syntax-highlighting)
- **tmux** — terminal multiplexer

## CLI Utilities

> Navigation, search, text, system info, archives. Download the latest version from GitHub.

| Tool | Purpose |
| --- | --- |
| `fzf` | Fuzzy finder |
| `fd` / `fdfind` | Fast file finder |
| `eza` | Modern `ls` replacement |
| `zoxide` | Smarter `cd` |
| `ripgrep` | Fast recursive search |
| `bat` | `cat` with syntax highlighting |
| `jq` | JSON processor |
| `yq` | YAML processor |
| `neofetch` | System info |
| `htop` | Process viewer |
| `ffmpeg` | Media processing |
| `imagemagick` | Image processing |
| `7zip` / `sevenzip` | Archives |
| `poppler` | PDF utilities |
| `wl-clipboard` | Clipboard (Linux only; install with `apt`) |
| `yazi` | Terminal file manager |

## Development Stack

> Languages, build tools, and dev helpers. Items marked _optional_ are only
> installed for specific use cases.

- **System tools**
    - `curl`
    - `wget`
    - `git`
    - `openssh` (`ssh-keygen`, `ssh-add`, `ssh -T git@<name>`)
- **Build tools**
    - `make`
- **Version control**
    - `git`
    - `lazygit`
- **Containers**
    - `docker`
    - `lazydocker`
- **Python**
    - `uv`
    - `ruff`
- **Lua** (used by sketchybar)
    - `lua`
- **DevOps** _(optional)_
    - `kind` / `minikube`
    - `kubectl`
    - `kubectx` / `kubens`
    - `k9s`
    - `helm`
    - `kustomize`
    - `terraform`
- **JVM stack (Spark, Flink)** _(optional)_
    - `coursier` (`cs`, JDK, scala, scalac, sbt)
- **JavaScript** _(optional)_
    - `nodejs` (`node`)
    - `npm`
    - `fnm`
- **Go** _(optional)_
    - `go`
- **Rust** _(optional)_
    - `cargo`
- **Editor integration** _(optional)_
    - `neovim` (recommended: build from source; add to PATH in `.zshenv` on Linux)
- **Cloud** _(optional)_
    - `gcloud` (GCP)
    - `bq` (BigQuery)
    - `aws-cli` (AWS)
    - `rclone`
- **Others**
    - `pre-commit` (with [`sqlfmt`](https://github.com/tconbeer/sqlfmt) as an example hook)

## Desktop Applications

### Code Editors & IDEs
- [Antigravity](https://www.antigravity.google/) — with Antigravity coding agent
- [Cursor](https://www.cursor.so/) — with Cursor coding agent
- [Visual Studio Code](https://code.visualstudio.com/)
- [PyCharm](https://www.jetbrains.com/pycharm/)
- [Xcode](https://developer.apple.com/xcode/) — macOS-only
- [Neovim](https://neovim.io/)

### AI & Coding Agents (CLI)
- [Claude](https://www.anthropic.com/products/claude) — `claude-code` CLI + web/desktop
- [OpenAI Codex](https://platform.openai.com/docs/guides/code) — CLI coding agent
- [Gemini CLI](https://ai.google.dev/)

### Terminal Emulators
- [WezTerm](https://wezfurlong.org/wezterm/)

### Development Tools
- [Docker Desktop](https://www.docker.com/products/docker-desktop/)
- [VMware Fusion/Workstation](https://www.vmware.com/)
- [Postman](https://www.postman.com/)
- [DataGrip](https://www.jetbrains.com/datagrip/) — database IDE
- [TablePlus](https://tableplus.com/) — database GUI
- [Navicat](https://www.navicat.com/)
- [MongoDB Compass](https://www.mongodb.com/try/download/compass)
- [RedisInsight](https://redis.com/redis-enterprise/redis-insight/)

### Browsers
- [Brave](https://brave.com/)
- [Firefox](https://www.mozilla.org/firefox/)
- [Google Chrome](https://www.google.com/chrome/)
- [Safari](https://www.apple.com/safari/)

### Notes & Productivity
- [Sublime Text](https://www.sublimetext.com/)
- [Notion & Notion Calendar](https://www.notion.so/)
- [Obsidian](https://obsidian.md/)

### Network & Connection
- [Cloudflare](https://www.cloudflare.com/)
- [OpenVPN](https://openvpn.net/)
- [TeamViewer](https://www.teamviewer.com/)

### Secrets
- [KeePassXC](https://keepassxc.org/)
- [Apple Passwords](https://support.apple.com/en-us/HT209966)

### Media & Social
- [CapCut](https://capcut.com/)
- [Spotify](https://www.spotify.com/)
- [Zalo](https://zalo.vn/)
- [Telegram](https://www.telegram.org/)
- [Discord](https://discord.com/)

---

## Operating Systems

### macOS
- Package manager: `brew`
- Default shell: `zsh`
- Details: `os/macos/MACOS.md`

### Arch Linux
- Package manager: `pacman`
- Default shell: `zsh`
- Details: `os/arch/ARCH.md`

## Repository Layout

- `os/` — OS-specific configs and package lists.
- `scripts/` — helper scripts to manage dotfiles.
- `common/` — cross-platform configs.
- `macos/` — macOS-only configs.
- `arch/` — Arch Linux-only configs.
- `config/paths.json` — mapping from app name → OS-specific config path under
  `$HOME` that `scripts/stow.sh` uses to copy/sync configs.
- `apps/` — a mirror of the target paths that `scripts/stow.sh` populates; you
  normally don't edit this by hand.
- `archive/` — old configs that are no longer used.

## Configuration: `config/paths.json`

- `scripts/stow.sh` reads `config/paths.json` with `jq` and uses the OS detected
  by `scripts/state.sh` to pick the right path for each app.
- The `common` section has entries like
  `"claude": { "folder": "claude", "macos": ".config/claude", "arch": ".config/claude" }`
  so the same config is copied to the correct `$HOME` path on both OSes.
- The `macos` and `arch` sections hold OS-specific tools (window managers,
  status bars, etc.), each mapped to a single path under `$HOME`.

To add a new tool:
1. Add its directory under `common/`, `macos/`, or `arch/` (e.g. `common/wezterm/`).
2. Add a key to `config/paths.json` with the appropriate macOS/Arch paths.
3. Re-run `scripts/state.sh` (if needed) and `scripts/stow.sh`.

## Scripts

Run in order:

1. `scripts/state.sh` — detect and save machine type.
2. `scripts/stow.sh` — apply configs based on `config/paths.json`.
3. `scripts/clean.sh` — clean up generated folders.

`scripts/utils.sh` is a shared helper used by the other scripts.

## Archived

- Fonts:
    - [0xProto Nerd Font](https://github.com/ryanoasis/nerd-fonts/releases/latest) — used by polybar
    - [Symbols Nerd Font](https://github.com/ryanoasis/nerd-fonts/releases/latest) — used by polybar

## Author

**Maintained by Quoc Nguyen**

- GitHub: [@quocnguyenx43](https://github.com/quocnguyenx43/)
- LinkedIn: [@quocnguyenx43](https://www.linkedin.com/in/quocnguyenx43/)
- Email: [quocnguyenx43@gmail.com](mailto:quocnguyenx43@gmail.com)

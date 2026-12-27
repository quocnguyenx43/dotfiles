# AI Toolbox

Tools and configs no longer in use, or about to be dropped. Removed from `README.md`.

## Core Tools

- **tmux** — terminal multiplexer (Config: `archive/common/tmux/`), `tmuxinator`, oh-my-zsh `tmux` / `tmuxinator` / `ubuntu` plugins
- **GNU Stow** — symlink manager, replaced by `mise`

## Fonts

- JetBrains Mono & JetBrains Mono NL (no ligatures)

## CLI Utilities

- `fastfetch` — system info
- `yazi` — terminal file manager (Config: `archive/common/yazi/`)
- `espeak-ng` — text-to-speech
- `fdfind` — file finder (Ubuntu name for `fd`)
- `wl-clipboard` — clipboard (Linux only)

## Development Stack

- **JVM** — `coursier` (`cs`, JDK, scala, sbt) (Optional, for Spark/Flink)
- **Git** — `lazygit`
- **Containers** — `lazydocker`
- **Cloud** — `bq`, `rclone` (Config: `archive/common/rclone/`, credentials redacted)
- **Python** — `ruff`, `harbor`, `sqlfmt`
- **Go** — `go`
- **Rust** — `cargo`
- **DevOps** — `kind` / `minikube`, `kubectx` / `kubens`, `k9s`, `helm`, `kustomize`, `terraform`

## AI

- **Editors** — Zed, Windsurf, Neovim
- **Agents** — Gemini CLI, GitHub Copilot, Qwen Code, Kimi Code, DeepSeek Coder, Jules
- **MCPs** — Docker, Exa, code-review-graph
- **Orchestration** — superset.sh, vibe-kanban, Conductor
- **Memory** — ByteRover CLI, Ruflo
- **Harness manager** — `npx skills ls` (skills.sh), `npx -y -p ecc-universal@latest ecc` (everything-claude-code)
- **Harness** — superpowers, OpenSpec, spec-kit, everything-claude-code, last30days-skill, vercel-labs/skills (`find-skills`), anthropics/feature-dev, anthropics/frontend-design
- **Video** — [claude-video](https://github.com/bradautomates/claude-video) (`/watch`: turns a video URL or file into timestamped frames and a transcript for the agent; needs `ffmpeg`, `yt-dlp`, Python 3.10+)
- **Visuals** — [anatomy](https://github.com/wheresryan22/anatomy) (skill: interactive isometric SVG figures of machines and systems; install by `git clone` into `~/.claude/skills/anatomy`)
- **Experiments** — [researcher](https://github.com/krzysztofdudek/ResearcherSkill) (plugin `researcher@researcher-marketplace`: runs repeated experiments to tune a measurable target, keeps wins, drops failures)
- **Document review** — [egm](https://github.com/google/elephant-goldfish-model) (plugin `egm@egm`: develops ideas with context and reviews documents with fresh eyes)
- **Repo docs** — CodeWiki, DeepWiki
- **Proxy** — 9Router (Config: `archive/common/codex-9router/`)
  - `9r-gpt-5.5` — cx/gpt-5.5, cx/gpt-5.5-review
  - `9r-gpt-5.4` — cx/gpt-5.4, cx/gpt-5.4-review
  - `9r-claude-opus` — ag/claude-opus-4-6-thinking, ag/claude-sonnet-4-6, cx/gpt-5.5
  - `9r-claude-sonnet` — ag/claude-sonnet-4-6, ag/gemini-pro-agent
- **Menubar** — ClaudeBar, CodexBar, AgentPet

## Desktop Apps

- **Terminal** — [iTerm2](https://iterm2.com/) (Config: `archive/iterm2/`)
- **Dev** — [VMware Fusion](https://www.vmware.com/), [Postman](https://www.postman.com/)
- **Databases** — [DataGrip](https://www.jetbrains.com/datagrip/), [TablePlus](https://tableplus.com/), [Navicat](https://www.navicat.com/)
- **Browsers** — [Brave](https://brave.com/), [Firefox](https://www.mozilla.org/firefox/)
- **Notes** — [Obsidian](https://obsidian.md/)
- **Network** — [TeamViewer](https://www.teamviewer.com/), [Proxyman](https://proxyman.io/), [mitmproxy](https://mitmproxy.org/)
- **Games & Emulators** — [Steam](https://store.steampowered.com/), [BlueStacks](https://www.bluestacks.com/)
- **Media & Social** — [CapCut](https://capcut.com/), [Zalo](https://zalo.vn/), [Telegram](https://www.telegram.org/), [Discord](https://discord.com/)

## Operating Systems

- **Arch Linux** — `pacman`, `zsh` (Details: `archive/arch/ARCH.md`)

## Repository Layout

- `arch/` — Arch-only configs
- `os/` — OS-specific docs and package lists

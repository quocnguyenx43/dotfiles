# quocnguyen's dotfiles

Personal dotfiles for macOS: the stack I actively use and how it's set up.

## Fonts

- [FiraCode Nerd Font](https://github.com/tonsky/FiraCode) (Used by Editor)
- [sketchybar-app-font](https://github.com/kvndrsslr/sketchybar-app-font) (Used by sketchybar)
- [SF Symbols](https://developer.apple.com/sf-symbols/) (Used by sketchybar)

## Core Tools

- **GNU Stow** — symlink/dotfile manager
- **zsh & Oh My Zsh**
  - [zsh-autosuggestions](https://github.com/zsh-users/zsh-autosuggestions)
  - [zsh-syntax-highlighting](https://github.com/zsh-users/zsh-syntax-highlighting)

## CLI Utilities

- `fzf` — fuzzy finder
- `fd` — file finder
- `eza` — `ls` replacement
- `zoxide` — smarter `cd`
- `ripgrep` — recursive search
- `bat` — `cat` with syntax highlighting
- `jq` / `yq` — JSON / YAML processors
- `htop` — process viewer
- `ffmpeg` / `imagemagick` — media / image processing
- `yt-dlp` — video / audio downloader (uses `ffmpeg` to merge streams)
- `7zip` — archives
- `poppler` — PDF utilities

## Development Stack

- **System** — `curl`, `wget`, `openssh`, `make`
- **Git** — `git`, `gh`, `git-delta`
- **Containers** — `docker`
- **Python** — `uv`
- **JavaScript** — `node`, `npm`, `fnm`, `bun`
- **Lua** — `lua` (Used by sketchybar)
- **DevOps** — `kubectl` (Optional)
- **Cloud** — `gcloud`, `aws-cli` (Optional)
- **Databases** — `mongosh`, MongoDB Compass, Redis Insight
- **Other** — `pre-commit`, `actionlint`
- **Work (Lumin)** — `mise`, `dvc`

## AI

- **Editors** — [Antigravity](https://www.antigravity.google/), [Cursor](https://www.cursor.so/), Delta
- **Agents** — Claude, Codex, Antigravity CLI, OpenCode, Grokbot, DSH, Hermes Agent (*notice: not in dotfiles — move it with its own backup, see [Hermes Agent](#hermes-agent)*)
- **MCPs** — Context7, GitHub, Playwright, Notion, Filesystem, Hugging Face, MongoDB, ClickHouse, Langfuse, Datadog, Linear, Slack
- **Orchestration** — Orca (*notice: back up Orca settings manually — they can't be stored in dotfiles*)
- **Memory** — claude-mem

## Hermes Agent

Hermes keeps config, API keys, memory, skills and sessions together in `~/.hermes`, and rewrites `config.yaml` itself, so dotfiles does not track it. Move it to a new Mac with its own backup:

```bash
# Old Mac: one zip with everything (config.yaml, .env, auth.json, SOUL.md, memories, skills, sessions, cron)
hermes backup -o ~/hermes.zip

# New Mac: install Hermes, then restore and check
hermes import ~/hermes.zip
hermes doctor
```

- The zip holds API keys (`.env`, `auth.json`): copy it by AirDrop or USB, never commit it, and delete it after the import.
- `hermes doctor` flags paths that do not exist on the new Mac, such as MCP servers that point into other apps.

## Claude Harness

Plugins, skills and rules that shape how Claude Code behaves, grouped by role. Plugins: `common/claude/settings.json` (`enabledPlugins`). Instructions, rules and own skills: [qn-agentkit](https://github.com/quocnguyenx43/qn-agentkit). Tool installers: `scripts/agents/`. `make` (or `make agents`) installs both.

| Group | What it does | Items | Source |
| --- | --- | --- | --- |
| Engineering | Grilling, spec and ticket flows, TDD, code review, domain modelling | [mattpocock-skills](https://github.com/mattpocock/skills) | plugin |
| Memory | Persists observations across sessions | [claude-mem](https://github.com/thedotmack/claude-mem) | plugin |
| Output quality | Filters generic AI text, code, UI; cuts AI-sounding prose | [antislop](https://github.com/miqdadbadjuber/anti-slop), [humanizer](https://github.com/blader/humanizer) | plugin |
| Output format | Answer first, ADHD-friendly responses | [i-have-adhd](https://github.com/ayghri/i-have-adhd) | plugin |
| Safety | Flags insecure code while editing | security-guidance | plugin |
| Web access | Read and search Twitter, Reddit, YouTube, GitHub (off globally, enable per project) | [agent-reach](https://github.com/Panniantong/agent-reach) | skill, `scripts/agents/agent-reach.sh` |
| Google Workspace | Gmail, Calendar, Drive, Docs, Sheets from the terminal (MCP per project) | [gogcli](https://github.com/openclaw/gogcli) | skill + CLI, `scripts/agents/gog.sh` |
| Reverse engineering | Inspect binaries, apps, websites through an MCP (off globally, enable per project) | [rea](https://github.com/morluto/rea) | skill + MCP, `scripts/agents/rea.sh` |
| Personal | Repo scout, papers scout, idea miner, scholarship finder | `qn-*` | qn-agentkit |
| Config | Global instructions and rules | `AGENTS.md`, `rules/` | qn-agentkit |
| Config | Statusline, permissions, output style | `statusline.sh`, `settings.json` | own |
| Audit | Rubric audit of this machine and the dotfiles repo | `qn-dotfiles-audit` | qn-agentkit |

Plugins install from `extraKnownMarketplaces` on first launch.

Skill run artifacts and ledgers live in `~/qn/agent-artifacts/skills/<skill>/` (outside this repo). When you change device, sync this folder to the new device by hand, or the scout ledgers and past runs are lost.

## Desktop Apps

- **Dev** — [Docker Desktop](https://www.docker.com/products/docker-desktop/)
- **Databases** — [MongoDB Compass](https://www.mongodb.com/try/download/compass), [RedisInsight](https://redis.com/redis-enterprise/redis-insight/)
- **Browsers** — [Chrome](https://www.google.com/chrome/), Safari
- **Notes** — [Sublime Text](https://www.sublimetext.com/), [Notion & Notion Calendar](https://www.notion.so/)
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

## Keys and Private Configs

Keys, SSH, MCP and work configs live in a separate private repo with the same folder layout, at `$DOTFILES_PRIVATE` (default: `../dotfiles-private`). `scripts/stow.sh` copies its folders on top of the ones here and fills the `*.tpl` files with its keys. Without that repo the install still works: templates keep their placeholders.

## Usage

1. `scripts/state.sh` — detect and save machine type
2. `scripts/stow.sh` — apply configs from `config/paths.json`
3. `scripts/clean.sh` — clean up generated folders

To add a tool: put its config in `common/` or `macos/`, add a key to `config/paths.json`, then re-run `scripts/stow.sh`.

## Author

**Quoc Nguyen** — [GitHub](https://github.com/quocnguyenx43/) · [LinkedIn](https://www.linkedin.com/in/quocnguyenx43/) · [Email](mailto:quocnguyenx43@gmail.com)

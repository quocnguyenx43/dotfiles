# quocnguyen's dotfiles

Personal dotfiles for macOS: the stack I actively use and how it's set up.

## Fonts

- [FiraCode Nerd Font](https://github.com/tonsky/FiraCode) (Used by Editor)
- [sketchybar-app-font](https://github.com/kvndrsslr/sketchybar-app-font) (Used by sketchybar)
- [SF Symbols](https://developer.apple.com/sf-symbols/) (Used by sketchybar)

## Core Tools

- [mise](https://mise.jdx.dev/dotfiles.html) — dotfile manager (links, templates, merges)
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
- **Work (Lumin)** — `dvc`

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

- `mise.toml` — which file goes where in `$HOME`
- `mise.keys.toml` — the same, for files that need keys
- `mise.personal.toml` — the profile of personal machines
- `secret-profiles.conf` — which app gets which key (key names only)
- `common/` — cross-platform configs
- `macos/` — macOS-only configs and docs
- `scripts/agents.sh` — installs every agent tool; one file per tool in `scripts/agents/`
- `scripts/with-secrets.sh` — runs an app with only the keys listed for it in `secret-profiles.conf`
- `archive/` — retired configs

## Keys and Work Configs

Every app has its config here. A separate private repo, at `$DOTFILES_PRIVATE` (default: `../dotfiles-private`), holds only the keys and what my job adds on top. Without it the install still works and skips the files that need keys.

## Usage

- `make install PROFILE=work` (or `personal`) — first run; the profile is saved for the next `make install`
- `make status` — files that differ from the repos
- `make agents` — agent instructions, skills and tools only (`ARGS=--dry-run` previews)
- `make encrypt` — encrypt the values you typed in `.env.encrypted`; `make decrypt` writes a readable copy to `.env`

To add a config: put the file in `common/` or `macos/`, then add a line to `mise.toml`. If it needs a key, write `{{ get_env(name="KEY_NAME") }}` in a `.tera` file and add the line to `mise.keys.toml`.

## Author

**Quoc Nguyen** — [GitHub](https://github.com/quocnguyenx43/) · [LinkedIn](https://www.linkedin.com/in/quocnguyenx43/) · [Email](mailto:quocnguyenx43@gmail.com)

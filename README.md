# quocnguyen's dotfiles

My personal dotfiles for macOS and Arch Linux. This README documents the stack I **actively use** and how it is set up.

For a broader catalog of tools worth knowing (AI agents, MCPs, proxies, orchestrators, etc.), see [`AI-TOOLBOX.md`](./AI-TOOLBOX.md).

## Fonts
- [JetBrains Mono & JetBrains Mono NL (no ligatures)](https://github.com/podkovyrin/JetBrainsMono/blob/feature/no-ligatures-1-0-3/no-ligatures/JetBrainsMonoNL-Medium.ttf)
    - Used by WezTerm and iTerm2
- [FiraCode Nerd Font](https://github.com/abc)
    - Used by WezTerm and iTerm2
- [sketchybar-app-font](https://github.com/kvndrsslr/sketchybar-app-font)
    - Used by sketchybar (MacOS)
- [SF Symbols](https://github.com/SF)
    - Used by sketchybar (MacOS)

## Core Tools
- **GNU Stow**
- **zsh & Oh My Zsh**:
    - [zsh-autosuggestions](https://github.com/zsh-users/zsh-autosuggestions)
    - [zsh-syntax-highlighting](https://github.com/zsh-users/zsh-syntax-highlighting)
- **tmux**
- **Wezterm**

## CLI Utilities

> Navigation, search, text, sys-info, archives. Download the lastest version on Github.

- fzf
- fd / fdfind
- eza
- zoxide
- ripgrep
- bat
- jq
- yq
- neofetch
- htop
- ffmpeg
- imagemagick
- 7zip / sevenzip
- poppler
- wl-clipboard (Linux only; install with `apt`)
- yazi

## Development Stack

> Languages, build tools, dev helpers

- **System tools**:
    - curl
    - wget
    - git
    - openssh
        - ssh-keygen
        - ssh-add
        - ssh -T git@<name>
- **Build tools**:
    - make
- **Version control**:
    - git
    - lazygit
- **Containers**:
    - docker
    - lazydocker
- **DevOps (not really necessary, for specific use cases)**:
    - kind / minikube
    - kubectl
    - kubectx / kubens
    - k9s
    - helm
    - kustomize
    - terraform
- **Python**:
    - uv
    - ruff
- **JVM stack (Spark, Flink) - (not really necessary, for specific use cases)**:
    - coursier (`cs`, JDK, scala, scalac, sbt)
- **JavaScript (not really necessary, for specific use cases)**:
    - nodejs (node)
    - npm
    - fnm
- **Go (not really necessary, for specific use cases)**:
    - go
- **Rust (not really necessary, for specific use cases)**:
    - cargo
- **lua (for sketchybar to use)**
    - lua
- **Editor integration (not really necessary, for specific use cases)**:
    - neovim (recommended: build from source; add to PATH in .zshenv for Linux)
- **Cloud (not really necessary, for specific use cases)**:
    - gcloud (GCP)
    - bq (for BigQuery)
    - aws-cli (AWS)
    - rclone
- **Others**:
    - pre-commit (with [`sqlfmt`](https://github.com/sqlfmt/sqlfmt) as an example hook)

## Desktop Applications

### Code Editors & IDEs
- [Antigravity](https://www.antigravity.google/)
    - Antigravity Coding Agent
- [Cursor](https://www.cursor.so/)
    - Cursor Coding Agent
- [Visual Studio Code](https://code.visualstudio.com/)
- [Xcode](https://developer.apple.com/xcode/)
    - macOS-only
- [PyCharm](https://www.jetbrains.com/pycharm/)
- [Neovim](https://neovim.io/)
- [OpenCode]
- [CLI Coding Agent]
- [Gemini CLI]
- [Antigravity CLI]

### Other (worth knowing, do not use)
- Devin
- Lovable
- [GitHub Copilot]
- [Aider]
- [Cline]
- [RooCode]
- [Windsuft]
- [Zed]


### AI & Coding Agents
- [Claude](https://www.anthropic.com/products/claude)
    - Claude-code CLI
    - Claude-code web/desktop
- [OpenAI Codex](https://platform.openai.com/docs/guides/code)
    - CLI Coding Agents
- [Gwen Code](https://qwen.ai/qwencode)
- [Jules](https://jules.ai/)
    - Web-based Coding Agent
    - CLI Coding Agent
- [Gemini](https://www.cursor.so/)
    - CLI Coding Agent

### AI & LLM Runtime
- [Ollama](https://ollama.com/)
- [llama.cpp](https://github.com/ggerganov/llama.cpp)
- [LM Studio](https://lmstudio.ai/)

### AI Token Monitor
- ClaudeBar (MacOS)
- CodexBar
- meterbar
- https://github.com/ntd4996/agentpet

### Agents
- [Antigravity Manager](https://github.com/lbjlaq/Antigravity-Manager)
- [skills.sh](https://skills.sh)
- [Antigravity Awesome Skills](https://github.com/sickn33/antigravity-awesome-skills)
- Unified Memory Layer for Multiple Coding Agents:
    - [cipher](https://github.com/campfirein/cipher)
    - [Mem0]
- [dsclca12/auto_reg]
- [asz798838958/aBaiAutoplus]

### Orchestrator

#### Managers
superset.sh
vibe-kanban
Conductor
cmux

#### Coordinators
ClaudeFlow (Ruflo)

### Proxies

- [CLIProxyAPI]
- [9Router]
- [rtk]

### Less token

- [caveman]

### MCPs (remote server)
- Context7
- GitHub
- HuggingFace
- Playwright
- Memory/Search
- Filesystem
- Docker
- Notion

### Skills
- `anthropic/feature-dev`
- `anthropic/memory-bank`
- `anthropic/frontend-design`

### Plugins
- `claude-plugins-official/superpowers`
- `addyosmani/agent-skills`
    - Skills: context-engineering/, debugging/, api-and-interface-design/
- `everything-claude-code` (really good for build agents - Evaluation Driven Development)
    - Rules: common, python, typescript
    - Skills:
        - eval-harness/, autonomous-loops/, iterative-retrieval/, continuous-learning-v2/
        - cost-aware-llm-pipeline/, regex-vs-llm-structured-text/
        - Coding (deterministic): frontend-patterns/, backend-patterns/, database-migrations/, deployment-patterns/
- mvanhorn/last30days-skill -> Nice for news report

### Dependent tools
- `gh` <- Using for claude --autofix-pr

### Knowledge Graph
- `uv tool install code-review-graph`
- `claude-mem`

### Nice
- `github/spec-kit`
- `OpenSpec`
- `CLI-Anything`
- `huggingface-cli` (install as a tool)
- `vllm` (install as a tool)

### Agent
- `DeerFlow`
- `Harness`

### SaaS AI
- `Viktor AI`
- `Manus AI`

### Codebase Understanding
- [CodeWiki](https://github.com/quocnguyenx43/CodeWiki)
    - Explore internal/public codebases
- [DeepWiki](https://github.com/quocnguyenx43/deepwiki)
    - Explore internal/public codebases
- [Sourcegraph](https://sourcegraph.com/)
    - Code search

### Terminal Emulators
- [WezTerm](https://wezfurlong.org/wezterm/)

### Development Tools
- [Docker Desktop](https://www.docker.com/products/docker-desktop/)
- [VMware Fusion/Workstation](https://www.vmware.com/)
- [Postman](https://www.postman.com/)
- [DataGrip](https://www.jetbrains.com/datagrip/)
    - Database IDE
- [TablePlus](https://tableplus.com/)
    - Database GUI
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
- [Capcut](https://capcut.com/)
- [Spotify](https://www.spotify.com/)
- [Zalo](https://zalo.vn/)
- [Telegram](https://www.telegram.org/)
- [Discord](https://discord.com/)

---

## macOS
- Package manager: `brew`
- Default shell: `zsh`
- Details: `os/macos/MACOS.md`.

## Arch Linux
- Package manager: `pacman`
- Default shell: `zsh`
- Details: `os/arch/ARCH.md`.

## Repository Layout

- `os/`: OS-specific configs and package lists.
- `scripts/`: Helper scripts to manage dotfiles.
- `common/`: Cross-platform configs.
- `macos/`: MacOS-only configs.
- `arch/`: Arch Linux-only configs.
- `config/paths.json`: Mapping from app name → OS-specific config path under `$HOME` that `scripts/stow.sh` Uses to copy/sync configs.
- `apps/`: A mirror of the target paths that `scripts/stow.sh` populates; you normally don’t edit this by hand.
- `archive/`: Old configs that are not used.

## How `config/paths.json` is used

- Choose correct version of:
    - `ssh`
- `scripts/stow.sh` reads `config/paths.json` with `jq` and uses the `OS` detected by `scripts/state.sh` to pick the right path for each app.
- Section `common` has entries like `"claude": { "folder": "claude", "macos": ".config/claude", "arch": ".config/claude" }` so the same config is copied to the correct `$HOME` path on both OSes.
- Sections `macos` and `arch` hold OS-specific tools (window managers, status bars, etc.), each mapped to a single path under `$HOME`.

To add a new tool:
- Add its directory under `common/`, `macos/`, or `arch/` (e.g. `common/wezterm/`).
- Add a key to `config/paths.json` with the appropriate macOS/Arch paths.
- Re-run `scripts/state.sh` (if needed) and `scripts/stow.sh`.

## Scripts

### Run in order:

- `scripts/state.sh` — detect and save machine type.
- `scripts/stow.sh` — apply configs based on `config/paths.json`, inject vars, render templates.
- `scripts/clean.sh` — cleanup generated folders.
- `scripts/utils.sh` - used by other scripts.

## Secrets & template rendering

Configs that need a per-user value (git identity, MCP tokens, …) are checked in as `*.tpl`
files with `${VAR}` placeholders (e.g. `common/cursor/mcp/mcp.json.tpl`,
`common/git/.gitconfig.tpl`). At stow time `scripts/stow.sh` substitutes the placeholders
with `envsubst` and drops the `.tpl` suffix.

**`keys/.env.encrypted` is the single source of truth** for every template var
(`GIT_EMAIL`, `GIT_NAME`, `GITHUB_USER`, `GITHUB_PAT`, future API keys…). It is encrypted
with [dotenvx](https://dotenvx.com) so it's safe to commit. `stow.sh` decrypts it **on the
fly** straight into its process env (no plaintext file on disk) using the private
`keys/.env.keys`.

Workflow:

1. Put real values in `keys/.env.encrypted`, then `make encrypt` (encrypts in place).
2. Commit `keys/.env.encrypted`. Keep `keys/.env.keys` private (gitignored) — copy it
   to other machines out of band.
3. `make install` runs state → stow and renders everything.

On a machine without `keys/.env.keys`, vars can't be decrypted, so each one falls back to a
`YOUR_<NAME>__UNSET` sentinel (the shell prints a warning instead of leaking a broken
`${VAR}` into the config). `make decrypt` materializes `keys/.env` plaintext only when you
explicitly want to inspect values.

## Archived

- Fonts:
    - Archived: [0xProto Nerd Font](https://github.com/ryanoasis/nerd-fonts/releases/latest) (Nerd Font)
        - Use by polybar
    - Archived: [Symbols Nerd Font](https://github.com/ryanoasis/nerd-fonts/releases/latest)
        - Use by polybar

## Author
__Maintained by Quoc Nguyen__
- GitHub: [@quocnguyenx43](https://github.com/quocnguyenx43/)
- LinkedIn: [@quocnguyenx43](https://www.linkedin.com/in/quocnguyenx43/)
- Email: [quocnguyenx43@gmail.com](mailto:{quocnguyenx43@gmail.com})


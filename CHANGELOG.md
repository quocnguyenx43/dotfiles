# CHANGELOG

All notable changes to this project will be documented in this file.

## Will do

- Create symlinks for exentions between Code, Cursor, Antigravity.
- Fix `os`
  - `MACOS.md` & `ARCH.md`
  - Script setting up for specific os.
  - Packages file (for specific package manager: `brew`, `apt`, `yay`)

## [0.1.0] - 2025-12-01

### Added

- Restructured repository layout.
- Documented usage of `config/paths.json` and repository layout in `README.md`.
- Added `config/secrets_example.json` as a template for local secrets configuration.
- Added `scripts/check_env.sh` for environment health checks on macOS and Ubuntu.
- Set up `pre-commit` with `shfmt`, `shellcheck`, and `stylua` for shell and Neovim Lua files.

## [0.1.0] - 2025-12-12

### Added

- Added `MACOS.md` and `UBUNTU.md`.
- Added `claude-code` settings in common.

## [0.1.0] - 2026-01-23

### Added

- Added MacOS.sketchybar.

### Removed

- Removed MacOS.Karabiner.
- Removed MacOS.Aerospace.
- Removed Ubuntu things.

## [0.1.0] - 2026-01-27

### Changed

- Updated Sketchybar style (reduce size, align center bottom).
- Updated `macos/MACOS.md`.

## [0.1.0] - 2026-02-21

### Added

- Added iTerm2 config.
- Added Raycast.

## [0.1.0] - 2026-04-19

### Added

- Added `~/.local/bin` to `PATH`.
- Added Makefile alias.
- Added Claude & Claude Code config.

### Changed

- Set git default branch to `master`.

### Fixed

- Fixed Node.js version sourcing.
- Fixed MCP config and Cursor MCP JSON check.

## [0.1.0] - 2026-06-29

### Added

- Added OpenCode and Antigravity CLI.
- Added Python & Node auto-scripting.
- Added Lumin work scripts.

### Changed

- Restructured whole repo; refactored SSH config.
- Pointed GNU make to Homebrew `gnubin`.

### Removed

- Archived Arch and WezTerm configs.

### Fixed

- Fixed SSH.

## [0.1.0] - 2026-07-15

### Added

- Added MCPs: Atlassian, Langfuse (Lumin + avivsinai), Google (personal GCP service account).
- Added NVIDIA API key.

### Changed

- Updated work packages and MCPs.

### Fixed

- Fixed `batcat`.

## [0.1.0] - 2026-09-13

### Added

- Added encrypted Redis and ClickHouse (develop & staging) credentials.

### Changed

- Disabled unused MCPs.
- Updated Claude settings and `.env`.

### Fixed

- Replaced inert `Write()` deny rules with `Edit()` in Claude settings.

## [0.1.0] - 2026-10-14

### Changed

- Rewrote `README.md` to be short and consistent.

## [0.1.0] - 2026-10-22

### Added

- Added `DEPRECATED.md` to list tools no longer in use.

### Changed

- Updated `README.md` to list only tools in use on macOS.

### Removed

- Removed Arch Linux, unused CLI tools, dev stack, AI tools, MCPs, desktop apps, and 9Router from `README.md` (moved to `DEPRECATED.md`).

## [0.1.0] - 2026-12-11

### Added

- Added `.pre-commit-config.yaml` with `shfmt`, `markdownlint-cli2`, and `detect-secrets` hooks.
- Added `.markdownlint-cli2.yaml` (line length, front-matter title, inline HTML, and table alignment rules off).
- Added `DEPRECATED-TOOLBOX.md` (renamed from `AI-TOOLBOX.md`) to list tools no longer in use.

### Changed

- Updated `common/agents/rules/repository.md`: Lumin work repos now live in the `lumin-repositories` skill of the `lumin` plugin.
- Updated `README.md`: font usage notes and the Lumin `mise` / `dvc` line.
- Ran `markdownlint-cli2 --fix` over tracked Markdown (blank lines around headings and lists, bare URLs).

### Removed

- Removed the `stylua` hook (its path `common/nvim/lua/` no longer exists).
- Removed the `lumin-ai-*` skills from `common/agents/skills/`.

## [0.1.0] - 2026-12-11 (curl, wget)

### Changed

- Moved `common/curl` and `common/wget` to `archive/common/`. `curl` and `wget` now use their defaults (no `~/.curlrc` or `~/.wgetrc`).
- Removed the `curl` and `wget` entries from `config/paths.json`.
- Upgraded `curl` (8.23.0) and `wget` (1.25.0_2) with brew.

## [0.1.0] - 2026-12-11 (cleanup)

### Changed

- Reformatted tracked `.json` and `.json.tpl` files to 4-space indentation (content unchanged, comments in editor settings kept).
- Moved `common/tmux` and `common/codex-9router` to `archive/common/`.
- Removed the `tmux` / `tmuxinator` / `ubuntu` oh-my-zsh plugins, the tmux autostart block, the `tns` alias, and the `codex-9r` / `claude-9r` functions from `common/zsh`.
- Removed the `tmux` and `codex-9router` entries from `config/paths.json`.
- Simplified `common/zsh` with no behavior change (verified by diffing aliases, functions, env, PATH, key bindings, and options before and after): removed dead `zstyle` lines, unused helper variables, and the shadowed `dc='docker compose'` alias; merged the `.zshrc` source blocks into a loop; shortened `.zshenv`, `targz`, and `size`; replaced four `brew --prefix` calls in `dev.sh` with one `PATH` line.
- Deprecated `bq` (moved to `DEPRECATED-TOOLBOX.md`); simplified the `README.md` Work (Lumin) line to a plain tool list (`mise`, `dvc`).
- Updated `README.md` (removed tmux and JetBrains Mono, added Delta) and `DEPRECATED-TOOLBOX.md` (added tmux, JetBrains Mono, Proxyman, Steam, BlueStacks).

### Removed

- Uninstalled `tmux`, Steam (app and data), BlueStacks, the JetBrains Mono NL font, and `specify-cli` from the machine.
- Uninstalled `mitmproxy`, `fastfetch`, `lazygit`, `lazydocker`, `rclone`, `yazi`, `espeak-ng`, and `harbor` from the machine.
- Archived the `rclone` config to `archive/common/rclone/` with credentials redacted, and deleted `~/.config/rclone`.
- Moved `common/yazi` to `archive/common/yazi`; removed the `yazi` entry from `config/paths.json`, and the `yz`, `lzd`, `lzg` shell helpers from `common/zsh/.zshalias`.
- Updated `README.md` to match installed tools: removed `fastfetch`, `yazi`, `lazygit`, `lazydocker`, `rclone`, `ruff`, `sqlfmt`; added `gh`, `bun`, `mongosh`, `actionlint`, and the database apps. Moved the removed tools to `DEPRECATED-TOOLBOX.md`.

## [0.1.0] - 2026-12-11 (opencode)

### Changed

- `common/opencode/opencode.json`: default model `opencode/glm-5.3` (was `opencode/minimax-m3`); replaced the deprecated `autoupdate` with `update: "notify"`; added `skills` (`~/.agents/skills`) and `timezone` (`Asia/Ho_Chi_Minh`, ignored by opencode v2.4.6).
- `common/opencode/opencode.json`: set `share: "disabled"` so sessions cannot be shared by public link.

## [0.1.0] - 2026-12-11 (zsh)

### Changed

- Restructured `common/zsh`: `.zshrc` and `.zshenv` stay in home; modules moved to `.config/zsh/` (`path.zsh`, `tools.zsh`, `aliases.zsh`, `functions.zsh`, `work.zsh`), replacing `.zshalias` and `.scripts/{os,dev,work}.sh`.
- `help` now lists aliases and functions from `~/.config/zsh/*.zsh`.

### Removed

- Linux (Ubuntu, Arch) and Coursier, Cargo, Neovim, Antigravity PATH branches; `pkg_clean`; the `codex` wrapper (same as the default `CODEX_HOME`).
- Unused aliases and functions (0 uses in shell history since 2026-06-26): `nv`, `t1`-`t5`, `gfind`, `targz`, `bcat`, `rzsh`, `ezsh`, `cdx`, `dt`, `cpyv`, `apyv`, `dpyv`, `dkc-stop`, `dkc-rm`, `dkv-prune`, `k`, `kc`, `kind`, `mkb`.
- `gs` and `gst` (duplicates of the Oh My Zsh git plugin: use `gss` for `git status -s` and `gsta` for `git stash`; `gst` is now the plugin's `git status`).
- `atg` (`antigravity` is not on `PATH`), `dl`, and `dc`.
- Oh My Zsh plugins `sublime`, `vscode`, `extract`, `zsh-interactive-cd` (unused or overridden), and the second `fzf --zsh` init.

## [0.1.0] - 2026-12-11 (qn-agentkit)

### Removed

- Moved shared agent instructions, rules and own skills (`common/agents/`) to the separate `qn-agentkit` repo; removed them here with the `agents` entry in `config/paths.json` and the `link-agents` Make target.

### Changed

- `README.md` Claude Harness section points to `qn-agentkit`; `scripts/agents/*.sh` installers now run standalone.
- `dotfiles-audit` skill: agent instructions and skills are audited against `qn-agentkit`.

## [0.1.0] - 2026-12-11 (audit fixes)

### Changed

- Switched agents to `qn-agentkit`: removed the old `~/.agents`, harness and rule links that pointed to this repo, then ran its `make install`. Removed `scripts/agents.sh`.
- `common/git/.gitconfig.tpl`: `credential.helper` is now `osxkeychain` (was `store`, plain text).
- `common/codex/config.toml`: removed the `computer-use` and `node_repl` MCP servers (their `Codex.app` is gone); uninstalled the stale `codex-app` cask.
- `common/opencode/opencode.json`: removed `instructions` (qn-agentkit links `~/.config/opencode/AGENTS.md`).
- `.pre-commit-config.yaml`: detect-secrets skips `archive/common/nvim/lazy-lock.json`; allow-list markers on the dsh `apiKeyEnv` lines and the archived `frt.sh` placeholder.
- `config/paths.json`: removed the empty `arch` section.

### Removed

- `icu4c@78` (deprecated, unused), stale gogcli credential backup and OAuth state files, Cursor `settings.json.*.bak`, broken `~/.claude/settings.json.bak`, `~/.codex/rules/dotfiles.rules` and `~/.codex-9router`.

## [0.1.0] - 2026-12-11 (last30days)

### Removed

- `last30days` secret profile and its comment block from `keys/profiles.conf`; the `with-secrets.sh` example now uses the `dsh` profile. The keys themselves stay in `keys/.env.encrypted`.

## [0.1.0] - 2026-12-11 (make agents)

### Added

- `make agents` (also run by `make install`): runs `make install` in `qn-agentkit` (path `AGENTKIT`, default `~/qn/personal/qn-agentkit`), then every `scripts/agents/*.sh` installer. Pass `ARGS=--dry-run` to preview.

## [0.1.0] - 2026-12-11 (qn-dotfiles-audit)

### Changed

- Moved the `dotfiles-audit` project skill to `qn-agentkit` as `qn-dotfiles-audit` (available to every agent, from any folder); its ledger moved to `~/.artifacts/skills/qn-dotfiles-audit/`.

## [0.1.0] - 2026-12-13 (opencode)

### Changed

- `common/opencode/opencode.json`: default model `ollama-cloud/glm-5.4` (was `opencode/glm-5.3`); it uses the `ollama-cloud` auth from `common/opencode-auth/auth.json.tpl`.

## [0.1.0] - 2026-12-18 (claude deny rules)

### Changed

- `common/claude/settings.json`: deny `Read(//**/.env)`, `Read(//**/.env.keys)` and `Read(//**/.env.local)` anywhere on disk; `Read(./.env*)` covers only the current project.

## [0.1.0] - 2026-12-27 (mise)

### Changed

- `mise` installs the dotfiles in place of GNU Stow. `mise.toml`, `mise.keys.toml` and `mise.personal.toml` replace `config/paths.json`, `apps/` and the `stow.sh`, `state.sh`, `clean.sh` and `utils.sh` scripts.
- `make install` takes `PROFILE=work` or `PROFILE=personal` on the first run and saves it. `make status` lists the files that differ.
- Every app has its base config here. The private repo keeps only keys and the work additions.
- Claude Code, Codex, Cursor MCP, OpenCode auth and Claude Desktop configs are merged, so the keys that an app writes itself survive an install.

### Removed

- `~/.zsh_os`, `~/.zsh_os_version`, `~/.zsh_os_arch`, `~/.zsh_pc_type` and the `OS`, `OS_VERSION`, `OS_ARCH` and `PC_TYPE` variables.

## [0.1.0] - 2026-12-27 (simpler scripts)

### Changed

- `scripts/agents.sh` runs the installers in `scripts/agents/`, which share `common.sh`. A failed tool now makes `make agents` fail, and the other tools still run.
- `make encrypt` and `make decrypt` replace `keys/encrypt.sh` and `keys/decrypt.sh`. Only the owner can read `.env`.
- `keys/with-secrets.sh` and `keys/profiles.conf` moved to `scripts/with-secrets.sh` and `secret-profiles.conf`. The script stops when a key is missing. Before, the app started without it.

## [0.1.0] - 2026-12-27 (packages and Git identity)

### Added

- `Brewfile`: `make install` (or `make packages`) installs the Homebrew packages that are missing. `brew install` and `make status` name the packages that are not in it.
- Repos in `~/qn/personal` use the personal Git identity on every machine.
- `make keyboard` sets the Modifier Keys of the external keyboard.

### Changed

- `fzf` skips the files that Git ignores.

## [0.1.0] - 2027-01-02 (opencode)

### Added

- `common/opencode/cli.json`: the TUI choices. It turns off the built-in footers and Sidebar panels. `mise.toml` links it.
- `common/opencode/themes/opencode.json`: a custom color theme. `mise.toml` links it.
- `common/opencode/plugins/quocnguyen-ui/tui.tsx`: a custom TUI plugin that shows the token usage and the cost of the model. `mise.toml` links the folder.

### Changed

- `common/opencode/plugins/quocnguyen-ui/tui.tsx`: the Skills section of the Sidebar lists all skills (was the first 15). It no longer shows `+N more: Alt+S`, and the `Alt+S` command "Browse all skills" is removed.
- `common/opencode/themes/opencode.json`: the background is transparent, so OpenCode shows the terminal background. The dark panels share one gray, the toast messages use a lighter one, and the muted text, borders, headings and diff colors are stronger, to stay readable on it.
- `common/opencode/plugins/quocnguyen-ui/tui.tsx`: the working row above the input box is removed. During work, a spinner replaces the `✦` icon of the status line, and the time and the speed show after the cost, with `esc interrupt` on the right. The other parts keep their position.
- `common/opencode/plugins/quocnguyen-ui/tui.tsx`: the chat fills the whole terminal. The plugin removes the margin that OpenCode sets around it.
- `common/opencode/cli.json`: the Sidebar is closed by default. `Ctrl+S`, `Ctrl+X B` or a click on `ctrl+s sidebar` in the status line opens and closes it. OpenCode saves the last state in `~/.config/opencode/cli.json` and replaces the file, so `mise.toml` now copies it (was a link).
- `common/opencode/cli.json`: a mouse selection no longer copies. `Cmd+C` (added by the plugin `quocnguyen-ui`) or `Ctrl+C` copies the selected text.

## [0.1.0] - 2027-01-02 (dsh)

### Added

- `make dsh-pull`: copies the DSH choices into the repo: `cordis.patch.yml` and `package.json` of each profile in `~/.dsh/profiles/`, and `settings.json` and `model.json` in `~/.dsh-tui/`. DSH rewrites these files through a rename, which breaks a link, so `mise.toml` no longer links `~/.dsh`.
- `common/dsh-tui/`: the TUI settings (`settings.json`, `model.json`) and the theme `qn-theme` (`theme.json`, `themes/qn-theme.json`). `mise.toml` links the two theme paths.
- `common/dsh/profiles/dsh-tui/cordis.patch.yml`: the model `kimi-k3.2-flash` (Kimi K3.2 Flash) on `ollama-cloud`, now the default model (was `glm-5.4`). The provider also gets a `retryPolicy`: 5 retries on an empty response, a rate limit, a server error, a timeout, a transport error or a closed stream.

## [0.1.0] - 2027-01-02 (stablebar)

### Fixed

- `macos/stablebar/bin/yabai`: the Spaces on StableBar no longer show tooltips as windows. The `yabai` wrapper drops the windows with the role `AXHelpTag`, and its list of ignored windows is the array `ignored_windows`. To ignore one more window type, add a line in the form `"<yabai field> <value>"`.

### Changed

- The profile files in `~/.dsh/profiles/` are plain copies on this Mac. They were links to this repo.

## [0.1.0] - 2027-01-02 (yabai)

### Added

- `macos/yabai/float-popups.sh`: the small windows of the apps in `popup_apps` (Google Chrome) float. A window floats when its width is below 800 or its height is below 600, so the Google sign-in window keeps its size. `yabai-setup.sh` starts the script on each `window_created` event. To add an app, add its name to `popup_apps`.

### Changed

- `macos/yabai/yabai-setup.sh`: `Terminal` and `Spotify` are in `UNMANAGED_APPS`. yabai does not tile their windows, so the windows keep their size.

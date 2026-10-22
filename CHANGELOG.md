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

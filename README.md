# quocnguyen's dotfiles

My dotfiles for macOS, managed with [mise](https://mise.jdx.dev/dotfiles.html).

> I used to be a Linux user, but after using a Mac for a month, I'm addicted to it, and yeah, I archived all the things related to Linux and completely moved to Mac, but I'm still in love with Linux, and you can check my old setup in the [archive](archive/).

## Overview

- Window manager: [yabai](https://github.com/asmvik/yabai), with [skhd](https://github.com/asmvik/skhd) for hotkeys.
- Menu bar, launcher and clipboard history: [StableBar](https://github.com/stablebox/StableBar).
- Fonts: [FiraCode Nerd Font](https://www.nerdfonts.com/) and [SF Symbols](https://developer.apple.com/sf-symbols/).
- Shell: [Zsh](https://www.zsh.org/) with [Oh My Zsh](https://ohmyz.sh/), [zsh-autosuggestions](https://github.com/zsh-users/zsh-autosuggestions) and [zsh-syntax-highlighting](https://github.com/zsh-users/zsh-syntax-highlighting).
- Editors: [Cursor](https://cursor.com/), [Antigravity](https://antigravity.google/), [Delta](https://delta.dev/), [Sublime Text](https://www.sublimetext.com/) and [Zed](https://zed.dev/).
- Coding agents: [Claude Code](https://claude.com/product/claude-code), [Codex](https://github.com/openai/codex), [OpenCode](https://opencode.ai/), [DeepSeek Harness](https://github.com/deepseek-ai/deepseek-harness), [Antigravity CLI](https://antigravity.google/product/antigravity-cli) and [Grok Bot](https://x.ai/bot).
- Other agents: [Hermes Agent](https://github.com/NousResearch/hermes-agent), and [Orca](https://orca.dev/) to run many agents at once.
- Secrets: [dotenvx](https://dotenvx.com/).
- Apps: Chrome, Safari, Notion, Spotify, Apple Passwords and Cloudflare WARP.

Tools that I no longer use are in [DEPRECATED-TOOLBOX.md](DEPRECATED-TOOLBOX.md). macOS settings and shortcuts are in [macos/MACOS.md](macos/MACOS.md).

## Command Line Tools

- Search: [`fzf`](https://github.com/junegunn/fzf), [`fd`](https://github.com/sharkdp/fd) and [`ripgrep`](https://github.com/BurntSushi/ripgrep).
- Files: [`eza`](https://github.com/eza-community/eza), [`bat`](https://github.com/sharkdp/bat), [`zoxide`](https://github.com/ajeetdsouza/zoxide) and [`7zip`](https://www.7-zip.org/).
- Data: [`jq`](https://github.com/jqlang/jq) and [`yq`](https://github.com/mikefarah/yq).
- Media: [`ffmpeg`](https://ffmpeg.org/), [`imagemagick`](https://imagemagick.org/), [`poppler`](https://poppler.freedesktop.org/) and [`yt-dlp`](https://github.com/yt-dlp/yt-dlp).
- System: [`htop`](https://htop.dev/), [`curl`](https://curl.se/), [`wget`](https://www.gnu.org/software/wget/) and [`openssh`](https://www.openssh.com/).
- Git: [`git`](https://git-scm.com/), [`gh`](https://github.com/cli/cli), [`delta`](https://github.com/dandavison/delta), [`pre-commit`](https://github.com/pre-commit/pre-commit) and [`actionlint`](https://github.com/rhysd/actionlint).
- Languages: [`uv`](https://github.com/astral-sh/uv) for Python, and [`fnm`](https://github.com/Schniz/fnm) and [`bun`](https://github.com/oven-sh/bun) for JavaScript.
- Containers and cloud: [Docker Desktop](https://www.docker.com/products/docker-desktop/), [`kubectl`](https://kubernetes.io/docs/reference/kubectl/), [`gcloud`](https://cloud.google.com/sdk/gcloud) and [`aws`](https://aws.amazon.com/cli/).
- Databases: [`mongosh`](https://www.mongodb.com/docs/mongodb-shell/), [MongoDB Compass](https://www.mongodb.com/products/tools/compass), [Redis Insight](https://redis.io/insight/) and [`dvc`](https://github.com/treeverse/dvc).

## AI Setup

Claude Code plugins, from `common/claude/settings.json`:

- [mattpocock-skills](https://github.com/mattpocock/skills): specs, TDD and code review.
- [claude-mem](https://github.com/thedotmack/claude-mem): memory across sessions.
- [antislop](https://github.com/miqdadbadjuber/anti-slop) and [humanizer](https://github.com/blader/humanizer): less generic AI writing, code and UI.
- [i-have-adhd](https://github.com/ayghri/i-have-adhd): short replies, answer first.
- [security-guidance](https://claude.com/marketplace/plugins/security-guidance): warnings about insecure code.

Agent tools, from `scripts/agents/`. Their skills are off by default and turned on per project:

- [agent-reach](https://github.com/Panniantong/agent-reach): read and search social media, YouTube and GitHub.
- [gogcli](https://github.com/openclaw/gogcli): Gmail, Calendar, Drive, Docs and Sheets.
- [rea](https://github.com/morluto/rea): reverse engineer apps, binaries and websites.

MCP servers: GitHub, Context7, Notion, Gemini Notebook, Playwright, Chrome DevTools, Filesystem and Brave Search.

My own instructions and skills live in `qn-agentkit` (TBA).

## Installation

You need [Homebrew](https://brew.sh/). `make install` adds every package in the [Brewfile](Brewfile), so remove the ones you do not want first:

```sh
git clone https://github.com/quocnguyenx43/dotfiles.git
cd dotfiles
make install PROFILE=personal
```

The profile is `personal` or `work`. It is saved, so later changes need only:

```sh
make install
```

Use `make status` to list the files that differ from the repo and the packages that are not in the Brewfile.

[DeepSeek Harness](https://github.com/deepseek-ai/deepseek-harness) (DSH) and its TUI rewrite their files through a rename, which breaks a link, so `mise` does not link them. After you change a DSH model or a TUI setting, run `make dsh-pull` to copy the DSH choices into `common/`: the `cordis.patch.yml` and `package.json` of each profile in `~/.dsh/profiles/`, and `settings.json` and `model.json` in `~/.dsh-tui/`.

Keys and work configs come from a private repo next to this one, `../dotfiles-private`. Without it, the install skips the files that need a key.

## Repository Layout

```text
mise.toml               # Which file goes where in $HOME
mise.keys.toml          # The same, for files that need a key
mise.personal.toml      # Profile of a personal Mac
Brewfile                # Homebrew packages
secret-profiles.conf    # Which app gets which key (names only)
Makefile                # install, status, packages, agents, stablebar, encrypt, decrypt, dsh-pull, uninstall
common/                 # Configs for any OS
macos/                  # Configs and notes for macOS
scripts/                # Agent tool installers, StableBar setup and the key injector
archive/                # Configs that I no longer use
```

To add a config, put the file in `common/` or `macos/` and add a line to `mise.toml`. If it needs a key, write `{{ get_env(name="KEY_NAME") }}` in its place, end the file name with `.tera`, and add the line to `mise.keys.toml` instead.

## Moving to a New Mac

`make install` does not cover these:

- Keys: copy `.env.keys` to `dotfiles-private/keys/`.
- DSH choices: run `make dsh-pull` on the old Mac first. Then copy `common/dsh/profiles/<profile>/` into `~/.dsh/profiles/<profile>/` and the files in `common/dsh-tui/` into `~/.dsh-tui/`.
- External keyboard: run `make keyboard`, see [macos/keyboard/README.md](macos/keyboard/README.md).
- Skill results: copy `~/qn/agent-artifacts/`.
- Hermes Agent: move it with its own backup.

```sh
hermes backup -o ~/hermes.zip    # Old Mac
hermes import ~/hermes.zip       # New Mac
hermes doctor                    # Check for broken paths
```

`.env.keys` and `hermes.zip` hold real keys. Send them by AirDrop or USB, never commit them, and delete the zip after the import.

## Author

Quoc Nguyen: [GitHub](https://github.com/quocnguyenx43/), [LinkedIn](https://www.linkedin.com/in/quocnguyenx43/) and [email](mailto:quocnguyenx43@gmail.com).

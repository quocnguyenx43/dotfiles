## macOS

### Basics

- **Package manager**: `brew`
- **Default shell**: `zsh`
- **Settings**:
  - Auto hide Dock

### Tools & Apps

- brew `coreutils` (GNU File, Shell, and Text utilities)
- brew `moreutils` (Collection of tools that nobody wrote when UNIX was young)
- brew `findutils` (Collection of GNU find, xargs, and locate)
- brew `gnu-sed` (GNU implementation of the famous stream editor)
- Workspaces:
  - brew `yabai`
  - brew `skhd`
  - cask `stablebar`
  - brew `terminal-notifier` (for yabai to create notifications)
- Ice (Menu bar)
- [mole](https://github.com/mole-app/mole) (The best MacOS cleaner)

### Pending

- BoringNotch (Dyanmic Island App)
- Alcove (Dyanmic Island App)

### No longer use

- Alfred (Better Spotlight)
- PasteNow
- Raycast
- SketchyBar
- Karabiner
- QSpace
- DropZone 4
- SetApp
  - CleanShotX (Screen shot and OCR)

### Shortcuts & Hotkeys

- **System settings**
  - Disable Caps Lock action.
  - Control → Command.
  - Command → Control.
- **Desktop & navigation**
  - Disable all.
  - Mission Control: Command-Up
  - Change Input Source: Control-Space

### Karabiner

- Disable quit app: Command-Q
- Hyper key: Control-Shift-Command-Option.

### Clipboard

- **StableBar**: Command-Shift-V

### StableBar

- `macos/stablebar/config.json`: the bar, the command palette and the clipboard history. Settings in the app writes to the same file.
- `make stablebar`: the Store packages, the hooks of Claude Code, Codex and Antigravity CLI, the login item, and the hidden menu bar icon. Right-click the bar for its menu.
- **Command palette**: Option-Space

### Workspaces (yabai & skhd)

**Modifier Key**: `Alt` (Option)

| Action | Shortcut |
| :--- | :--- |
| **Focus Window** | `Alt` + `a` (Left), `d` (Right), `w` (Up), `s` (Down) |
| **Move Window** | `Shift` + `Alt` + `a` / `d` / `w` / `s` |
| **Switch Space** | `Alt` + `0`-`9` |
| **Move to Space** | `Shift` + `Alt` + `0`-`9` |
| **Layouts** | `Alt` + `/` (BSP), `,` (Stack), `.` (Float) |
| **Float/Stack** | `Shift` + `Alt` + `Space` (Toggle Float) |
| **Restart Services**| `Cmd` + `Alt` + `r` (skhd), `y` (yabai), `u` (StableBar) |

### Custom Notifications

- **terminal-notifier**: Turn on Notification for terminal-notifier in Settings -> Notifications -> terminal-notifier -> Allow Notifications

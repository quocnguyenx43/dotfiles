# Keyboard: Weikav Record Alice V2

macOS sees this keyboard as two devices, each with its own Modifier Keys settings: the USB cable is **Spring** (`13979-81`), and the 2.4G dongle is **Wireless KB Dongle** (`13979-228`).

## Setup (USB cable)

1. Run the command for the mode of the keyboard (`Fn+PgUp` switches it):

   ```sh
   make keyboard              # Mac mode
   make keyboard MODE=win     # Win mode
   make keyboard MODE=status  # Show which one is saved
   ```

2. Unplug the cable and plug it in again. If nothing changes, log out and log in.

The [script](keyboard.sh) writes the values below. To set them by hand, open System Settings > Keyboard > Keyboard Shortcuts > Modifier Keys > **Spring**:

| Row in Settings | Mac mode | Win mode |
| --- | --- | --- |
| Command | Option | Control |
| Option | Control | Option |
| Control | Command | Command |
| Caps Lock | No Action | No Action |

The result is the same in both modes: `Alt` = Option, `Win` = Control, `Ctrl` = Command.

Do not use "Restore Defaults" for Spring: `Alt` becomes Command, and the `alt` shortcuts in [skhdrc](../skhd/skhdrc) stop working.

## Function Keys

| Keys | Action |
| --- | --- |
| `Fn+Tab` | Switch the number row between `1`-`0` and `F1`-`F12` |
| `Fn+PgUp` | Switch between Win and Mac mode. Each mode needs its own Modifier Keys |
| `Fn+PgDn` | Switch between 2.4G and Bluetooth |
| Hold `Fn+Esc` for 3-5 seconds | Reset. This can erase custom keys |

Source: [The Babu Store](https://thebabustore.vn/blog/huong-dan-su-dung-alice-record-v2) (Vietnamese). Only `Fn+Tab` is tested on this machine.

## Troubleshooting

| Symptom | Cause | Fix |
| --- | --- | --- |
| `1` does not type a number, or types `P` in a terminal | The number row sends `F1`-`F12` (`F1` sends `ESC O P`) | `Fn+Tab` |
| `1` types, but `Alt+1` does not change the Space | Wrong Modifier Keys, or wrong Win/Mac mode | `make keyboard` with the correct `MODE` |
| The cable works but the dongle does not, or the reverse | Each device has its own settings | Select the correct device in Modifier Keys |
| Modifier Keys are correct, but `Alt+1` does not work | skhd or yabai | `skhd --restart-service; yabai --restart-service` |

To see what a key sends, run `cat -v` in a terminal and press `1`. `1` is correct; `^[OP` is `F1`. Press Control+C to exit.

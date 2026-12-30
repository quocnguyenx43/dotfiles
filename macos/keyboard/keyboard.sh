#!/usr/bin/env bash
# Set the Modifier Keys of the Weikav Record Alice V2 on its USB cable. See macos/keyboard/README.md.
# Usage: keyboard.sh mac|win|status (mac and win are the modes of the keyboard, Fn+PgUp)
set -euo pipefail

key="com.apple.keyboard.modifiermapping.13979-81-0"

# HID usage codes, as from:to. Left key, then right key.
base=$((0x700000000))
caps="39:00"
mac="$caps e3:e2 e7:e6 e2:e0 e6:e4 e0:e3 e4:e7" # Command > Option, Option > Control, Control > Command
win="$caps e3:e0 e7:e4 e2:e2 e6:e6 e0:e3 e4:e7" # Command > Control, Option > Option, Control > Command

# One "from:to" per line, in decimal and sorted, the same shape as saved().
wanted() {
    local pair
    for pair in $1; do
        echo "$((base + 0x${pair%:*})):$((base + 0x${pair#*:}))"
    done | sort
}

saved() {
    { defaults -currentHost read -g "$key" 2>/dev/null || true; } | tr -d ' ;' |
        awk -F= '/Dst=/ { to = $2 } /Src=/ { print $2 ":" to }' | sort
}

current() {
    case "$(saved)" in
    "$(wanted "$mac")") echo mac ;;
    "$(wanted "$win")") echo win ;;
    "") echo "not set" ;;
    *) echo "other" ;;
    esac
}

mode="${1:-}"
case "$mode" in
status)
    echo "Saved Modifier Keys: $(current)"
    exit
    ;;
mac) pairs="$mac" ;;
win) pairs="$win" ;;
*)
    echo "Usage: $0 mac|win|status" >&2
    exit 1
    ;;
esac

before="$(current)"
if [[ "$before" == "$mode" ]]; then
    echo "Modifier Keys are already set for $mode mode"
    exit
fi

dicts=()
while IFS=: read -r from to; do
    dicts+=("<dict><key>HIDKeyboardModifierMappingSrc</key><integer>$from</integer><key>HIDKeyboardModifierMappingDst</key><integer>$to</integer></dict>")
done < <(wanted "$pairs")
defaults -currentHost write -g "$key" -array "${dicts[@]}"

[[ "$(current)" == "$mode" ]] || {
    echo "macOS did not save the Modifier Keys" >&2; exit 1
}
echo "Modifier Keys: $before -> $mode. Unplug the cable and plug it in again. If nothing changes, log out and log in."

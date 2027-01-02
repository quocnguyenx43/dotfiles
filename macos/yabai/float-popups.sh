#!/bin/bash
# yabai runs this on window_created (see yabai-setup.sh). The main window of these apps is tiled, but their
# small windows, such as the Google sign-in window of Chrome, keep their own size and float.
popup_apps=(
    "Google Chrome"
)
max_width=800
max_height=600

yabai=/opt/homebrew/bin/yabai
tries=10

# The window has no app name at the first events, so ask again until it has one.
for ((try = 0; try < tries; try++)); do
    info=$("$yabai" -m query --windows --window "$YABAI_WINDOW_ID" 2>/dev/null) || exit 0
    app=$(printf '%s' "$info" | /usr/bin/jq -r '.app // ""')
    [[ -n "$app" ]] && break
    sleep 0.1
done

for popup_app in "${popup_apps[@]}"; do
    if [[ "$app" == "$popup_app" ]]; then
        width=$(printf '%s' "$info" | /usr/bin/jq -r '.frame.w')
        height=$(printf '%s' "$info" | /usr/bin/jq -r '.frame.h')
        if (( ${width%.*} < max_width || ${height%.*} < max_height )); then
            "$yabai" -m window "$YABAI_WINDOW_ID" --toggle float 2>/dev/null
        fi
    fi
done

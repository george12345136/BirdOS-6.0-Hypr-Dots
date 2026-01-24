#!/bin/bash

WALLPAPER_DIR="/home/$USER/Pictures"
SWWW_TRANSITION_TYPE="wipe"
SWWW_TRANSITION_STEP="60"

mapfile -t WALLPAPERS < <(find "$WALLPAPER_DIR" -type f \( -iname "*.jpg" -o -iname "*.png" -o -iname "*.jpeg" -o -iname "*.gif" \))

ROFI_INPUT=""
for val in "${WALLPAPERS[@]}"; do
    ROFI_INPUT+="$(basename "$val")\0icon\x1f$val\n"
done


WALLPAPER_SELECTION=$(echo -en "$ROFI_INPUT" | rofi -dmenu -i -p "Select Wallpaper:" -show-icons -theme-str 'listview { columns: 3; lines: 3; } element { orientation: vertical; } element-icon { size: 100px; }')

if [ -n "$WALLPAPER_SELECTION" ]; then
    FULL_PATH=$(find "$WALLPAPER_DIR" -name "$WALLPAPER_SELECTION" | head -n 1)

    swww img "$FULL_PATH" \
        --transition-type "$SWWW_TRANSITION_TYPE" \
        --transition-step "$SWWW_TRANSITION_STEP"

    matugen image "$FULL_PATH"
    notify-send "The Wallpaper has changed"
    pkill -SIGUSR2 waybar
fi

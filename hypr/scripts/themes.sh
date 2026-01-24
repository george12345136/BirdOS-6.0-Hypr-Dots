 #!/bin/bash

WAYBAR_DIR="$HOME/.config/waybar"
HYPR_DIR="$HOME/.config/hypr"
ROFI_DIR="$HOME/.config/rofi"
KITTY_DIR="$HOME/.config/kitty"

flavors="mocha\nmacchiato\nfrappe\nlatte"
flavor=$(echo -e "$flavors" | rofi -dmenu -i -p "Flavor:" -theme-str 'window {width: 30%;} prompt {enabled: true;}')

if [ -z "$flavor" ]; then exit 0; fi

accents="blue\nrosewater\nflamingo\npink\nmauve\npeach\nyellow\ngreen\nteal\nsky\nsapphire\nlavender"
accent=$(echo -e "$accents" | rofi -dmenu -i -p "Accent Color:" -theme-str 'window {width: 30%;} prompt {enabled: true;}')

if [ -z "$accent" ]; then exit 0; fi

echo "@import  \"themes/$flavor.css\";" > "$WAYBAR_DIR/colors.css"
echo "@define-color primary @$accent;" >> "$WAYBAR_DIR/colors.css"

echo "@import \"$flavor.rasi\"" > "$ROFI_DIR/colors.rasi"
echo -e "* {\n    primary: @$accent;\n}" >> "$ROFI_DIR/colors.rasi"

echo "include $flavor.conf" > "$KITTY_DIR/colors.conf"

pkill -SIGUSR2 waybar

echo "source = $HYPR_DIR/themes/$flavor.conf" > "$HYPR_DIR/colors.conf"

hyprctl reload

killall swaync
swaync &

kill -USR1 $(pgrep -x kitty)

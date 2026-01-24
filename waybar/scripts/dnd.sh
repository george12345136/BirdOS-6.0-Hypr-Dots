#!/bin/bash

status=$(swaync-client -D)

if [ "$status" == "true" ]; then
    echo '{"text": "󰂛", "class": "dnd-on", "tooltip": "Do Not Disturb: ON"}'
else
    echo '{"text": "󰂚", "class": "dnd-off", "tooltip": "Do Not Disturb: OFF"}'
fi

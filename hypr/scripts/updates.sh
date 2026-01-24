#!/bin/bash

updates=$(checkupdates | wc -l)

if [ "$updates" -gt 0 ]; then
    notify-send -u normal -i "system-software-update" \
    "System Updates Available" \
    "There are <b>$updates</b> packages ready to upgrade.\nOpen your terminal and type sudo pacman -Syu." \
    -a "BirdOS System"
else
    echo "System up to date."
fi

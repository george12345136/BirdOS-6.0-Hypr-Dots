#!/bin/bash
while true; do
    COUNT=$(swaync-client -c)

    if [ "$COUNT" -gt 0 ]; then
        echo "{\"text\": \"󱅫 $COUNT\", \"class\": \"waiting\"}"
    else
        echo "{\"text\": \"\", \"class\": \"none\"}"
    fi

done

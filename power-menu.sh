#!/usr/bin/env bash

exec kitty \
    --class "waybar-power" \
    --title "Power" \
    fish -c '~/.config/waybar/scripts/power.sh'
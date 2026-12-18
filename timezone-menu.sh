#!/usr/bin/env bash

exec kitty \
    --class "waybar-timezone" \
    --title "Timezone" \
    fish -c '~/.config/waybar/scripts/timezone.sh'
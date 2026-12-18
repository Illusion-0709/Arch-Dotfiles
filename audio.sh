#!/usr/bin/env bash

set -euo pipefail

exec ~/.config/waybar/scripts/tui-launch.sh \
    "waybar-audio" \
    "Audio" \
    "pulsemixer"
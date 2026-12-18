#!/usr/bin/env bash

set -euo pipefail

rfkill unblock bluetooth

exec ~/.config/waybar/scripts/tui-launch.sh \
    "waybar-bluetooth" \
    "Bluetooth" \
    "bluetui"
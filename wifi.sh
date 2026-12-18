#!/usr/bin/env bash

set -euo pipefail

rfkill unblock wifi

exec ~/.config/waybar/scripts/tui-launch.sh \
    "waybar-wifi" \
    "Wi-Fi" \
    "impala"
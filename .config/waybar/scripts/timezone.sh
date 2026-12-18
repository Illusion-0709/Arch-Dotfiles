#!/usr/bin/env bash

set -euo pipefail

timezone="$(
    timedatectl list-timezones |
        gum filter \
            --height 20 \
            --header "Set timezone"
)" || exit 0

[[ -z "$timezone" ]] && exit 0

sudo timedatectl set-timezone "$timezone"

# Reload Waybar so the clock immediately reflects the new timezone.
killall -SIGUSR2 waybar 2>/dev/null || true
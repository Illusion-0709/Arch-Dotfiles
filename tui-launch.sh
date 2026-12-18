#!/usr/bin/env bash

set -euo pipefail

CLASS="$1"
TITLE="$2"
COMMAND="$3"

# Focus an existing instance if it exists.
if hyprctl clients -j | jq -e \
    --arg class "$CLASS" \
    '.[] | select(.class == $class)' >/dev/null; then
    hyprctl dispatch focuswindow "class:^${CLASS}$"
    exit 0
fi

# Launch a new TUI in Kitty using fish.
exec kitty \
    --class "$CLASS" \
    --title "$TITLE" \
    fish -lc "$COMMAND"
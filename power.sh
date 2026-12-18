#!/usr/bin/env bash

set -euo pipefail

choice="$(
    gum choose \
        "󰌾  Lock" \
        "󰒲  Suspend" \
        "󰤁  Hibernate" \
        "󰍃  Logout" \
        "󰜉  Restart" \
        "󰐥  Shutdown" \
        --header "Power"
)" || exit 0

case "$choice" in
    *Lock)
        hyprlock
        ;;

    *Suspend)
        systemctl suspend
        ;;

    *Hibernate)
        systemctl hibernate
        ;;

    *Logout)
        hyprctl dispatch exit
        ;;

    *Restart)
        systemctl reboot
        ;;

    *Shutdown)
        systemctl poweroff
        ;;
esac
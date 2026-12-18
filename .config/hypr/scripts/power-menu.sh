#!/usr/bin/env bash
set -Eeuo pipefail

CHOICE="$(
  printf '%s\n' "Lock" "Suspend" "Log out" "Restart" "Power off" \
    | fuzzel --dmenu --prompt="Power  " --lines=5
)" || exit 0

case "$CHOICE" in
  "Lock") hyprlock ;;
  "Suspend") loginctl lock-session || true; systemctl suspend ;;
  "Log out") hyprctl dispatch exit ;;
  "Restart") systemctl reboot ;;
  "Power off") systemctl poweroff ;;
  *) exit 0 ;;
esac

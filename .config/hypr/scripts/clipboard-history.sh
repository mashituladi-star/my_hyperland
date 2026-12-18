#!/usr/bin/env bash
set -Eeuo pipefail

if ! command -v cliphist >/dev/null 2>&1; then
  notify-send "Clipboard history" "cliphist is not installed." 2>/dev/null || true
  exit 1
fi

SELECTED="$(cliphist list | fuzzel --dmenu --prompt="Clipboard  " )" || exit 0
[[ -n "$SELECTED" ]] || exit 0
printf '%s\n' "$SELECTED" | cliphist decode | wl-copy

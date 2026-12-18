#!/usr/bin/env bash
set -euo pipefail
DEST="$HOME/.local/share/backgrounds/reaper-3840x2160.jpg"
URL="https://img2.akspic.ru/attachments/crops/7/8/9/9/7/179987/179987-cherep-krasnyj-smert-kosa-kosoj-3840x2160.jpg"
mkdir -p "$(dirname "$DEST")"
if [[ ! -s "$DEST" ]]; then
  echo "Downloading Reaper 4K wallpaper from Akspic..."
  if ! curl -fL --retry 3 --retry-delay 2 --connect-timeout 15 -A "Mozilla/5.0" -e "https://akspic.ru/" "$URL" -o "$DEST"; then
    rm -f "$DEST"
    notify-send "Reaper theme" "Wallpaper download failed. Check connection, then press Super+W to retry." || true
    swaybg -c "#100d10" &
    exit 1
  fi
fi
pkill -x swaybg 2>/dev/null || true
swaybg -i "$DEST" -m fill &

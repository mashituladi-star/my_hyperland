#!/usr/bin/env bash
set -Eeuo pipefail

BACKGROUND_DIR="$HOME/.local/share/backgrounds"
DEST="$BACKGROUND_DIR/reaper-3840x2160.jpg"
TEMP="$DEST.part"
URL="https://img2.akspic.ru/attachments/crops/7/8/9/9/7/179987/179987-cherep-krasnyj-smert-kosa-kosoj-3840x2160.jpg"
IMAGE=""

mkdir -p "$BACKGROUND_DIR"

# A manually downloaded copy can be used without any network request.
if [[ -n "${REAPER_WALLPAPER:-}" && -s "$REAPER_WALLPAPER" ]]; then
  IMAGE="$REAPER_WALLPAPER"
elif [[ -s "$DEST" ]]; then
  IMAGE="$DEST"
else
  echo "Fetching the original Reaper wallpaper (3840x2160) from Akspic..."
  if curl -fL --retry 2 --retry-delay 2 --connect-timeout 15 --max-time 120 \
      -A "Mozilla/5.0" -e "https://akspic.ru/" "$URL" -o "$TEMP" \
      && file -b "$TEMP" | grep -qi "JPEG image data"; then
    mv "$TEMP" "$DEST"
    IMAGE="$DEST"
  else
    rm -f "$TEMP"
    notify-send "Reaper wallpaper" \
      "Could not fetch the 4K file. Save it as ~/.local/share/backgrounds/reaper-3840x2160.jpg and press Super+W." \
      2>/dev/null || true
    echo "No 4K wallpaper found. Hyprland will keep the dark fallback background."
    exit 0
  fi
fi

pkill -x swaybg 2>/dev/null || true
swaybg -i "$IMAGE" -m fill >/dev/null 2>&1 &

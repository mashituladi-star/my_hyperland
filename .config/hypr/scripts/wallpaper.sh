#!/usr/bin/env bash
set -euo pipefail
DEST="$HOME/.local/share/backgrounds/reaper-3840x2160.jpg"
URL="https://img2.akspic.ru/attachments/crops/7/8/9/9/7/179987/179987-cherep-krasnyj-smert-kosa-kosoj-3840x2160.jpg"
mkdir -p "$(dirname "$DEST")"
if [[ ! -s "$DEST" ]]; then
  curl -fL --retry 3 --retry-delay 2 -A 'Mozilla/5.0' -e 'https://akspic.ru/' "$URL" -o "$DEST"
fi
exec swaybg -i "$DEST" -m fill

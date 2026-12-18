#!/usr/bin/env bash
set -Eeuo pipefail

MODE="${1:-selection}"
SCREENSHOT_DIR="$HOME/Pictures/Screenshots"
mkdir -p "$SCREENSHOT_DIR"
OUTPUT="$SCREENSHOT_DIR/$(date +%F_%H-%M-%S).png"

case "$MODE" in
  full)
    grim "$OUTPUT"
    ;;
  selection)
    if ! command -v slurp >/dev/null 2>&1; then
      notify-send "Screenshot" "Install slurp to capture a selected area." 2>/dev/null || true
      exit 1
    fi
    GEOMETRY="$(slurp)" || exit 0
    [[ -n "$GEOMETRY" ]] || exit 0
    grim -g "$GEOMETRY" "$OUTPUT"
    ;;
  *)
    echo "Usage: $0 [selection|full]" >&2
    exit 2
    ;;
esac

wl-copy --type image/png < "$OUTPUT" 2>/dev/null || true
notify-send "Screenshot saved" "$OUTPUT (copied to clipboard)" 2>/dev/null || true

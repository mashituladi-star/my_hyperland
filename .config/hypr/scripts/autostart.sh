#!/usr/bin/env bash
set -euo pipefail
mkdir -p "$HOME/.local/share/backgrounds" "$HOME/Pictures/Screenshots"
start_once() {
  local process="$1"; shift
  if ! pgrep -x "$process" >/dev/null 2>&1; then "$@" >/dev/null 2>&1 & fi
}
start_once waybar waybar
start_once mako mako
start_once hypridle hypridle
start_once nm-applet nm-applet --indicator
start_once polkit-gnome-authentication-agent-1 /usr/lib/polkit-gnome/polkit-gnome-authentication-agent-1
start_once nwg-dock-hyprland nwg-dock-hyprland -r -i 42 -p bottom -mb 12 -s "$HOME/.config/nwg-dock-hyprland/style.css" -c "fuzzel"
if ! pgrep -af "wl-paste.*cliphist store" >/dev/null 2>&1; then wl-paste --watch cliphist store >/dev/null 2>&1 & fi
bash "$HOME/.config/hypr/scripts/wallpaper.sh" >/tmp/reaper-wallpaper.log 2>&1 &

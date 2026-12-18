-- REAPER / CRIMSON MINIMAL — Hyprland 0.57+
-- Set cursor before the compositor initializes.
hl.env("XCURSOR_THEME", "Vimix-cursors")
hl.env("XCURSOR_SIZE", "24")

hl.config({
  general = { layout = "dwindle", gaps_in = 6, gaps_out = 12, border_size = 2,
    col = { active_border = 0xffc52b43, inactive_border = 0xff292126 },
    resize_on_border = true, extend_border_grab_area = 10 },
  decoration = { rounding = 12, rounding_power = 2, active_opacity = 0.97, inactive_opacity = 0.92,
    shadow = { enabled = true, range = 18, render_power = 3, color = 0xaa000000 },
    blur = { enabled = true, size = 5, passes = 2, new_optimizations = true } },
  input = { kb_layout = "us,ru", kb_options = "grp:alt_shift_toggle", follow_mouse = 1,
    touchpad = { natural_scroll = true, disable_while_typing = true } },
  animations = { enabled = true },
  misc = { disable_hyprland_logo = true, disable_splash_rendering = true, background_color = 0xff100d10, vrr = 0 },
  render = { vfr = true }
})
local terminal, launcher = "kitty", "fuzzel"

-- Windows 11-inspired shortcuts.
hl.bind("SUPER + RETURN", hl.dsp.exec_cmd(terminal), { description = "Terminal" })
hl.bind("SUPER + E", hl.dsp.exec_cmd("thunar"), { description = "File manager" })
hl.bind("SUPER + R", hl.dsp.exec_cmd(launcher), { description = "Run / Search" })
hl.bind("SUPER + S", hl.dsp.exec_cmd(launcher), { description = "Search" })
hl.bind("SUPER + I", hl.dsp.exec_cmd("nwg-look"), { description = "Appearance settings" })
hl.bind("SUPER + B", hl.dsp.exec_cmd("firefox"), { description = "Browser" })
hl.bind("SUPER + L", hl.dsp.exec_cmd("hyprlock"), { description = "Lock screen" })
hl.bind("SUPER + W", hl.dsp.exec_cmd("bash ~/.config/hypr/scripts/wallpaper.sh"), { description = "Apply wallpaper" })
hl.bind("SUPER + V", hl.dsp.exec_cmd("cliphist list | fuzzel --dmenu | cliphist decode | wl-copy"), { description = "Clipboard history" })
hl.bind("SUPER + SHIFT + S", hl.dsp.exec_cmd("mkdir -p ~/Pictures/Screenshots && grim -g \"$(slurp)\" ~/Pictures/Screenshots/$(date +%F_%H-%M-%S).png"), { description = "Snipping Tool" })
hl.bind("PRINT", hl.dsp.exec_cmd("mkdir -p ~/Pictures/Screenshots && grim ~/Pictures/Screenshots/$(date +%F_%H-%M-%S).png"), { description = "Screenshot" })
hl.bind("SUPER + SHIFT + ESC", hl.dsp.exec_cmd("kitty -e btop"), { description = "Task manager" })
hl.bind("SUPER + Q", hl.dsp.window.close(), { description = "Close window" })
hl.bind("ALT + TAB", hl.dsp.exec_cmd("hyprctl dispatch cyclenext"), { description = "Switch window" })
hl.bind("ALT + SHIFT + TAB", hl.dsp.exec_cmd("hyprctl dispatch cyclenext prev"), { description = "Switch window backwards" })

-- Focus and move windows in the direction of the arrow key.
hl.bind("SUPER + LEFT", hl.dsp.focus({ direction = "left" }), { description = "Focus left" })
hl.bind("SUPER + RIGHT", hl.dsp.focus({ direction = "right" }), { description = "Focus right" })
hl.bind("SUPER + UP", hl.dsp.focus({ direction = "up" }), { description = "Focus up" })
hl.bind("SUPER + DOWN", hl.dsp.focus({ direction = "down" }), { description = "Focus down" })
hl.bind("SUPER + SHIFT + LEFT", hl.dsp.window.move({ direction = "left" }), { description = "Move window left" })
hl.bind("SUPER + SHIFT + RIGHT", hl.dsp.window.move({ direction = "right" }), { description = "Move window right" })
hl.bind("SUPER + SHIFT + UP", hl.dsp.window.move({ direction = "up" }), { description = "Move window up" })
hl.bind("SUPER + SHIFT + DOWN", hl.dsp.window.move({ direction = "down" }), { description = "Move window down" })
hl.bind("SUPER + F", hl.dsp.exec_cmd("hyprctl dispatch fullscreen"), { description = "Fullscreen" })
hl.bind("SUPER + SPACE", hl.dsp.window.float({ action = "toggle" }), { description = "Toggle floating" })
hl.bind("SUPER + D", hl.dsp.exec_cmd("hyprctl dispatch togglespecialworkspace desktop"), { description = "Toggle special desktop workspace" })
hl.bind("SUPER + M", hl.dsp.exec_cmd("pkill -RTMIN+1 -x nwg-dock-hyprland"), { description = "Toggle dock" })

for i = 1, 9 do
  hl.bind("SUPER + " .. tostring(i), hl.dsp.focus({ workspace = tostring(i) }), { description = "Workspace " .. i })
  hl.bind("SUPER + SHIFT + " .. tostring(i), hl.dsp.window.move({ workspace = tostring(i) }), { description = "Move window to workspace " .. i })
end
hl.bind("SUPER + 0", hl.dsp.focus({ workspace = "10" }), { description = "Workspace 10" })
hl.bind("SUPER + SHIFT + 0", hl.dsp.window.move({ workspace = "10" }), { description = "Move window to workspace 10" })

hl.bind("XF86AudioMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"))
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1.0 @DEFAULT_AUDIO_SINK@ 5%+"))
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"))
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"))
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"))
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"))
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl set +5%"))
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl set 5%-"))

hl.on("hyprland.start", function()
  hl.exec_cmd("bash ~/.config/hypr/scripts/autostart.sh")
end)

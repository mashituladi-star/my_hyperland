-- Reaper / Crimson Minimal — Hyprland 0.57+
-- Keyboard-first workflow with familiar Windows 11 shortcuts.
local mod = "SUPER"
local terminal = "kitty"
local launcher = "fuzzel"

hl.config({
  general = {
    layout = "dwindle",
    gaps_in = 5,
    gaps_out = 10,
    border_size = 2,
    col = { active_border = 0xffc52b43, inactive_border = 0xff292126 }
  },
  decoration = {
    rounding = 12,
    active_opacity = 0.97,
    inactive_opacity = 0.90,
    shadow = { enabled = true, range = 18, render_power = 3, color = 0xaa000000 },
    blur = { enabled = true, size = 5, passes = 2 }
  },
  input = {
    kb_layout = "us,ru",
    kb_options = "grp:alt_shift_toggle",
    touchpad = { tap_to_click = true, natural_scroll = true, disable_while_typing = true }
  },
  misc = { disable_hyprland_logo = true, disable_splash_rendering = true, vfr = true }
})

-- Windows-like essentials
hl.bind(mod .. " + RETURN", hl.dsp.exec_cmd(terminal), { description = "Terminal" })
hl.bind(mod .. " + E", hl.dsp.exec_cmd("thunar"), { description = "File Explorer" })
hl.bind(mod .. " + R", hl.dsp.exec_cmd(launcher), { description = "Run / Search" })
hl.bind(mod .. " + D", hl.dsp.exec_cmd("hyprctl dispatch togglespecialworkspace desktop"), { description = "Show desktop workspace" })
hl.bind(mod .. " + L", hl.dsp.exec_cmd("hyprlock"), { description = "Lock screen" })
hl.bind(mod .. " + B", hl.dsp.exec_cmd("firefox"), { description = "Browser" })
hl.bind(mod .. " + W", hl.dsp.exec_cmd("bash ~/.config/hypr/scripts/wallpaper.sh"), { description = "Apply Reaper wallpaper" })
hl.bind(mod .. " + I", hl.dsp.exec_cmd("systemsettings"), { description = "Settings" })
hl.bind(mod .. " + Q", hl.dsp.window.close(), { description = "Close window" })
hl.bind("ALT + TAB", hl.dsp.exec_cmd("hyprctl dispatch cyclenext"), { description = "Switch window" })
hl.bind("ALT + SHIFT + TAB", hl.dsp.exec_cmd("hyprctl dispatch cyclenext prev"), { description = "Switch window backwards" })
hl.bind(mod .. " + SHIFT + S", hl.dsp.exec_cmd("mkdir -p ~/Pictures/Screenshots && grim -g \"$(slurp)\" ~/Pictures/Screenshots/$(date +%F_%H-%M-%S).png"), { description = "Snipping Tool" })
hl.bind(mod .. " + V", hl.dsp.exec_cmd("cliphist list | fuzzel --dmenu | cliphist decode | wl-copy"), { description = "Clipboard history" })
hl.bind("PRINT", hl.dsp.exec_cmd("mkdir -p ~/Pictures/Screenshots && grim ~/Pictures/Screenshots/$(date +%F_%H-%M-%S).png"), { description = "Screenshot" })

-- Snap windows with Super + arrows; Super + Shift + arrows moves them.
hl.bind(mod .. " + LEFT", hl.dsp.exec_cmd("hyprctl dispatch movefocus l"), { description = "Focus left" })
hl.bind(mod .. " + RIGHT", hl.dsp.exec_cmd("hyprctl dispatch movefocus r"), { description = "Focus right" })
hl.bind(mod .. " + UP", hl.dsp.exec_cmd("hyprctl dispatch movefocus u"), { description = "Focus up" })
hl.bind(mod .. " + DOWN", hl.dsp.exec_cmd("hyprctl dispatch movefocus d"), { description = "Focus down" })
hl.bind(mod .. " + SHIFT + LEFT", hl.dsp.exec_cmd("hyprctl dispatch movewindow l"), { description = "Move window left" })
hl.bind(mod .. " + SHIFT + RIGHT", hl.dsp.exec_cmd("hyprctl dispatch movewindow r"), { description = "Move window right" })
hl.bind(mod .. " + SHIFT + UP", hl.dsp.exec_cmd("hyprctl dispatch movewindow u"), { description = "Move window up" })
hl.bind(mod .. " + SHIFT + DOWN", hl.dsp.exec_cmd("hyprctl dispatch movewindow d"), { description = "Move window down" })
hl.bind(mod .. " + F", hl.dsp.exec_cmd("hyprctl dispatch fullscreen 1"), { description = "Toggle fullscreen" })
hl.bind(mod .. " + SPACE", hl.dsp.exec_cmd("hyprctl dispatch togglefloating"), { description = "Toggle floating" })

for i = 1, 9 do
  hl.bind(mod .. " + " .. tostring(i), hl.dsp.focus({ workspace = i }), { description = "Workspace " .. i })
  hl.bind(mod .. " + SHIFT + " .. tostring(i), hl.dsp.window.move({ workspace = i }), { description = "Move to workspace " .. i })
end
hl.bind(mod .. " + 0", hl.dsp.focus({ workspace = 10 }), { description = "Workspace 10" })
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"))
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1.0 @DEFAULT_AUDIO_SINK@ 5%+"))
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"))

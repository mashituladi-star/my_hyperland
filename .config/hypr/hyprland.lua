-- Blue Horizon — Lua configuration starter.
-- Verify API names against the installed Hyprland version before use.
local mod = "SUPER"
local terminal = "kitty"
local launcher = "fuzzel"
hl.config({
  general = { layout = "dwindle", gaps_in = 6, gaps_out = 12, border_size = 2,
    col = { active_border = 0xff4f8cff, inactive_border = 0xff24344f } },
  decoration = { rounding = 13, active_opacity = 0.97, inactive_opacity = 0.93,
    shadow = { enabled = true, range = 18, render_power = 3, color = 0x99000000 },
    blur = { enabled = true, size = 6, passes = 2 } },
  input = { kb_layout = "us,ru", kb_options = "grp:alt_shift_toggle",
    touchpad = { tap_to_click = true, natural_scroll = true, disable_while_typing = true } },
  misc = { disable_hyprland_logo = true, disable_splash_rendering = true, vfr = true }
})
hl.bind(mod .. " + RETURN", hl.dsp.exec_cmd(terminal), { description = "Terminal" })
hl.bind(mod .. " + D", hl.dsp.exec_cmd(launcher), { description = "Launcher" })
hl.bind(mod .. " + E", hl.dsp.exec_cmd("thunar"), { description = "File manager" })
hl.bind(mod .. " + B", hl.dsp.exec_cmd("firefox"), { description = "Browser" })
hl.bind(mod .. " + CTRL + L", hl.dsp.exec_cmd("hyprlock"), { description = "Lock" })
hl.bind(mod .. " + Q", hl.dsp.window.close(), { description = "Close window" })
for i = 1, 9 do
  hl.bind(mod .. " + " .. tostring(i), hl.dsp.focus({ workspace = i }), { description = "Workspace " .. i })
  hl.bind(mod .. " + SHIFT + " .. tostring(i), hl.dsp.window.move({ workspace = i }), { description = "Move to workspace " .. i })
end
hl.bind(mod .. " + 0", hl.dsp.focus({ workspace = 10 }), { description = "Workspace 10" })
hl.bind("PRINT", hl.dsp.exec_cmd("mkdir -p ~/Pictures/Screenshots && grim ~/Pictures/Screenshots/$(date +%F_%H-%M-%S).png"))
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"))
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1.0 @DEFAULT_AUDIO_SINK@ 5%+"))
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"))

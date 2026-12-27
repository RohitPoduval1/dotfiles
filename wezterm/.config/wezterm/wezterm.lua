local wezterm = require "wezterm"  --[[@as Wezterm]]
local config = wezterm.config_builder()


config.enable_tab_bar = false
config.font_size = 18
config.window_background_opacity = 0.7
config.window_decorations = "RESIZE"
config.color_scheme = "Oxocarbon Dark (Gogh)"

config.keys = {
  {
    key = 'Backspace',
    mods = 'CMD',
    action = wezterm.action.SendKey { key = 'u', mods = 'CTRL' },
  },
}


return config

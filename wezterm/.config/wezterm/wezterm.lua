local wezterm = require "wezterm"  --[[@as Wezterm]]
local config = wezterm.config_builder()


config.enable_tab_bar = false
config.font_size = 18
config.window_background_opacity = 0.7
config.window_decorations = "RESIZE"
config.color_scheme = "Oxocarbon Dark (Gogh)"

config.keys = {
  -- Command + Backspace: delete to beginning of line
  {
    key = 'Backspace',
    mods = 'CMD',
    action = wezterm.action.SendKey { key = 'u', mods = 'CTRL' },
  },
  -- Option + LeftArrow: move back one word (Meta/Alt + b)
  {
    key = 'LeftArrow',
    mods = 'OPT',
    action = wezterm.action.SendKey { key = 'b', mods = 'ALT' },
  },
  -- Option + RightArrow: move forward one word (Meta/Alt + f)
  {
    key = 'RightArrow',
    mods = 'OPT',
    action = wezterm.action.SendKey { key = 'f', mods = 'ALT' },
  },
  -- Option + Backspace: delete previous word (ESC + Backspace)
  {
    key = 'Backspace',
    mods = 'OPT',
    action = wezterm.action.SendString '\x1b\x7f',
  },
  -- Command + LeftArrow: jump to beginning of line (Ctrl + a)
  {
    key = 'LeftArrow',
    mods = 'CMD',
    action = wezterm.action.SendKey { key = 'a', mods = 'CTRL' },
  },
  -- Command + RightArrow: jump to end of line (Ctrl + e)
  {
    key = 'RightArrow',
    mods = 'CMD',
    action = wezterm.action.SendKey { key = 'e', mods = 'CTRL' },
  },
}


return config

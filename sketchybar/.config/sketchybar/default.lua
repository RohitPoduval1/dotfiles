local settings = require("settings")
local colors = require("colors")


sbar.default({
  updates = "when_shown",
  icon = {
    font = {
      family = settings.font,
      style = settings.style,
      size = 22.0
    },
    color = colors.white,
    padding_left = 12,
    padding_right = 10,
  },
  label = {
    font = {
      family = settings.font,
      style = settings.style,
      size = 18.0
    },
    color = colors.pure_white,
  },
  padding_right = 15
})

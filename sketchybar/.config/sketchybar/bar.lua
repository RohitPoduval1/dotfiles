local colors = require "colors"

sbar.bar({
  height = 40,
  color = colors.pure_black,
  shadow = true,
  sticky = true,
  padding_right = 10,
  padding_left = 10,
  blur_radius=20,
  topmost="window",
})

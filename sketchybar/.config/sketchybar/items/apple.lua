local colors = require "colors"
local settings = require "settings"

local config_dir = os.getenv("CONFIG_DIR")
    or (os.getenv("HOME") .. "/.config/sketchybar")
local apple_image = config_dir .. "/assets/apple-red-green.png"

local apple = sbar.add("item", "apple", {
    position = "left",
    width = "dynamic",
    padding_left = settings.edge_padding,
    icon = { drawing = false },
    label = { drawing = false },
    background = {
        drawing = true,
        color = 0x00000000,
        border_width = 0,
        image = {
            string = apple_image,
            scale = 0.32,
        },
    },
    click_script = "sketchybar --set $NAME popup.drawing=toggle",
    popup = {
        width = "dynamic",
        background = { color = colors.pure_black },
    },
})

local apple_prefs = sbar.add("item", {
    position = "popup." .. apple.name,
    icon = "􀺽",
    label = "Preferences",
})

apple_prefs:subscribe("mouse.clicked", function(_)
    -- Open
    sbar.exec("open -a 'System Preferences'")

    -- Hide popup
    apple:set({ popup = { drawing = false } } )
end)

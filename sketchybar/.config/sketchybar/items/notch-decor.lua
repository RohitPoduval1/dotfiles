local scale = 0.4
local gap = 1
local y_offset = 0

local function add_side(name, position, path, padding_left, padding_right)
    sbar.add("item", name, {
        position = position,
        width = "dynamic",
        padding_left = padding_left,
        padding_right = padding_right,
        icon = { drawing = false },
        label = { drawing = false },
        background = {
            drawing = true,
            color = 0x00000000,
            border_width = 0,
            image = {
                string = path,
                scale = scale,
                y_offset = y_offset,
            },
        },
    })
end

add_side("notch.horn.left", "q", "assets/peacock-fan-left.png", 0, gap)
add_side("notch.horn.right", "e", "assets/peacock-fan-right.png", gap, 0)

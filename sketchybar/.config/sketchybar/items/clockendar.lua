local settings = require "settings"


local clockendar = sbar.add("item", {
    position = "right",
    label = { padding_right = settings.edge_padding },
    update_freq = 15,
})

local function update()
    local datetime = os.date("%a %b %d  %I:%M %p")
    clockendar:set({ label = datetime })
end

clockendar:subscribe("routine", update)
clockendar:subscribe("forced", update)

local colors = require "colors"

local battery = sbar.add("item", "battery", {
    position = "right",
    update_freq = 120,
})

local battery_icons = {
    { min = 80, icon = "􀛨" },
    { min = 60, icon = "􀺸" },
    { min = 40, icon = "􀺶" },
    { min = 20, icon = "􀛩" },
    { min = 0,  icon = "􀛪" },
}

local charging_icon = "􀢋"

local pct_colors = {
    { min = 60, color = colors.green },
    { min = 30, color = colors.yellow },
    { min = 0,  color = colors.red },
}

local function get_color_for_pct(charge)
    for _, entry in ipairs(pct_colors) do
        if charge >= entry.min then
            return entry.color
        end
    end
    return colors.red
end

local function get_battery_icon(charge)
    for _, entry in ipairs(battery_icons) do
        if charge >= entry.min then
            return entry.icon
        end
    end
    return "!"
end

local function battery_update()
    sbar.exec("pmset -g batt", function(batt_info)
        local _, _, pct_str = batt_info:find("(%d+)%%")
        local battery_pct = tonumber(pct_str)
        local is_charging = batt_info:find("AC Power", 1, true) ~= nil

        -- Fallback values when parsing fails
        local icon = "!"
        local color = colors.red
        local battery_str = "--%"

        if battery_pct then
            icon = is_charging and charging_icon or get_battery_icon(battery_pct)
            color = is_charging and colors.green or get_color_for_pct(battery_pct)
            battery_str = string.format("%d%%", battery_pct)
        end

        battery:set({
            icon = { string = icon, color = color },
            label = { string = battery_str, color = color },
        })
    end)
end

battery:subscribe({ "routine", "power_source_change", "system_woke" }, battery_update)

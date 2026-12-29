local colors = require "colors"


local volume = sbar.add("item", "volume", {
    position = "right",
})

volume_icons = {
    { min = 67, icon = "􀊩" },
    { min = 34, icon = "􀊦" },
    { min = 1,  icon = "􀊤" },
    { min = 0,  icon = "􀊣" },
}


local function pick_by_threshold(value, fallback_icon, fallback_color)
    for _, entry in ipairs(volume_icons) do
        if value >= entry.min then
            return entry.icon or fallback_icon, entry.color or fallback_color
        end
    end
    return fallback_icon, fallback_color
end

local function apply_volume(vol)
    local pct = tonumber(vol)

    local icon = "􀊠"
    local label = "--%"

    if pct then
        pct = math.max(0, math.min(100, math.floor(pct)))
        icon = pick_by_threshold(pct, icon, nil)
        label = string.format("%d%%", pct)
    end

    volume:set({
        icon = { string = icon, color = colors.white },
        label = { string = label, color = colors.white },
    })
end

local function refresh_volume()
    sbar.exec("osascript -e 'output volume of (get volume settings)'", function(out)
        apply_volume(out)
    end)
end

volume:subscribe("volume_change", function(env)
    if env and env.INFO ~= nil then
        apply_volume(env.INFO)
    else
        refresh_volume()
    end
end)

refresh_volume()

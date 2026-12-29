local colors = require("colors")
local app_icons = require("app_icon_map")

local transparent = colors.bg2 & 0x00ffffff

-- workspace name -> item
local spaces = {}
local item_names = {}

local function add_space(name)
    local space = sbar.add("item", {
        position = "left",
        icon = {
            string = name,
            color = colors.white,
            highlight_color = colors.red,
            padding_left = 12,
            padding_right = 12,
        },
        label = {
            drawing = false,
            color = colors.white,
            font = {
                family = "sketchybar-app-font",
                style = "Regular",
                size = 18,
            },
            padding_right = 12,
        },
        background = {
            color = transparent,
            height = 26,
            corner_radius = 11,
        },
    })

    space:subscribe("mouse.clicked", function()
        sbar.exec("aerospace workspace '" .. name:gsub("'", "'\\''") .. "'")
    end)

    spaces[name] = space
    item_names[#item_names + 1] = space.name
end

local function highlight(focused)
    sbar.animate("sin", 14, function()
        for name, space in pairs(spaces) do
            local active = name == focused
            space:set({
                icon = { highlight = active },
                background = { color = active and colors.bg2 or transparent },
            })
        end
    end)
end

local function update_icons()
    sbar.exec("aerospace list-windows --all --format '%{workspace}%{tab}%{app-name}' | sort -u", function(output)
        if type(output) ~= "string" then return end

        local icons = {}
        for name, app in output:gmatch("([^\t\n]+)\t([^\n]+)") do
            icons[name] = icons[name] or {}
            table.insert(icons[name], app_icons[app] or ":default:")
        end

        for name, space in pairs(spaces) do
            -- No separator: the icon font has no space glyph, and the fallback font's
            -- descent would shift the icons up.
            local label = table.concat(icons[name] or {})
            space:set({
                label = {
                    string = label,
                    drawing = label ~= "",
                }
            })
        end
    end)
end

local function read_lines(command)
    local pipe = assert(io.popen(command))
    local output = pipe:read("a")
    pipe:close()
    return output:gmatch("[^\n]+")
end

for name in read_lines("aerospace list-workspaces --all") do
    add_space(name)
end

if #item_names == 0 then return end

sbar.add("bracket", item_names, {
    background = {
        color = colors.bg1,
        height = 35,
        corner_radius = 11,
        border_width = 1,
        border_color = colors.blue,
    },
})

-- AeroSpace triggers this event from exec-on-workspace-change in its config.
sbar.add("event", "aerospace_workspace_change")

local watcher = sbar.add("item", { drawing = false, updates = true, update_freq = 3 })
watcher:subscribe("aerospace_workspace_change", function(env)
    highlight(env.FOCUSED_WORKSPACE)
    update_icons()
end)
watcher:subscribe("routine", update_icons)

highlight(read_lines("aerospace list-workspaces --focused")())
update_icons()

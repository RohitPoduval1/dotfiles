return {
    "rohitpoduval1/right-mode.nvim",
    lazy = false,
    priority = 999,
    config = function()
        require("right-mode").setup({
            light_themes = { "tokyonight-day" },
            dark_themes = { "tokyonight-night", "tokyonight-moon" },
            day_start = 8,
            night_start = 20,
        })
    end,
}

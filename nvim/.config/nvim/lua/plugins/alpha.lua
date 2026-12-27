return {
    "goolord/alpha-nvim",
    event = "VimEnter",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    config = function()
        local alpha = require("alpha")
        local dashboard = require("alpha.themes.dashboard")

        dashboard.section.buttons.val = {
            dashboard.button("e", "  New file", "<cmd>ene <BAR> startinsert<cr>"),
            dashboard.button("f", "  Find file", "<cmd>Telescope find_files<cr>"),
            dashboard.button("g", "  Find text", "<cmd>Telescope live_grep<cr>"),
            dashboard.button("t", "  File explorer", "<cmd>Neotree toggle<cr>"),
            dashboard.button("l", "  Lazy", "<cmd>Lazy<cr>"),
            dashboard.button("q", "  Quit", "<cmd>qa<cr>"),
        }

        alpha.setup(dashboard.opts)
    end,
}

return {
    "nvim-telescope/telescope.nvim",
    version = "*",
    cmd = "Telescope",
    dependencies = {
        "nvim-lua/plenary.nvim",
        { "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
    },
    keys = {
        { "<leader>ff", "<cmd>Telescope find_files<cr>", desc = "Find Files" },
        { "<leader>fs", "<cmd>Telescope live_grep<cr>", desc = "Find String (via grep)" },
        { "<leader>fb", "<cmd>Telescope buffers<cr>", desc = "Find Buffers" },
        { "<leader>fh", "<cmd>Telescope help_tags<cr>", desc = "Help Tags" },
        { "<leader>fk", "<cmd>Telescope keymaps<cr>", desc = "Find Keymaps" },
        { "<leader>ft", "<cmd>TodoTelescope<cr>", desc = "Find Todos" },
    },
    config = function()
        local telescope = require("telescope")
        telescope.setup({})
        pcall(telescope.load_extension, "fzf")
    end,
}

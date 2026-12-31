return {
    "nvim-neo-tree/neo-tree.nvim",
    branch = "v3.x",
    lazy = false,
    dependencies = {
        "nvim-lua/plenary.nvim",
        "nvim-tree/nvim-web-devicons",
        "MunifTanjim/nui.nvim",
    },
    keys = {
        { "<leader>e", "<cmd>Neotree toggle<cr>", desc = "Toggle File Explorer" },
    },
    opts = {
        event_handlers = {
            {
                -- Turn relative line numbers on in the neo-tree buffer
                event = "neo_tree_buffer_enter",
                handler = function()
                    vim.opt_local.number = true
                    vim.opt_local.relativenumber = true
                end,
            },
        },
        filesystem = {
            hijack_netrw_behavior = "open_current",
            filtered_items = {
                hide_dotfiles = false,
            },
        },
    },
}

return {
    "akinsho/bufferline.nvim",
    version = "*",
    event = "VeryLazy",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    keys = {
        { "<leader>th", "<cmd>BufferLineCyclePrev<cr>", desc = "Previous Buffer" },
        { "<leader>tl", "<cmd>BufferLineCycleNext<cr>", desc = "Next Buffer" },
        { "<leader>tx", "<cmd>bdelete<cr>", desc = "Close Buffer" },
    },
    opts = {
        options = {
            diagnostics = "nvim_lsp",
            offsets = {
                {
                    filetype = "neo-tree",
                    text = "File Explorer",
                    text_align = "left",
                    separator = true,
                },
            },
        },
    },
}

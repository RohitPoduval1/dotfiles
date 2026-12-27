vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

-- Set <space> as the leader key before anything else loads
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- Load core settings, keymaps, and the plugin manager
require("config.options")
require("config.keymaps")
require("config.lazy")

local options = {
    number = true,
    relativenumber = true,

    tabstop = 4,
    shiftwidth = 4,
    expandtab = true,

    ignorecase = true,
    smartcase = true,

    termguicolors = true,
    clipboard = "unnamedplus",

    splitright = true,
    splitbelow = true,

    showmode = false,
}

for k, v in pairs(options) do
    vim.opt[k] = v
end

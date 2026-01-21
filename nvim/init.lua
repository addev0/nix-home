
local opt = vim.opt

opt.expandtab = true
opt.tabstop = 4
opt.shiftwidth = 4

opt.syntax = 'on'
opt.number = true
opt.relativenumber = true
opt.signcolumn = 'auto:1'

do
    local ok, _ = pcall(function()
        vim.cmd("colorscheme tokyonight-moon")
    end)

    if not ok then
        vim.cmd("colorscheme habamax")
        print("Theme Not Found, loading default.")
    end
end

-- ~/.config/nvim/init.lua

-- Базовые опции
vim.g.mapleader = " "
vim.g.maplocalleader = " "

vim.opt.termguicolors = true
vim.opt.background = "light"
vim.opt.clipboard = "unnamedplus"
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.signcolumn = "yes"
vim.opt.cursorline = true
vim.opt.wrap = false
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.expandtab = true
vim.opt.shiftwidth = 4
vim.opt.tabstop = 4

-- Чистый минималистичный вид без тильд и лишних плагинов
vim.opt.fillchars = { eob = " " }
vim.opt.laststatus = 2
vim.opt.statusline = " %f %m%=%y  %l:%c "

-- Bootstrap lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
    local out = vim.fn.system({
        "git",
        "clone",
        "--filter=blob:none",
        "--branch=stable",
        "https://github.com/folke/lazy.nvim.git",
        lazypath,
    })
    if vim.v.shell_error ~= 0 then
        vim.api.nvim_echo({ { "Failed to clone lazy.nvim:\n" .. out, "ErrorMsg" } }, true, {})
        vim.fn.getchar()
        os.exit(1)
    end
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
    spec = {
        {
            "zenbones-theme/zenbones.nvim",
            dependencies = { "rktjmp/lush.nvim" },
            lazy = false,
            priority = 1000,
            config = function()
                -- Без lightness = "dim" и без transparent:
                -- стандартный фон #f0edec совпадает с Ghostty 1-в-1.
                vim.o.background = "light"
                vim.cmd.colorscheme("zenbones")
            end,
        },
    },
    checker = { enabled = false },
})

-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here
--
--

vim.opt.termguicolors = true

-- vim.api.nvim_set_hl(0, "Cursor", { guibg = "#DDDDDD", guifg = "#333333" })

vim.opt.winbar = "%=%m %f"
vim.opt.expandtab = true
vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.shiftwidth = 4
vim.opt.autoindent = true
vim.opt.smartindent = true

vim.opt.wrap = true
vim.opt.linebreak = true
vim.opt.textwidth = 0
vim.opt.showbreak = "↪ "

vim.opt.whichwrap = "b,s,h,l,<,>,[,]"
vim.opt.guicursor = "n-v-c-i:block-blinkwait700-blinkoff400-blinkon250"

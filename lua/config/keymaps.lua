-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

-- vim.keymap.set("n", "<C-up>", ",<C-W>+", { desc = "Increase window height" })
-- vim.keymap.set("n", "<C-Down>", "<C-W>-", { desc = "Decrease window height" })
-- vim.keymap.set("n", "<C-Right>", "<C-W><", { desc = "Decrease window width" })
-- vim.keymap.set("n", "<C-Left>", "<C-W>>", { desc = "Increase window width" })

vim.keymap.set("n", "<leader>=", "<C-W>=", { desc = "Equalize window sizes" })

-- vim.keymap.set("n", "<M-Right>", "<Cmd>bnext<CR>", { desc = "Next Tab" })
-- vim.keymap.set("n", "<M-Left>", "<Cmd>bprevious<CR>", { desc = "Previous Tab (Attempt)" })
-- vim.keymap.set("n", "<C-t>", "<Cmd>enew<CR>", { desc = "New Tab" })
-- vim.keymap.set("n", "<C-F4>", "<Cmd>bd<CR>", { desc = "Close current tab" })

vim.keymap.set("n", "<A-Left>", "<C-o>", { desc = "Navigate Back (Jumplist)" })
vim.keymap.set("n", "<A-Right>", "<C-i>", { desc = "Navigate Forward (Jumplist)" })

vim.keymap.set("n", "<C-Right>", "w", { desc = "Go to next word" })
vim.keymap.set("n", "<C-Left>", "b", { desc = "Go to previous word" })

vim.keymap.set("i", "<C-Right>", "<C-o>w", { desc = "Go to next word" })
vim.keymap.set("i", "<C-Left>", "<C-o>b", { desc = "Go to previous word" })

vim.keymap.set("i", "<C-BS>", "<C-W>", { desc = "Delete word" })

vim.keymap.set("t", "<Esc><Esc>", [[<C-\><C-n>]], { noremap = true, silent = true })

-- Go to next buffer
vim.keymap.set("n", "<C-Tab>", "<Cmd>bnext<CR>", { silent = true })

-- Go to previous buffer
vim.keymap.set("n", "<C-S-Tab>", "<Cmd>bprevious<CR>", { silent = true })

vim.keymap.set("n", "<C-CR>", "o", { desc = "New line below (Normal mode)" })

local map = vim.keymap.set
map("n", "<leader>h", function()
  Snacks.dashboard()
end, { desc = "Home (Dashboard)" })

-- Run current C++ file inside ToggleTerm
vim.keymap.set("n", "<F5>", function()
  local file = vim.fn.expand("%:p")
  local exe = vim.fn.expand("%:p:r") -- filename without extension
  local cmd = "g++ -std=c++17 -O2 -Wall " .. file .. " -o " .. exe .. " && " .. '"' .. exe .. '.exe"'
  require("toggleterm").exec(cmd, 1) -- run in terminal #1
end, { desc = "Compile & Run C++ in terminal" })

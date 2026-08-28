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
vim.keymap.set("i", "<C-Tab>", "<Esc><Cmd>bnext<CR>", { desc = "Next Buffer" })
vim.keymap.set("i", "<C-S-Tab>", "<Esc><Cmd>bprevious<CR>", { desc = "Previous Buffer" })

vim.keymap.set("n", "<C-CR>", "o", { desc = "New line below (Normal mode)" })
vim.keymap.set("n", "<C-n>", "<Cmd>enew<CR>", { desc = "New File" })

vim.keymap.set("t", "<C-n>", "<Cmd>enew | terminal | startinsert<CR>", { desc = "New Terminal" })

-- 2. Helper function to cycle ONLY through terminal buffers
local function cycle_terminals(direction)
  local buffers = vim.api.nvim_list_bufs()
  local term_bufs = {}

  -- Gather all active terminal buffers
  for _, buf in ipairs(buffers) do
    if vim.bo[buf].buftype == "terminal" and vim.api.nvim_buf_is_loaded(buf) then
      table.insert(term_bufs, buf)
    end
  end

  -- If there is only 1 terminal (or none), do nothing
  if #term_bufs <= 1 then
    return
  end

  local current_buf = vim.api.nvim_get_current_buf()
  local current_idx = nil

  -- Find our current terminal in the list
  for i, buf in ipairs(term_bufs) do
    if buf == current_buf then
      current_idx = i
      break
    end
  end

  if not current_idx then
    return
  end

  -- Calculate next index (wrap around if at the end/beginning)
  local next_idx = current_idx + direction
  if next_idx > #term_bufs then
    next_idx = 1
  end
  if next_idx < 1 then
    next_idx = #term_bufs
  end

  -- Switch the window to the new terminal buffer and auto-enter typing mode
  vim.api.nvim_set_current_buf(term_bufs[next_idx])
  vim.cmd("startinsert")
end

-- 3. Cycle Next Terminal
vim.keymap.set("t", "<C-Tab>", function()
  cycle_terminals(1)
end, { desc = "Next Terminal" })

-- 4. Cycle Previous Terminal
vim.keymap.set("t", "<C-S-Tab>", function()
  cycle_terminals(-1)
end, { desc = "Previous Terminal" })

-- Close current buffer with Ctrl+F4 (switches to previous buffer first to avoid layout breaking)
vim.keymap.set("n", "<C-F4>", function()
  local buf = vim.api.nvim_get_current_buf()
  -- Try to switch to previous buffer, then delete the old one
  local ok = pcall(vim.cmd, "bprevious")
  if not ok or vim.api.nvim_get_current_buf() == buf then
    -- No other buffer to go to, open a new empty one
    vim.cmd("enew")
  end
  vim.api.nvim_buf_delete(buf, { force = false })
end, { desc = "Close current buffer" })

local map = vim.keymap.set
map("n", "<leader>h", function()
  Snacks.dashboard()
end, { desc = "Home (Dashboard)" })

-- Function to run the current file based on extension (C++ / Python / Go / C)
local function run_code()
  vim.cmd("w") -- Save file
  local file = vim.fn.expand("%:t")
  local exe = vim.fn.expand("%:t:r") .. ".exe"
  local ext = vim.fn.expand("%:e"):lower()
  local dir = vim.fn.expand("%:p:h")
  local cmd = ""

  if ext == "cpp" or ext == "cc" or ext == "cxx" then
    cmd = string.format('(g++ -std=c++17 -O2 -Wall "%s" -o "%s" && "%s") & echo. & pause', file, exe, exe)
  elseif ext == "c" then
    cmd = string.format('(gcc -O2 -Wall "%s" -o "%s" && "%s") & echo. & pause', file, exe, exe)
  elseif ext == "py" then
    cmd = string.format('python "%s" & echo. & pause', file)
  elseif ext == "go" then
    cmd = string.format('go run "%s" & echo. & pause', file)
  else
    vim.notify("No run command configured for ." .. ext, vim.log.levels.WARN)
    return
  end

  Snacks.terminal(cmd, {
    cwd = dir,
    win = {
      position = "float",
      height = 0.85,
      width = 0.85,
      border = "rounded",
    },
    interactive = true,
  })
end

-- Map F6 (and F5) to run code in Normal and Insert modes
map({ "n", "i" }, "<F6>", run_code, { desc = "Compile & Run Code (CP Setup)" })
map({ "n", "i" }, "<F5>", run_code, { desc = "Compile & Run Code (CP Setup)" })

-- Toggle terminal with Ctrl + ` (using keycode string for compatibility)
-- Toggle terminal with Ctrl + `
vim.keymap.set({ "n", "t" }, "<C-`>", function()
  Snacks.terminal.toggle()
end, { desc = "Toggle Terminal" }) -- Fallback: some terminals send <C-~> or the raw code below instead of <C-`>

vim.keymap.set({ "n", "t" }, "<C-~>", function()
  Snacks.terminal.toggle()
end, { desc = "Toggle Terminal (alt)" })

-- Comment with Ctrl + /
-- Note: <C-_> is what many terminals send for <C-/>
vim.keymap.set("n", "<C-/>", "gcc", { remap = true, desc = "Toggle Comment" })
vim.keymap.set("v", "<C-/>", "gc", { remap = true, desc = "Toggle Comment" })
vim.keymap.set("n", "<C-_>", "gcc", { remap = true, desc = "Toggle Comment" })
vim.keymap.set("v", "<C-_>", "gc", { remap = true, desc = "Toggle Comment" })

local keymap = vim.keymap.set

vim.g.mapleader = " "
vim.g.maplocalleader = " "
keymap("n", "<Space>", "<Nop>", { silent = true })

-- Editor-wide actions
keymap({ "n", "v" }, "<leader>h", "<cmd>nohlsearch<CR>", { desc = "Clear search highlight" })
keymap({ "n", "v" }, "<leader>n", "<cmd>enew<CR>", { desc = "New file" })
keymap({ "n", "v" }, "<leader>q", "<cmd>confirm qa<CR>", { desc = "Quit" })
keymap({ "n", "v" }, "<leader>w", "<cmd>write<CR>", { desc = "Save" })

local function jump_diagnostic(count)
  if vim.diagnostic.jump({ count = count }) then
    vim.diagnostic.open_float({ scope = "cursor", focus = false })
  end
end

keymap("n", "<leader>tj", function()
  jump_diagnostic(1)
end, { desc = "Next diagnostic" })
keymap("n", "<leader>tk", function()
  jump_diagnostic(-1)
end, { desc = "Previous diagnostic" })

keymap({ "n", "i", "v" }, "<RightMouse>", "<LeftMouse>", { desc = "Treat right click as left click" })
keymap("n", "U", "<C-r>", { desc = "Redo" })
keymap({ "n", "v" }, "<leader>y", '"+y', { desc = "Yank to system clipboard" })
keymap("n", "<leader>p", '"+p', { desc = "Paste from system clipboard" })
keymap("x", "p", [["_dP]], { desc = "Paste without replacing the register" })
keymap("v", "<", "<gv", { desc = "Indent left and keep selection" })
keymap("v", ">", ">gv", { desc = "Indent right and keep selection" })

-- Keep the cursor centered when searching.
for _, motion in ipairs({ "n", "N", "*", "#", "g*", "g#" }) do
  keymap("n", motion, motion .. "zz", { silent = true, desc = "Search with " .. motion .. " and center" })
end

-- Buffers and windows
keymap("n", "<M-Tab>", "<C-6>", { desc = "Alternate buffer" })
keymap("n", "<C-h>", "<C-w>h", { desc = "Window left" })
keymap("n", "<C-j>", "<C-w>j", { desc = "Window down" })
keymap("n", "<C-k>", "<C-w>k", { desc = "Window up" })
keymap("n", "<C-l>", "<C-w>l", { desc = "Window right" })
keymap("n", "<C-Up>", "<cmd>resize -2<CR>", { desc = "Resize split up" })
keymap("n", "<C-Down>", "<cmd>resize +2<CR>", { desc = "Resize split down" })
keymap("n", "<C-Left>", "<cmd>vertical resize -2<CR>", { desc = "Resize split left" })
keymap("n", "<C-Right>", "<cmd>vertical resize +2<CR>", { desc = "Resize split right" })
keymap("n", "<C-\\>", "<C-w>v", { desc = "Split view vertically" })

-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

-- Open new line in normal mode
vim.keymap.set("", "<space><Enter>", "i<CR><Esc>", { silent = true, nowait = true })

-- Save and quit mappings
vim.keymap.set("n", "<C-s>", ":wa<CR>", { noremap = true })
vim.keymap.set("i", "<C-s>", "<Esc>:wa<CR>i", { noremap = true })
vim.keymap.set("n", "<C-q>", ":wqa<CR>", { noremap = true })

-- Buffer navigation
vim.keymap.set("n", "bn", ":bn<CR>", { noremap = true })
vim.keymap.set("n", "bp", ":bp<CR>", { noremap = true })
vim.keymap.set("n", "bd", ":bd<CR>", { noremap = true })
vim.keymap.set("n", "<C-b>", ":Buffers<CR>", { noremap = true })

-- Copy file path to clipboard
vim.keymap.set("n", "<C-l>", ':let @+ = expand("%")<CR>', { silent = true, nowait = true })

-- Split window
vim.keymap.set("n", "vs", ":vsplit<CR>", { silent = true, nowait = true })

-- Navigate visual lines instead of physical lines
vim.keymap.set("n", "j", "gj", { noremap = true })
vim.keymap.set("n", "k", "gk", { noremap = true })
vim.keymap.set("n", "gj", "j", { noremap = true })
vim.keymap.set("n", "gk", "k", { noremap = true })

-- Clear search highlights
vim.keymap.set("n", "sl", ":noh<CR>", { silent = true, nowait = true })
vim.keymap.set("v", "sl", ":noh<CR>", { silent = true, nowait = true })

-- Delete without yanking
vim.keymap.set("v", "x", '"_d', { nowait = true })

-- Replace selected text with the default register without yanking it
vim.keymap.set("v", "<leader>p", '"_dP', { noremap = true })

-- Custom command: Close all buffers except the current one
vim.api.nvim_create_user_command("BufCurOnly", function()
  vim.cmd([[%bdelete|edit#|bdelete#]])
end, {})

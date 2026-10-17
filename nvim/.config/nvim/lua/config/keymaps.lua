-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here
if not vim.env.TMUX and not vim.env.ZELLIJ then
  local map = vim.keymap.set
  map("n", "<C-h>", "<C-w>h", { desc = "Window left", silent = true })
  map("n", "<C-j>", "<C-w>j", { desc = "Window down", silent = true })
  map("n", "<C-k>", "<C-w>k", { desc = "Window up", silent = true })
  map("n", "<C-l>", "<C-w>l", { desc = "Window right", silent = true })
end

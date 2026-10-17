return {
  "swaits/zellij-nav.nvim",
  lazy = false,
  enabled = vim.env.ZELLIJ ~= nil,
  opts = {},
  keys = {
    { "<C-h>", "<cmd>ZellijNavigateLeft<cr>", desc = "Navigate Left" },
    { "<C-j>", "<cmd>ZellijNavigateDown<cr>", desc = "Navigate Down" },
    { "<C-k>", "<cmd>ZellijNavigateUp<cr>", desc = "Navigate Up" },
    { "<C-l>", "<cmd>ZellijNavigateRight<cr>", desc = "Navigate Right" },
  },
}

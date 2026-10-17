return {
  "MeanderingProgrammer/render-markdown.nvim",
  dependencies = {
    "nvim-treesitter/nvim-treesitter",
    "nvim-mini/mini.icons", -- or "nvim-tree/nvim-web-devicons"
  },
  ft = { "markdown" },
  ---@module 'render-markdown'
  ---@type render.md.UserConfig
  opts = {
    heading = {
      icons = { "󰲡 ", "󰲣 ", "󰲥 ", "󰲧 ", "󰲩 ", "󰲫 " },
      backgrounds = { "DiffChange" },
      foregrounds = { "DiffChange" },
    },
    code = {
      style = "full",
      language_pad = 0,
      language_name = false,
      language_icon = false,
      position = "left",
      width = "block",
      -- left_pad = 2,
      -- right_pad = 2,
    },
    checkbox = {
      enabled = true,
      unchecked = { icon = "󰄱 " },
      checked = { icon = "󰄲 " },
    },
    bullet = {
      icons = { "●", "○", "◆", "◇" },
    },
    pipe_table = {
      -- Renders ASCII tables using clean Unicode box-drawing characters
      style = "full",
    },
  },
}

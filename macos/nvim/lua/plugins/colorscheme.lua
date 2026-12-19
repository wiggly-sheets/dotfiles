local light = require("util.theme").is_light()

return {
  {
    "folke/tokyonight.nvim",
    lazy = true,
    opts = { style = light and "day" or "moon", light_style = "day" },
  },
  {
    "catppuccin/nvim",
    enabled = false,
  },
}

local theme = require("util.theme")

vim.api.nvim_create_autocmd("FocusGained", {
  group = vim.api.nvim_create_augroup("tokyonight_system_theme", { clear = true }),
  callback = function()
    local light = theme.is_light()
    local desired_bg = light and "light" or "dark"
    if vim.o.background ~= desired_bg then
      vim.o.background = desired_bg
      require("tokyonight").load({ style = light and "day" or "moon" })
    end
  end,
})

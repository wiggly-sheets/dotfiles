local M = {}

function M.is_light()
  local uname = vim.loop.os_uname().sysname
  if uname == "Darwin" then
    return vim.trim(vim.fn.system("defaults read -g AppleInterfaceStyle 2>/dev/null")) ~= "Dark"
  end
  if uname == "Linux" then
    local out = vim.fn.system("gsettings get org.gnome.desktop.interface color-scheme 2>/dev/null")
    if out:find("prefer%-dark") then
      return false
    end
    if out:find("prefer%-light") then
      return true
    end
    local theme = vim.fn.system("gsettings get org.gnome.desktop.interface gtk-theme 2>/dev/null")
    if theme:lower():find("dark") then
      return false
    end
  end
  return false
end

return M

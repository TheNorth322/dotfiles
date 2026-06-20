local M = {}

local function write_line(file, key, value)
  file:write(string.format("%s %s\n", key, value))
end

function M.export()
  local colors = require("base46").get_theme_tb "base_30"
  local path = vim.fn.expand "~/.config/kitty/themes/current.conf"
  local file, err = io.open(path, "w")

  if not file then
    vim.notify("Kitty export failed:\n" .. err, vim.log.levels.ERROR)
    return
  end

  -- UI colors
  write_line(file, "background", colors.black)
  write_line(file, "foreground", colors.white)

  write_line(file, "selection_background", colors.one_bg)
  write_line(file, "selection_foreground", colors.white)

  write_line(file, "cursor", colors.blue)
  write_line(file, "cursor_text_color", colors.black)

  file:write "\n"

  -- ANSI colors
  for i = 0, 15 do
    local c = vim.g["terminal_color_" .. i]

    if c then
      write_line(file, "color" .. i, c)
    end
  end

  file:close()

  vim.system({
      "kitty",
      "@",
      "--to",
      vim.env.KITTY_LISTEN_ON,
      "set-colors",
      "-a",
      path,
  })
end

return M

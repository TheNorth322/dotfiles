local M = {}

function M.setup()
  local base46 = require "base46"

  if base46._kitty_patched then
    return
  end

  base46._kitty_patched = true

  local old = base46.load_all_highlights

  base46.load_all_highlights = function(...)
    local ret = old(...)

    vim.schedule(function()
      require("custom.exporters.kitty").export()
    end)

    return ret
  end
end

return M

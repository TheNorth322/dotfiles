require "nvchad.autocmds"

local autocmd = vim.api.nvim_create_autocmd

autocmd("VimEnter", {
  once = true,
  callback = function()
    require("custom.exporters.kitty").export()
    require("custom.tmux.statusline").update()
  end,
})

autocmd("VimLeavePre", {
  once = true,
  callback = function()
    require("custom.exporters.kitty").export()
  end,
})

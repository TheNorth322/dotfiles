require "nvchad.autocmds"

vim.api.nvim_create_autocmd("FileType", {
  pattern = { "NvimTree", "help", "terminal", "which_key" },
  callback = function()
    local win = vim.fn.bufwinid(0)
    if win ~= -1 then
      vim.wo[win].list = false
    end
  end,
})

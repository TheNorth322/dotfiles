local M = {}

function M.update()
  if vim.env.TMUX then
    vim.o.laststatus = 0
  end
end

return M

require "nvchad.options"

local opt = vim.opt

-- Line number
opt.relativenumber = true
opt.colorcolumn = "120"

-- Indentation
opt.expandtab = true
opt.tabstop = 4
opt.shiftwidth = 4
opt.softtabstop = 4

-- Whitespace visibility
opt.list = true
opt.listchars = {
  space = "·",
  trail = "•",
  tab = "»·",
}

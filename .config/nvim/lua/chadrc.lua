local M = {}

M.base46 = {
	theme = "chocolate",

	hl_override = {
		NvimTreeNormal = { bg = "black" },
		NvimTreeNormalNC = { bg = "black" },
		NvimTreeEndOfBuffer = { bg = "black", fg = "black" },
		NvimTreeCursorLine = { bg = "black2" },
		NvimTreeWinSeparator = { fg = "line", bg = "black" },
	},
}

M.nvdash = {
  load_on_startup = true,
  header = {
    " ███▄    █ ▓█████  ▒█████   ██▒   █▓ ██▓ ███▄ ▄███▓",
    " ██ ▀█   █ ▓█   ▀ ▒██▒  ██▒▓██░   █▒▓██▒▓██▒▀█▀ ██▒",
    "▓██  ▀█ ██▒▒███   ▒██░  ██▒ ▓██  █▒░▒██▒▓██    ▓██░",
    "▓██▒  ▐▌██▒▒▓█  ▄ ▒██   ██░  ▒██ █░░░██░▒██    ▒██ ",
    "▒██░   ▓██░░▒████▒░ ████▓▒░   ▒▀█░  ░██░▒██▒   ░██▒",
    "░ ▒░   ▒ ▒ ░░ ▒░ ░░ ▒░▒░▒░    ░ ▐░  ░▓  ░ ▒░   ░  ░",
    "░ ░░   ░ ▒░ ░ ░  ░  ░ ▒ ▒░    ░ ░░   ▒ ░░  ░      ░",
    "   ░   ░ ░    ░   ░ ░ ░ ▒       ░░   ▒ ░░      ░   ",
    "         ░    ░  ░    ░ ░        ░   ░         ░   ",
    "                                ░                  ",
  },
}

M.ui = {
  statusline = {
    theme = "minimal",
    separator_style = "block",
  },
  tabufline = {
      enabled = false,
  }
}

return M

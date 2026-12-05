return {
  "folke/snacks.nvim",
  priority = 1000,
  lazy = false,
  opts = {
    bigfile = { enabled = false },
    dashboard = {
      width = 75,
      sections = {
        {
          section = "terminal",
          cmd = "~/.local/bin/img2art ~/.share/dashboard-arts/dashboard-bg.png --scale 0.27 --with-color; sleep .1",
          height = 27,
          padding = 1,
        },
        {
          pane = 2,
          { section = "keys", gap = 1, padding = 1 },
          { icon = " ", title = "Projects", section = "projects", indent = 2, padding = 1 },
          { section = "startup" },
        },
      },
    },
    image = { enabled = false },
    indent = { enabled = false },
    input = { enabled = false },
    notifier = { enabled = false },
    picker = { enabled = false },
    quickjump = { enabled = false },
    scope = { enabled = false },
    scrollview = { enabled = false },
    zen = { enabled = false },
  },
}

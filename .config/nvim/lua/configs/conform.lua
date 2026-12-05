local options = {
  formatters_by_ft = {
    lua = { "stylua" },
    c = { "clang-format" },
    cpp = { "clang-format" },
  },

  formatters = {
    ["clang-format"] = {
      command = "clang-format-20",
      args = { "--style=file", "-assume-filename", "$FILENAME" },
      range_args = function(self, ctx)
        local util = require "conform.util"
        local start_offset, end_offset = util.get_offsets_from_range(ctx.buf, ctx.range)
        return {
          "--style=file",
          "-assume-filename",
          "$FILENAME",
          "--offset",
          tostring(start_offset),
          "--length",
          tostring(end_offset - start_offset),
        }
      end,
    },
  },
}

return options

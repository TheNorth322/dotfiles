return {
    {
        "ntpeters/vim-better-whitespace",
        event = { "BufReadPre", "BufNewFile" },
        config = function()
            vim.g.better_whitespace_enabled = 1
            vim.g.strip_whitespace_on_save = 0
            vim.api.nvim_set_hl(0, "ExtraWhitespace", { bg = "#BF2A3A" })
        end,
    },
}

return {
    {
        "nvim-treesitter/nvim-treesitter",
        opts = {
            ensure_installed = {
                "lua", "vimdoc",
                "c", "cpp", "python",
                "cmake", "xml"
            },
        },
    },
}

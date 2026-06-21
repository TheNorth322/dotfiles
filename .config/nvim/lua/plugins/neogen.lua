return {
    {
        "danymat/neogen",
        config = function ()
            local config = require("custom.neogen.configurations.c")

            require("neogen").setup({
                enabled = true,

                languages = {
                    c = config,
                },
            })
        end,
        lazy = false
    }
}

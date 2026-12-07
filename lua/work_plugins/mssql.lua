if WorkConfig.enabled then
    return {
        {
            "Kurren123/mssql.nvim",
            config = function()
                require("mssql").setup({
                    keymap_prefix = "<leader>m",
                    max_rows = 50,
                    max_column_width = 50,
                })
            end,
        },
    }
else return { }
end

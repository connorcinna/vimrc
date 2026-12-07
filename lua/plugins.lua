-- lazy.nvim bootstrap and plugin spec

local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
	vim.fn.system({
		"git",
		"clone",
		"--filter=blob:none",
		"https://github.com/folke/lazy.nvim.git",
		"--branch=stable", -- latest stable release
		lazypath,
	})
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
    spec = {
        { import = "work_plugins" },
        "nvim-lua/plenary.nvim",
        {
            "nvim-telescope/telescope.nvim",
            dependencies = {
                "nvim-telescope/telescope-dap.nvim",
                "nvim-telescope/telescope-ui-select.nvim",
                "nvim-telescope/telescope-fzy-native.nvim",
            },
            config = function()
                local telescope = require("telescope")
                telescope.setup({
                    extensions = {
                        require("telescope.themes").get_dropdown({}),
                        fzy_native = {
                            override_generic_sorter = false,
                            override_file_sorter = true,
                        },
                    },
                })
                telescope.load_extension("dap")
                telescope.load_extension("ui-select")
                telescope.load_extension("fzy_native")
            end,
        },
        {
            "dmtrKovalenko/fff",
            build = function()
                -- downloads a prebuilt binary or falls back to cargo build
                require("fff.download").download_or_build_binary()
            end,
            opts = {
                debug = {
                    enabled = true,
                    show_scores = true,
                },
            },
            config = function(_, opts)
                require("fff").setup(opts)
            end,
            lazy = false, -- the plugin lazy-initialises itself
            keymaps = {
                toggle_select = "",
                move_up = { "<Tab>", "<Up>" },
            },
            keys = {
                {
                    "<Leader>f",
                    function()
                        require("fff").find_files()
                    end,
                    desc = "FFFind files",
                },
                {
                    "<Leader>fg",
                    function()
                        require("fff").live_grep()
                    end,
                    desc = "LiFFFe grep",
                },
                {
                    "fz",
                    function()
                        require("fff").live_grep({ grep = { modes = { "fuzzy", "plain" } } })
                    end,
                    desc = "Live fffuzy grep",
                },
                {
                    "<Leader>fw",
                    function()
                        require("fff").live_grep_under_cursor()
                    end,
                    mode = { "n", "x" },
                    desc = "Search current word / selection",
                },
            },
        },

        {
            "seblj/roslyn.nvim",
            ft = "cs",
            opts = {
                broad_search = true,
                file_watching = "roslyn",
            },
        },
        "mfussenegger/nvim-dap",
        "ownself/nvim-dap-unity",
        "theHamsta/nvim-dap-virtual-text",
        {
            "rcarriga/nvim-dap-ui",
            dependencies = { "mfussenegger/nvim-dap", "nvim-neotest/nvim-nio" },
            -- same as defaults, minus repl
            opts = {
                layouts = {
                    {
                        elements = {
                            { id = "scopes", size = 0.25 },
                            { id = "breakpoints", size = 0.25 },
                            { id = "stacks", size = 0.25 },
                            { id = "watches", size = 0.25 },
                        },
                        size = 40,
                        position = "left",
                    },
                    {
                        elements = { "console" },
                        size = 0.25,
                        position = "bottom",
                    },
                },
                controls = {
                    element = "console",
                    enabled = false,
                },
            },
            config = function(_, opts)
                require("dapui").setup(opts)
            end,
        },
        "rcarriga/nvim-notify",
        "tpope/vim-repeat",
        {
            "windwp/nvim-autopairs",
            event = "InsertEnter",
            config = true,
        },
        {
            "neovim/nvim-lspconfig",
            dependencies = { "mason-org/mason.nvim", opts = {} },
        },
        "tmhedberg/matchit",
        {
            "nvim-tree/nvim-tree.lua",
            opts = {
                sync_root_with_cwd = true,
                filesystem_watchers = {
                    enable = false,
                },
                auto_reload_on_write = false,
                reload_on_bufenter = true,
                hijack_directories = {
                    enable = false,
                    auto_open = false,
                },
                tab = {
                    sync = {
                        open = true,
                        close = true,
                    },
                },
                git = {
                    enable = false,
                },
            },
            config = function(_, opts)
                require("nvim-tree").setup(opts)
            end,
        },
        "sjl/gundo.vim",
        "tpope/vim-dispatch",
        "godlygeek/tabular",
        {
            "nvim-lualine/lualine.nvim",
            dependencies = { "nvim-tree/nvim-web-devicons" },
        },
        "slugbyte/lackluster.nvim",
        "aikhe/fleur.nvim",
        "rktjmp/lush.nvim",
        "oxidescheme/nvim",
        { "akinsho/git-conflict.nvim", version = "*", config = true },
        {
            "OXY2DEV/markview.nvim",
            lazy = false,
            preview = {
                icon_provider = "devicons",
            },
        },
        {
            "goolord/alpha-nvim",
            config = function()
                require("alpha").setup(require("alpha.themes.dashboard").config)
                vim.api.nvim_create_autocmd("TabNewEntered", {
                    callback = function()
                        require("alpha").start()
                    end,
                })
            end,
        },
        -- snippets and autocomplete
        "L3MON4D3/LuaSnip",
        "saadparwaiz1/cmp_luasnip",
        "hrsh7th/cmp-nvim-lsp",
        "hrsh7th/cmp-buffer",
        "hrsh7th/cmp-path",
        "hrsh7th/cmp-cmdline",
        "hrsh7th/nvim-cmp",
        {
            "williamboman/mason.nvim",
            config = function()
                require("mason").setup({
                    registries = {
                        "github:Crashdummyy/mason-registry",
                        "github:mason-org/mason-registry",
                    },
                })
            end,
        },
        {
            "khoido2003/roslyn-filewatch.nvim",
            config = function()
                require("roslyn_filewatch").setup()
            end,
        },
        {
            "akinsho/bufferline.nvim",
            version = "*",
            dependencies = "nvim-tree/nvim-web-devicons",
            config = function()
                require("bufferline").setup({
                    options = {
                        mode = "tabs",
                        style_preset = require("bufferline").style_preset.default,
                    },
                })
            end,
        },
        {
            "stevearc/conform.nvim",
            opts = {},
        },
    },
})

vim.notify = require("notify")
require("lackluster").setup({
    lazy = false,
    priority = 1000,
    vim.cmd.colorscheme("lackluster")
})

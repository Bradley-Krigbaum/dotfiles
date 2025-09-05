return {
    "eandrju/cellular-automaton.nvim",
    {
        "nvim-lua/plenary.nvim",
        name = "plenary"
    },
    {
        "thePrimeagen/vim-be-good",
        cmd = "VimBeGood"
    },
    {
        "folke/which-key.nvim",
        event = "VeryLazy",
        config = function()
            require("which-key").setup {
                delay = 1000 --before open (ms)
            }
        end,
        opts = {
            -- your configuration comes here
            -- or leave it empty to use the default settings
            -- refer to the configuration section below
        },
        keys = {
            {
                "<leader>?",
                function()
                    require("which-key").show({ global = false })
                end,
                desc = "Buffer Local Keymaps (which-key)",
            },
        },
    },
    {
        'nvimdev/dashboard-nvim',
        event = 'VimEnter',
        config = function()
            require('dashboard').setup {
                -- config
                theme = 'doom',
                center = {
                    icon = '',
                    icon_hl = 'group',
                    desc = 'description',
                    desc_hl = 'group',
                    key = 'shortcut key in dashboard buffer not keymap !!',
                    key_hl = 'group',
                    key_format = ' [%s]', -- `%s` will be substituted with value of `key`
                    action = '',
                },
                footer = {},
        }
        end,
        dependencies = { {'nvim-tree/nvim-web-devicons'}}
    }
}

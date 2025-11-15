require('lazy').setup(
    {
		require 'plugins.autopairs',
        require 'plugins.cmp',
        require 'plugins.lsp',
        require 'plugins.telescope',
        require 'plugins.which_key',
        require 'colorschemes.tokyonight'
    },
    {
        ui = {
            icons = vim.g.have_nerd_font and {} or {
                cmd = '⌘',
                config = '🛠',
                event = '📅',
                ft = '📂',
                init = '⚙',
                keys = '🗝',
                plugin = '🔌',
                runtime = '💻',
                require = '🌙',
                source = '📄',
                start = '🚀',
                task = '📌',
                lazy = '💤 ',
            },
        },
    }
)


require('lazy').setup(
	{
		require 'plugins/autopairs',
		require 'plugins/cmp',
		require 'plugins/conform',
		require 'plugins/debug',
		require 'plugins/gitsigns',
		require 'plugins/indent_line',
		require 'plugins/lint',
		require 'plugins/lspconfig',
		require 'plugins/mini',
		require 'plugins/neo-tree',
		require 'plugins/telescope',
		require 'plugins/which-key'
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
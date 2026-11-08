require("lazy").setup({
	require("plugins.autopairs"),
	require("plugins.cmake_tools"),
	require("plugins.cmp"),
	require("plugins.gitsigns"),
	require("plugins.lsp"),
	require("plugins.noice"),
	require("plugins.mini"),
	-- require("plugins.telescope"),
	require("plugins.treesitter"),
	require("plugins.todo"),
	require("plugins.which_key"),
	require("colorschemes.tokyonight"),
}, {
	ui = {
		icons = vim.g.have_nerd_font and {} or {
			cmd = "⌘",
			config = "🛠",
			event = "📅",
			ft = "📂",
			init = "⚙",
			keys = "🗝",
			plugin = "🔌",
			runtime = "💻",
			require = "🌙",
			source = "📄",
			start = "🚀",
			task = "📌",
			lazy = "💤 ",
		},
	},
})

vim.cmd("packadd nvim.undotree")

vim.cmd([[colorscheme tokyonight-night]])

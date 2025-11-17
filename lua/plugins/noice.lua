return {
	"folke/noice.nvim",
	event = "VeryLazy",
	opts = {},
	dependencies = {
		"MunifTanjim/nui.nvim",
		"rcarriga/nvim-notify",
	},

	config = function()
		require("notify").setup({
			background_color = "#000000",
		})

		vim.notify = require("notify")

		require("noice").setup({
			presets = {
				command_palette = true,
			},
			notify = {
				enabled = true,
			},
		})
	end,
}

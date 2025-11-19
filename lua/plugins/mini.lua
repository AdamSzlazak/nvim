return {
	{
		"nvim-mini/mini.nvim",
		config = function()
			local pick = require("mini.pick")
			pick.setup()
			vim.keymap.set("n", "<leader>sf", pick.builtin.files, { desc = "[S]earch [F]iles" })
			vim.keymap.set("n", "<leader><leader>", pick.builtin.buffers, { desc = "[S]earch local buffers" })
			local statusline = require("mini.statusline")
			statusline.setup({ use_icons = vim.g.have_nerd_font })
			---@diagnostic disable-next-line: duplicate-set-field
			statusline.section_location = function()
				return "%2l:%-2v"
			end
		end,
	},
}

return {
	{
		"nvim-mini/mini.nvim",
		config = function()
			local pick = require("mini.pick")

			local win_config = function()
				local height = math.floor(0.618 * vim.o.lines)
				local width = math.floor(0.618 * vim.o.columns)

				return {
					anchor = "NW",
					height = height,
					width = width,
					row = math.floor(0.5 * (vim.o.lines - height)),
					col = math.floor(0.5 * (vim.o.columns - width)),
				}
			end

			pick.setup({
				window = { config = win_config },
			})

			-- keymaps
			vim.keymap.set("n", "<leader>sf", pick.builtin.files, { desc = "[S]earch [F]iles" })
			vim.keymap.set("n", "<leader><leader>", pick.builtin.buffers, { desc = "Buffers" })
			vim.keymap.set("n", "<leader>sh", pick.builtin.help, { desc = "[S]earch [H]elp" })
			vim.keymap.set("n", "<leader>sg", pick.builtin.grep_live, { desc = "[S]earch [G]rep" })

			local files = require("mini.files")

			files.setup({
				windows = {
					max_number = 5,
					preview = true,
					width_focus = 50,
					width_nofocus = 15,
					width_preview = 60,
				},
			})
			vim.keymap.set("n", "\\", files.open, { desc = "[\\] Open file explorer" })

			-- statusline
			local statusline = require("mini.statusline")
			statusline.setup({ use_icons = vim.g.have_nerd_font })
			statusline.section_location = function()
				return "%2l:%-2v"
			end

			local icons = require("mini.icons")
			icons.setup()

			local animate = require("mini.animate")
			animate.setup({
				cursor = {
					enable = true,
				},
				scroll = {
					enable = true,
				},
			})
		end,
	},
}

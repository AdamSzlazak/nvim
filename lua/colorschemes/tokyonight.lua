return {
	{
		"folke/tokyonight.nvim",
		lazy = false,
		priority = 1000,
		opts = {
			transparent = true,
			styles = {
				sidebars = "transparent",
				floats = "transparent",
			},
			on_highlights = function(hl, c)
				-- current line number
				hl.CursorLineNr = { fg = "#d75f00" }
				hl.LineNrAbove = { fg = "#ffffff" }
				hl.LineNrBelow = { fg = "#0087af" }
				hl.LineNrInactive = { fg = "#000000" }
			end,
		},
	},
}

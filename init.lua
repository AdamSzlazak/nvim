require("options")
require("keymaps")
require("lazy_config")
require("lazy_plugins")

vim.api.nvim_create_autocmd("FileType", {
	pattern = { "<filetype>" },
	callback = function()
		vim.treesitter.start()
	end,
})

require("options")
require("filetypes")
require("lazy_config")
require("lazy_plugins")
require("keymaps")

vim.api.nvim_create_autocmd("FileType", {
	callback = function()
		pcall(vim.treesitter.start)
	end,
})

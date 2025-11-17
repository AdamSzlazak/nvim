vim.keymap.set("n", "<Esc>", "<cmd>nohlsearch<Cr>")

vim.api.nvim_create_autocmd("TextYankPost", {
	desc = "Highlight when yanking post",
	group = vim.api.nvim_create_augroup("higlight-yank", { clear = true }),
	callback = function()
		vim.highlight.on_yank()
	end,
})

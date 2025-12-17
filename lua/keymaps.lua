vim.keymap.set("n", "<Esc>", "<cmd>nohlsearch<Cr>")
vim.keymap.set("n", "<leader>q", vim.diagnostic.setloclist, { desc = "Open diagnostic [Q]uickfix list" })

vim.api.nvim_create_autocmd("TextYankPost", {
	desc = "Highlight when yanking post",
	group = vim.api.nvim_create_augroup("higlight-yank", { clear = true }),
	callback = function()
		vim.highlight.on_yank()
	end,
})

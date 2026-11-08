vim.keymap.set("n", "<Esc>", "<cmd>nohlsearch<Cr>")
vim.keymap.set("n", "<leader>q", vim.diagnostic.setloclist, { desc = "Open diagnostic [Q]uickfix list" })
vim.keymap.set("n", "<A-h>", "<C-w><C-h>", { desc = "Change focus to the left window" })
vim.keymap.set("n", "<A-l>", "<C-w><C-l>", { desc = "Change focus to the right window" })
vim.keymap.set("n", "<A-j>", "<C-w><C-j>", { desc = "Change focus to the lower window" })
vim.keymap.set("n", "<A-k>", "<C-w><C-k>", { desc = "Change focus to the higher window" })

vim.keymap.set("n", "<leader>u", require("undotree").open)

vim.api.nvim_create_autocmd("TextYankPost", {
	desc = "Highlight when yanking post",
	group = vim.api.nvim_create_augroup("higlight-yank", { clear = true }),
	callback = function()
		vim.highlight.on_yank()
	end,
})

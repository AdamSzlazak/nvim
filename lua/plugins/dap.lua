return {
	"mfussenegger/nvim-dap",
	dependencies = {
		"rcarriga/nvim-dap-ui",
		"nvim-neotest/nvim-nio",
		"jay-babu/mason-nvim-dap.nvim",
	},
	keys = function(_, keys)
		local dap = require("dap")
		local dapui = require("dapui")
		return {
			{ "<F5>", dap.continue, desc = "Debug:Start/Continue" },
			{ "<F1", dap.step_into, desc = "Debug:Step Into" },
			{ "<F2>", dap.step_over, desc = "Debug Step Over" },
			{ "<F3>", dap.step_out, desc = "Debug: Step Out" },
			{ "<localleader>b", dap.toggle_breakpoint, desc = "Debug: Toggle Breakpoint" },
			{
				"<localleader>B",
				function()
					dap.set_breakpoint(vim.fn.input("Breakpoint condition: "))
				end,
				desc = "Debug: Set Conditional Breakpoint",
			},
			{ "<F7>", dapui.toggle, desc = "Debug: See last session result." },
			unpack(keys),
		}
	end,
	config = function()
		local dap = require("dap")
		local dapui = require("dapui")

		require("mason-nvim-dap").setup({
			automatic_installation = true,
			handlers = {},
			ensure_installed = { "python" },
		})
		dapui.setup({
			winbar = {
				controls = {
					enabled = true,
					buttons = { "play", "step_into", "step_over" },
				},
			},
			-- Set icons to characters that are more likely to work in every terminal.
			--    Feel free to remove or use ones that you like more! :)
			--    Don't feel like these are good choices.
			-- icons = { expanded = "▾", collapsed = "▸", current_frame = "*" },
			-- controls = {
			-- 	icons = {
			-- 		pause = "⏸",
			-- 		play = "▶",
			-- 		step_into = "⏎",
			-- 		step_over = "⏭",
			-- 		step_out = "⏮",
			-- 		step_back = "b",
			-- 		run_last = "▶▶",
			-- 		terminate = "⏹",
			-- 		disconnect = "⏏",
			-- 	},
			-- },
		})
		dap.listeners.after.event_initialized["dapui_config"] = dapui.open
		dap.listeners.before.event_terminated["dapui_config"] = dapui.close
		dap.listeners.before.event_exited["dapui_config"] = dapui.close

		dap.adapters.python = function(cb, config)
			if config.request == "attach" then
				cb({
					type = "server",
					host = config.connect.host,
					port = config.connect.port,
				})
			else
				cb({
					type = "executable",
					command = vim.fn.exepath("python"),
					args = { "-m", "debugpy.adapter" },
				})
			end
		end
		dap.configurations.python = {
			{
				type = "python",
				request = "launch",
				name = "Launch file",
				program = "${file}",
				pythonPath = function()
					return vim.fn.exepath("python")
				end,
				stopOnEntry = true,
			},
		}
	end,
}

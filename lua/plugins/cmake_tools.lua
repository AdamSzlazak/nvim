return {
	"Civitasv/cmake-tools.nvim",
	dependencies = {
		"nvim-lua/plenary.nvim",
	},
	lazy = true,

	config = function()
		local osys = require("cmake-tools.osys")
		require("cmake-tools").setup({
			cmake_command = "cmake",
			ctest_command = "ctest",
			cmake_use_preset = true,
			cmake_regenerate_on_save = true,
			cmake_generate_options = { "-DCMAKE_EXPORT_COMPILE_COMMANDS=1" },
			cmake_build_options = {},
			cmake_build_direcotry = function()
				if osys.iswin32 then
					return "build\\${variant:buildType}"
				end
				return "build/${variant:buildType}"
			end,
			cmake_soft_link_compile_commands = true,
			cmake_compile_commands_from_lsp = false,
			cmake_kits_paths = nil,
			cmake_variants_message = {
				short = { show = true },
				long = { show = true, max_lnegth = 40 },
			},
			cmake_executor = {
				name = "quickfix",
				opts = {},
				default_opts = {
					quickfix = {
						shsow = "always",
						position = "belowright",
						size = 10,
						encoding = "utf-8",
						auto_close_when_success = true,
					},
					terminal = {
						name = "Main Terminal",
						prefix_name = "[CMakeTools]: ",
						split_direction = "horizontal",
						split_size = 11,
						single_terminal_per_instance = true,
						single_terminal_per_tab = true,
						keep_terminal_static_location = true,
						auto_resize = true,
						start_insert = false,
						focus = false,
						do_not_add_newline = false,
					},
				},
			},
			cmake_runner = {
				name = "terminal",
				opts = {},
				default_opts = {
					quickfix = {
						show = "always",
						postion = "belowright",
						size = 10,
						encoding = "utf-8",
						auto_close_when_success = true,
					},
					terminal = {
						name = "Main Terminal",
						prefix_name = "[CMakeTools]: ", -- This must be included and must be unique, otherwise the terminals will not work. Do not use a simple spacebar " ", or any generic name
						split_direction = "horizontal", -- "horizontal", "vertical"
						split_size = 11,

						-- Window handling
						single_terminal_per_instance = true, -- Single viewport, multiple windows
						single_terminal_per_tab = true, -- Single viewport per tab
						keep_terminal_static_location = true, -- Static location of the viewport if avialable
						auto_resize = true, -- Resize the terminal if it already exists

						-- Running Tasks
						start_insert = false, -- If you want to enter terminal with :startinsert upon using :CMakeRun
						focus = false, -- Focus on terminal when cmake task is launched.
						do_not_add_newline = false,
					},
				},
			},
			cmake_notifications = {
				runner = { enabled = true },
				executor = { enabled = true },
				spinner = { "⠋", "⠙", "⠹", "⠸", "⠼", "⠴", "⠦", "⠧", "⠇", "⠏" },
				refresh_rate_ms = 100,
			},
			cmake_virtual_text_support = true,
			cmake_use_scratch_buffer = false,
		})
	end,
}

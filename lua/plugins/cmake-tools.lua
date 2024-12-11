return {
  'Civitasiv/cmake-tools.nvim',
  url = 'https://github.com/Civitasv/cmake-tools.nvim.git',
  dependencies = {
    'nvim-lua/plenary.nvim',
    'mfussenegger/nvim-dap',
  },
  config = function()
    local osys = require 'cmake-tools.osys'
    require('cmake-tools').setup {
      cmake_command = 'cmake',
      ctest_command = 'ctest',
      cmake_use_preset = true,
      cmake_regenerate_on_save = true,
      cmake_generate_options = { '-DCMAKE_EXPORT_COMPILE_COMMANDS=1' },
      cmake_build_options = {},
      cmake_build_directory = function()
        if osys.iswin32 then
          return 'build\\${variant:buildType}'
        end
        return 'build/${variant:buildType}'
      end,
      cmake_soft_link_compile_commands = true,
      cmake_compile_commands_from_lsp = false,
      cmake_kits_path = nil,
      cmake_variants_message = {
        short = { show = true },
        long = { show = true, max_length = 40 },
      },
      cmake_dap_configuration = {
        name = 'cpp',
        type = 'codelldb',
        request = 'launch',
        stopOnEntry = false,
        runInterminal = true,
        console = 'integratedTerminal',
      },
      cmake_executor = {
        name = 'quickfix',
        opts = {},
        default_opts = {
          quickfix = {
            show = 'always',
            position = 'belowright',
            size = 10,
            encoding = 'utf-8',
            auto_close_when_success = true,
          },
          toggleterm = {
            direction = 'float',
            close_on_exit = false,
            auto_scroll = true,
            singleton = true,
          },
          overseer = {
            new_task_opts = {
              strategy = {
                'toggleterm',
                direction = 'horizontal',
                autos_croll = true,
                quit_on_exit = 'success',
              },
            },
            on_new_task = function(task)
              require('overseer').open { enter = false, direction = 'right' }
            end,
          },
          terminal = {
            name = 'Main terminal',
            prefix_name = '[CmakeTools]: ',
            split_direction = 'horizontal',
            split_size = 11,

            single_terminal_per_instance = true,
            single_terminal_per_tab = true,
            keep_terminal_static_location = true,
            auto_resize = true,

            start_insert = false,
            focus = false,
            do_not_add_new_line = false,
          },
        },
      },
      cmake_runner = { -- runner to use
        name = 'terminal', -- name of the runner
        opts = {}, -- the options the runner will get, possible values depend on the runner type. See `default_opts` for possible values.
        default_opts = { -- a list of default and possible values for runners
          quickfix = {
            show = 'always', -- "always", "only_on_error"
            position = 'belowright', -- "bottom", "top"
            size = 10,
            encoding = 'utf-8',
            auto_close_when_success = true, -- typically, you can use it with the "always" option; it will auto-close the quickfix buffer if the execution is successful.
          },
          toggleterm = {
            direction = 'float', -- 'vertical' | 'horizontal' | 'tab' | 'float'
            close_on_exit = false, -- whether close the terminal when exit
            auto_scroll = true, -- whether auto scroll to the bottom
            singleton = true, -- single instance, autocloses the opened one, if present
          },
          overseer = {
            new_task_opts = {
              strategy = {
                'toggleterm',
                direction = 'horizontal',
                autos_croll = true,
                quit_on_exit = 'success',
              },
            }, -- options to pass into the `overseer.new_task` command
            on_new_task = function(task) end, -- a function that gets overseer.Task when it is created, before calling `task:start`
          },
          terminal = {
            name = 'Main Terminal',
            prefix_name = '[CMakeTools]: ', -- This must be included and must be unique, otherwise the terminals will not work. Do not use a simple spacebar " ", or any generic name
            split_direction = 'horizontal', -- "horizontal", "vertical"
            split_size = 11,

            -- Window handling
            single_terminal_per_instance = true, -- Single viewport, multiple windows
            single_terminal_per_tab = true, -- Single viewport per tab
            keep_terminal_static_location = true, -- Static location of the viewport if avialable
            auto_resize = true, -- Resize the terminal if it already exists

            -- Running Tasks
            start_insert = false, -- If you want to enter terminal with :startinsert upon using :CMakeRun
            focus = false, -- Focus on terminal when cmake task is launched.
            do_not_add_newline = false, -- Do not hit enter on the command inserted when using :CMakeRun, allowing a chance to review or modify the command before hitting enter.
          },
        },
      },
      cmake_notifications = {
        runner = { enabled = true },
        executor = { enabled = true },
        spinner = { '⠋', '⠙', '⠹', '⠸', '⠼', '⠴', '⠦', '⠧', '⠇', '⠏' }, -- icons used for progress display
        refresh_rate_ms = 100, -- how often to iterate icons
      },
      cmake_virtual_text_support = true, -- Show the target related to current file using virtual text (at right corner)
    }
  end,
}

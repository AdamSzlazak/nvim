-- lazy.nvim
return {
  'folke/noice.nvim',
  event = 'VeryLazy',
  opts = {
    -- add any options here
  },
  dependencies = {
    -- if you lazy-load any plugin below, make sure to add proper `module="..."` entries
    'MunifTanjim/nui.nvim',
    -- OPTIONAL:
    --   `nvim-notify` is only needed, if you want to use the notification view.
    --   If not available, we use `mini` as the fallback
    'rcarriga/nvim-notify',
  },

  config = function()
    -- Configure nvim-notify with correct background color
    require('notify').setup {
      background_colour = '#000000', -- Set the desired background color
    }

    -- Set notify as the default notification handler
    vim.notify = require 'notify'

    -- Configure noice.nvim
    require('noice').setup {
      presets = {
        command_palette = true,
      },
      notify = {
        enabled = true,
      },
    }
  end,
}

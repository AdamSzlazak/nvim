return {
  'catppuccin/nvim',
  name = 'catppuccin',
  priority = 1000,
  opts = {
    -- transparent_background = true,
    color_overrides = {
      all = {
        base = '#000000',
        mantle = '#000000',
        crust = '#000000',
      },
    },
    highlight_overrides = {
      mocha = function(mocha)
        return {
          LineNr = { fg = '#d75f00' },
        }
      end,
    },
    integrations = {
      treesitter = true,
    },
  },
  init = function()
    vim.cmd.colorscheme 'catppuccin-mocha'
  end,
}

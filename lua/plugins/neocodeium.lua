return {
  'monkoose/neocodeium',
  enabled = false,
  event = 'VeryLazy',
  config = function()
    local neocodeium = require 'neocodeium'
    neocodeium.setup()
    vim.keymap.set('i', '<C-f>', neocodeium.accept)
    vim.keymap.set('n', '<leader>ta', '<cmd>NeoCodeium toggle<CR>', {
      desc = 'Toggle NeoCodeium autocomplete',
      silent = true,
    })
  end,
}

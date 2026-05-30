return {
  dir = vim.fn.stdpath 'config' .. '/lua/custom/plugins/run-file',
  name = 'custom-run-file',
  config = function()
    require('custom.plugins.run-file').setup {
      keymap = '<leader>rr',
    }
  end,
}

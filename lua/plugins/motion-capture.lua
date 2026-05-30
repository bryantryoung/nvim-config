return {
  dir = '~/development/plugins/motion-capture.nvim/',
  name = 'capture',
  enabled = false,
  lazy = false,
  config = function()
    require('capture').setup()
  end,
}

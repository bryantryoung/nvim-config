return {
  'vague-theme/vague.nvim',
  priority = 1000,
  init = function()
    require('vague').setup {}
  end,
}

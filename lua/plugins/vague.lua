return {
  'vague-theme/vague.nvim',
  priority = 1000,
  init = function()
    require('vague').setup {
      transparent = true,
      styles = {
        sidebars = 'transparent',
        floats = 'transparent',
      },
    }
  end,
}

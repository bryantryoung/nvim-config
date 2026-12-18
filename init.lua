vim.g.mapleader = ' '
vim.g.maplocalleader = ' '
vim.g.have_nerd_font = false

vim.g.neovide_cursor_animation_length = 0.0
vim.g.neovide_cursor_trail_size = 0.0

require 'config.keymaps'
require 'config.options'
require 'config.autocmds'
require 'packages'

require 'plugins.vim-sleuth'
require 'plugins.nord'
require 'plugins.doom-one'
require 'plugins.photon'
require 'plugins.mini'
require 'plugins.sessions'
require 'plugins.snacks'
require 'plugins.which-key'
require 'plugins.treesitter'
require 'plugins.org'
require 'plugins.autocomplete'
require 'plugins.autoformat'
require 'plugins.gitsigns'
-- require 'plugins.indent_line'
require 'plugins.lint'
require 'plugins.render-markdown'
require 'plugins.run-file'
require 'plugins.todo-comments'
require 'plugins.mason'
require 'plugins.debug'
-- require 'plugins.motion-capture'

require 'config.lsp'

if vim.g.neovide then
  vim.g.neovide_scale_factor = 1.0

  vim.keymap.set('n', '<D-=>', function()
    vim.g.neovide_scale_factor = vim.g.neovide_scale_factor + 0.1
  end)

  vim.keymap.set('n', '<D-->', function()
    vim.g.neovide_scale_factor = vim.g.neovide_scale_factor - 0.1
  end)

  vim.keymap.set('n', '<D-0>', function()
    vim.g.neovide_scale_factor = 1.0
  end)
end

vim.cmd [[colorscheme doom-one-soft]]

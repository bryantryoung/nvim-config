vim.g.mapleader = ' '
vim.g.maplocalleader = ' '
vim.g.have_nerd_font = false

require 'config.keymaps'
require 'config.options'
require 'config.autocmds'
require 'packages'

require 'plugins.vim-sleuth'
require 'plugins.tokyo-night'
require 'plugins.mini'
require 'plugins.snacks'
require 'plugins.which-key'
require 'plugins.treesitter'
-- require 'plugins.neorg'
require 'plugins.autocomplete'
require 'plugins.autoformat'
require 'plugins.gitsigns'
require 'plugins.indent_line'
require 'plugins.lint'
require 'plugins.render-markdown'
require 'plugins.rose-pine'
require 'plugins.run-file'
require 'plugins.todo-comments'
require 'plugins.lsp'
require 'plugins.mason'
require 'plugins.debug'
-- require 'plugins.motion-capture'

require 'config.lsp'

vim.cmd [[colorscheme tokyonight-night]]

vim.g.mapleader = ' '
vim.g.maplocalleader = ' '

vim.g.have_nerd_font = false
vim.opt.tabstop = 2     -- Number of spaces that a <Tab> in the file counts for
vim.opt.shiftwidth = 2  -- Number of spaces to use for each step of (auto)indent
vim.opt.softtabstop = 2 -- Number of spaces that a <Tab> counts for while performing editing operations

vim.opt.expandtab = true
vim.diagnostic.config {
  virtual_text = true,
  signs = true,
  underline = true,
  update_in_insert = false,
  severity_sort = true,
}

require 'config.keymaps'
require 'config.options'
require 'config.autocmds'

local lazypath = vim.fn.stdpath 'data' .. '/lazy/lazy.nvim'
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  local lazyrepo = 'https://github.com/folke/lazy.nvim.git'
  local out = vim.fn.system { 'git', 'clone', '--filter=blob:none', '--branch=stable', lazyrepo, lazypath }
  if vim.v.shell_error ~= 0 then
    error('Error cloning lazy.nvim:\n' .. out)
  end
end ---@diagnostic disable-next-line: undefined-field
vim.opt.rtp:prepend(lazypath)

require('lazy').setup({
  'tpope/vim-sleuth',
  -- require 'kickstart.plugins.indent_line',
  require 'kickstart.plugins.autopairs',
  require 'kickstart.plugins.gitsigns',
  { import = 'plugins' },
}, {
  ui = {
    icons = vim.g.have_nerd_font and {} or {
      cmd = '⌘',
      config = '🛠',
      event = '📅',
      ft = '📂',
      init = '⚙',
      keys = '🗝',
      plugin = '🔌',
      runtime = '💻',
      require = '🌙',
      source = '📄',
      start = '🚀',
      task = '📌',
      lazy = '💤 ',
    },
  },
})

vim.lsp.config('racket_langserver', {
  cmd = { 'racket', '-l', 'racket-langserver' },
  filetypes = { 'racket' },
  root_markers = { 'info.rkt', '.git' },
})

vim.lsp.enable 'racket_langserver'

vim.cmd [[colorscheme vague]]

-- local nvim_bg = '#E1E2E7'
--
-- local function set_term_bg()
--   io.write(string.format('\027]11;%s\007', nvim_bg))
--   io.flush()
-- end
--
-- local function reset_term_bg()
--   io.write '\027]111\007'
--   io.flush()
-- end
--
-- local grp = vim.api.nvim_create_augroup('TermBgSync', { clear = true })
--
-- vim.api.nvim_create_autocmd('VimEnter', {
--   group = grp,
--   callback = function()
--     vim.defer_fn(set_term_bg, 100)
--   end,
-- })
--
-- vim.api.nvim_create_autocmd('VimLeave', { group = grp, callback = reset_term_bg })
-- vim.api.nvim_create_autocmd('VimSuspend', { group = grp, callback = reset_term_bg })
-- vim.api.nvim_create_autocmd('VimResume', { group = grp, callback = set_term_bg })
-- The line beneath this is called `modeline`. See `:help modeline`
-- vim: ts=2 sts=2 sw=2 et

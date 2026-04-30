local nvim_set_map = vim.api.nvim_set_keymap
local map = vim.keymap.set

-- Remap 'jk' to Escape in insert mode
nvim_set_map('i', 'jk', '<Esc>', { noremap = true, silent = true })
-- Remap '<C-n>' to Escape in insert mode
nvim_set_map('i', '<C-n>', '<Esc>', { noremap = true, silent = true })

-- Clear highlights on search when pressing <Esc> in normal mode
map('n', '<Esc>', '<cmd>nohlsearch<CR>')

-- Diagnostic keymaps
map('n', '<leader>q', vim.diagnostic.setloclist, { desc = 'Open diagnostic [Q]uickfix list' })
map('n', 'gl', vim.diagnostic.open_float)

map('t', '<Esc><Esc>', function()
  vim.api.nvim_feedkeys(vim.api.nvim_replace_termcodes('<C-\\><C-n>', true, false, true), 'n', false)
end, { desc = 'Exit terminal mode' })

map('n', '<C-h>', '<C-w><C-h>', { desc = 'Move focus to the left window' })
map('n', '<C-l>', '<C-w><C-l>', { desc = 'Move focus to the right window' })
map('n', '<C-j>', '<C-w><C-j>', { desc = 'Move focus to the lower window' })
map('n', '<C-k>', '<C-w><C-k>', { desc = 'Move focus to the upper window' })

-- Open new tab with telescope
map('n', '<leader>tn', function()
  vim.cmd.tabnew()
  require('telescope.builtin').find_files { cwd = vim.fn.getcwd() }
end, { desc = 'New tab + find files at root' })

map('n', '<leader>tx', '<cmd>tabclose<cr>', { desc = 'Close current tab' })

map('n', '<leader>rc', function()
  local modules = {
    'custom.floating-term',
  }

  for _, module_name in ipairs(modules) do
    package.loaded[module_name] = nil
  end

  require('custom.floating-term').setup {
    width = 80,
    height = 20,
  }

  vim.notify 'Reloaded custom plugins'
end, { desc = 'Reload custom plugins' })

map('n', '<leader>ni', '<cmd>Neorg index<CR>', { desc = 'Neorg index' })
map('n', '<leader>nw', '<cmd>Neorg workspace notes<CR>', { desc = 'Neorg workspace' })
map('n', '<leader>nr', '<cmd>Neorg return<CR>', { desc = 'Neorg return' })

-- Open Oil at project root
map('n', '<leader>er', function()
  local root = vim.fn.getcwd() -- project root (cwd)
  require('oil').open(root)
end, { desc = 'Oil: open at project root' })

-- Open Oil at current file directory
map('n', '<leader>ef', function()
  local dir = vim.fn.expand '%:p:h'
  require('oil').open(dir)
end, { desc = 'Oil: open at file dir' })

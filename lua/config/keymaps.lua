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

-- Exit terminal mode in the builtin terminal with a shortcut that is a bit easier
-- for people to discover. Otherwise, you normally need to press <C-\><C-n>, which
-- is not what someone will guess without a bit more experience.
map('t', '<Esc><Esc>', '<C-\\><C-n>', { desc = 'Exit terminal mode' })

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

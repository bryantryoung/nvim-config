local nvim_set_map = vim.api.nvim_set_keymap
local map = vim.keymap.set

map({ 'n', 'i', 'v' }, '<C-s>', '<Esc>:w<CR>', { desc = 'Save file' })
nvim_set_map('i', 'jk', '<Esc>', { noremap = true, silent = true })
nvim_set_map('i', '<C-n>', '<Esc>', { noremap = true, silent = true })

map('n', '<Esc>', '<cmd>nohlsearch<CR>')

map('n', '<leader>q', vim.diagnostic.setloclist, { desc = 'Open diagnostic [Q]uickfix list' })
map('n', 'gl', vim.diagnostic.open_float)

map('t', '<Esc><Esc>', function()
  vim.api.nvim_feedkeys(vim.api.nvim_replace_termcodes('<C-\\><C-n>', true, false, true), 'n', false)
end, { desc = 'Exit terminal mode' })

map('n', '<C-h>', '<C-w><C-h>', { desc = 'Move focus to the left window' })
map('n', '<C-l>', '<C-w><C-l>', { desc = 'Move focus to the right window' })
map('n', '<C-j>', '<C-w><C-j>', { desc = 'Move focus to the lower window' })
map('n', '<C-k>', '<C-w><C-k>', { desc = 'Move focus to the upper window' })

-- Move between windows from terminal mode (like the normal-mode mappings above)
map('t', '<C-h>', '<C-\\><C-n><C-w>h', { desc = 'Move focus to the left window' })
map('t', '<C-l>', '<C-\\><C-n><C-w>l', { desc = 'Move focus to the right window' })
map('t', '<C-j>', '<C-\\><C-n><C-w>j', { desc = 'Move focus to the lower window' })
map('t', '<C-k>', '<C-\\><C-n><C-w>k', { desc = 'Move focus to the upper window' })

map('n', '<leader>tn', function()
  vim.cmd.tabnew()
  require('snacks').picker.files()
end, { desc = 'New tab + find files at root' })

map('n', '<leader>tx', '<cmd>tabclose<cr>', { desc = 'Close current tab' })

map('n', '<leader>ts', '<cmd>vsplit<cr>', { desc = 'Vertical split' })

map('n', '<leader>k', '<cmd>help!<cr>', { desc = 'Help!' })

map('n', '<leader>e', '<cmd>Ex<cr>', { desc = 'Explore current dir' })

-- Clear quickfix list
map('n', '<leader>cq', function()
  vim.fn.setqflist({}, 'r', { items = {} })
  vim.cmd.cclose()
end, {
  desc = 'Clear quickfix list',
})

-- Support scaling in neovide
if vim.g.neovide then
  vim.keymap.set({ 'n', 'v' }, '<C-+>', ':lua vim.g.neovide_scale_factor = vim.g.neovide_scale_factor + 0.1<CR>')
  vim.keymap.set({ 'n', 'v' }, '<C-->', ':lua vim.g.neovide_scale_factor = vim.g.neovide_scale_factor - 0.1<CR>')
  vim.keymap.set({ 'n', 'v' }, '<C-0>', ':lua vim.g.neovide_scale_factor = 1<CR>')
end

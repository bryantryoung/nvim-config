-- Highlight when yanking (copying) text
vim.api.nvim_create_autocmd('TextYankPost', {
  desc = 'Highlight when yanking (copying) text',
  group = vim.api.nvim_create_augroup('kickstart-highlight-yank', { clear = true }),
  callback = function()
    vim.highlight.on_yank()
  end,
})

local function remove_qf_item()
  local qf = vim.fn.getqflist {
    items = 0,
    title = 0,
    context = 0,
  }

  local index = vim.fn.line '.'
  table.remove(qf.items, index)

  vim.fn.setqflist({}, 'r', {
    items = qf.items,
    title = qf.title,
    context = qf.context,
    idx = math.min(index, #qf.items),
  })
end

vim.api.nvim_create_autocmd('FileType', {
  pattern = 'qf',
  callback = function(event)
    vim.keymap.set('n', 'dd', remove_qf_item, {
      buffer = event.buf,
      desc = 'Remove quickfix item',
    })
  end,
})

-- Close help, quickfix and other read-only popup buffers with `q`
vim.api.nvim_create_autocmd('FileType', {
  desc = 'Close read-only popup buffers with q',
  group = vim.api.nvim_create_augroup('close-with-q', { clear = true }),
  pattern = { 'help', 'qf', 'man', 'checkhealth', 'lspinfo', 'notify', 'query', 'git' },
  callback = function(event)
    vim.bo[event.buf].buflisted = false
    vim.keymap.set('n', 'q', '<cmd>close<cr>', {
      buffer = event.buf,
      silent = true,
      nowait = true,
      desc = 'Close window',
    })
  end,
})

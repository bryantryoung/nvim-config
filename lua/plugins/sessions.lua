-- Workspaces: named sessions stored in stdpath('data')/session
local sessions = require 'mini.sessions'

sessions.setup {
  autoread = false, -- pick a workspace explicitly instead of restoring on startup
  autowrite = true, -- save the current workspace when leaving Neovim or switching
  verbose = { read = false, write = true, delete = true },
}

-- Default a new workspace's name to the current folder's name
local function default_name()
  local current = vim.v.this_session
  if current ~= '' then
    return vim.fn.fnamemodify(current, ':t')
  end
  return vim.fn.fnamemodify(vim.fn.getcwd(), ':t')
end

vim.keymap.set('n', '<leader>ws', function()
  vim.ui.input({ prompt = 'Save workspace as: ', default = default_name() }, function(name)
    if name and name ~= '' then
      sessions.write(name)
    end
  end)
end, { desc = '[W]orkspace [S]ave' })

vim.keymap.set('n', '<leader>wo', function()
  sessions.select 'read'
end, { desc = '[W]orkspace [O]pen' })

vim.keymap.set('n', '<leader>wd', function()
  sessions.select 'delete'
end, { desc = '[W]orkspace [D]elete' })

vim.keymap.set('n', '<leader>wq', function()
  if vim.v.this_session ~= '' then
    sessions.write()
  end
  local ok, err = pcall(vim.cmd, '%bwipeout')
  if not ok then
    vim.notify('Workspace not closed: ' .. err, vim.log.levels.WARN)
    return
  end
  vim.v.this_session = ''
end, { desc = '[W]orkspace [Q]uit (save and close buffers)' })

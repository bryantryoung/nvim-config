require('snacks').setup {
  -- explorer = { enabled = true },
  picker = { enabled = true },
  image = { enabled = true },
  terminal = { enabled = true },
}

local picker = require 'snacks.picker'

vim.keymap.set({ 'n', 'x' }, '<leader><space>', function()
  picker.smart()
end, { desc = 'Find files (smart)' })
vim.keymap.set('n', '<leader>ff', function()
  picker.files()
end, { desc = 'Find files' })
vim.keymap.set('n', '<leader>fg', function()
  picker.git_files()
end, { desc = 'Find git files' })
vim.keymap.set('n', '<leader>fr', function()
  picker.recent()
end, { desc = 'Find recent files' })
vim.keymap.set('n', '<leader>fc', function()
  picker.files { cwd = vim.fn.stdpath 'config' }
end, { desc = 'Find config files' })
vim.keymap.set('n', '<leader>fp', function()
  picker.projects()
end, { desc = 'Find projects' })
vim.keymap.set({ 'n', 'x' }, '<leader>,', function()
  picker.buffers()
end, { desc = 'Find buffers' })
vim.keymap.set({ 'n', 'x' }, '<leader>fb', function()
  picker.buffers()
end, { desc = 'Find buffers' })
vim.keymap.set({ 'n', 'x' }, '<leader>/', function()
  picker.grep()
end, { desc = 'Grep' })
vim.keymap.set({ 'n', 'x' }, '<leader>sg', function()
  picker.grep()
end, { desc = 'Grep' })
vim.keymap.set({ 'n', 'x' }, '<leader>:', function()
  picker.command_history()
end, { desc = 'Command history' })
vim.keymap.set({ 'n', 'x' }, '<leader>sc', function()
  picker.command_history()
end, { desc = 'Command history' })
vim.keymap.set('n', '<leader>n', function()
  picker.notifications()
end, { desc = 'Notification history' })
-- vim.keymap.set('n', '<leader>e', function() picker.explorer() end, { desc = 'Explorer' })
vim.keymap.set('n', '<leader>gb', function()
  picker.git_branches()
end, { desc = 'Git branches' })
vim.keymap.set('n', '<leader>gl', function()
  picker.git_log()
end, { desc = 'Git log' })
vim.keymap.set('n', '<leader>gL', function()
  picker.git_log_line()
end, { desc = 'Git log (line)' })
vim.keymap.set('n', '<leader>gs', function()
  picker.git_status()
end, { desc = 'Git status' })
vim.keymap.set('n', '<leader>gS', function()
  picker.git_stash()
end, { desc = 'Git stash' })
vim.keymap.set('n', '<leader>gd', function()
  picker.git_diff()
end, { desc = 'Git diff' })
vim.keymap.set('n', '<leader>gf', function()
  picker.git_log_file()
end, { desc = 'Git log (file)' })
vim.keymap.set('n', '<leader>gi', function()
  picker.git_issues()
end, { desc = 'Git issues' })
vim.keymap.set('n', '<leader>gI', function()
  picker.git_issue()
end, { desc = 'Git issue (current)' })
vim.keymap.set('n', '<leader>gp', function()
  picker.git_prs()
end, { desc = 'Git PRs' })
vim.keymap.set('n', '<leader>gP', function()
  picker.git_pr()
end, { desc = 'Git PR (current)' })
vim.keymap.set({ 'n', 'x' }, '<leader>s"', function()
  picker.registers()
end, { desc = 'Search registers' })
vim.keymap.set({ 'n', 'x' }, '<leader>s/', function()
  picker.search_history()
end, { desc = 'Search history' })
vim.keymap.set({ 'n', 'x' }, '<leader>sa', function()
  picker.autocmds()
end, { desc = 'Search autocmds' })
vim.keymap.set({ 'n', 'x' }, '<leader>sb', function()
  picker.lines()
end, { desc = 'Search buffer lines' })
vim.keymap.set({ 'n', 'x' }, '<leader>sB', function()
  picker.grep_buffers()
end, { desc = 'Search open buffers' })
vim.keymap.set({ 'n', 'x' }, '<leader>sC', function()
  picker.commands()
end, { desc = 'Search commands' })
vim.keymap.set({ 'n', 'x' }, '<leader>sd', function()
  picker.diagnostics()
end, { desc = 'Search diagnostics' })
vim.keymap.set({ 'n', 'x' }, '<leader>sD', function()
  picker.diagnostics_buffer()
end, { desc = 'Search buffer diagnostics' })
vim.keymap.set({ 'n', 'x' }, '<leader>sh', function()
  picker.help()
end, { desc = 'Search help' })
vim.keymap.set({ 'n', 'x' }, '<leader>sH', function()
  picker.highlights()
end, { desc = 'Search highlights' })
vim.keymap.set({ 'n', 'x' }, '<leader>si', function()
  picker.icons()
end, { desc = 'Search icons' })
vim.keymap.set({ 'n', 'x' }, '<leader>sj', function()
  picker.jumps()
end, { desc = 'Search jumps' })
vim.keymap.set({ 'n', 'x' }, '<leader>sk', function()
  picker.keymaps()
end, { desc = 'Search keymaps' })
vim.keymap.set({ 'n', 'x' }, '<leader>sl', function()
  picker.loclist()
end, { desc = 'Search location list' })
vim.keymap.set({ 'n', 'x' }, '<leader>sm', function()
  picker.marks()
end, { desc = 'Search marks' })
vim.keymap.set({ 'n', 'x' }, '<leader>sM', function()
  picker.man()
end, { desc = 'Search man pages' })
vim.keymap.set({ 'n', 'x' }, '<leader>sp', function()
  picker.lazy()
end, { desc = 'Search lazy plugins' })
vim.keymap.set({ 'n', 'x' }, '<leader>sq', function()
  picker.quickfix()
end, { desc = 'Search quickfix list' })
vim.keymap.set({ 'n', 'x' }, '<leader>sR', function()
  picker.resume()
end, { desc = 'Resume last picker' })
vim.keymap.set({ 'n', 'x' }, '<leader>su', function()
  picker.undo()
end, { desc = 'Search undo history' })
vim.keymap.set({ 'n', 'x' }, '<leader>uC', function()
  picker.colorschemes()
end, { desc = 'Search colorschemes' })
vim.keymap.set('n', 'gd', function()
  picker.lsp_definitions()
end, { desc = 'Goto definition' })
vim.keymap.set('n', 'gD', function()
  picker.lsp_declarations()
end, { desc = 'Goto declaration' })
vim.keymap.set('n', 'gr', function()
  picker.lsp_references()
end, { desc = 'Goto references' })
vim.keymap.set('n', 'gI', function()
  picker.lsp_implementations()
end, { desc = 'Goto implementation' })
vim.keymap.set('n', 'gy', function()
  picker.lsp_type_definitions()
end, { desc = 'Goto type definition' })
vim.keymap.set('n', '<leader>ss', function()
  picker.lsp_symbols()
end, { desc = 'Search symbols' })
vim.keymap.set('n', '<leader>sS', function()
  picker.lsp_workspace_symbols()
end, { desc = 'Search workspace symbols' })

-- Terminal
local terminal = require 'snacks.terminal'

local function term_id(t)
  local info = vim.b[t.buf].snacks_terminal
  return info and info.id or 0
end

vim.keymap.set('n', '<leader>tt', function()
  terminal.toggle() -- prefix a count (e.g. 2<leader>tt) to toggle terminal #2
end, { desc = 'Toggle terminal' })
vim.keymap.set({ 'n', 't' }, '<c-/>', function()
  terminal.toggle()
end, { desc = 'Toggle terminal' })
vim.keymap.set({ 'n', 't' }, '<c-_>', function() -- what <c-/> sends in some terminals
  terminal.toggle()
end, { desc = 'which_key_ignore' })

vim.keymap.set('n', '<leader>tN', function()
  local max = 0
  for _, t in ipairs(terminal.list()) do
    max = math.max(max, term_id(t))
  end
  terminal.toggle(nil, { count = max + 1 })
end, { desc = 'New terminal' })

vim.keymap.set('n', '<leader>tl', function()
  picker.pick {
    title = 'Terminals',
    format = 'text',
    finder = function()
      local items = {}
      for _, t in ipairs(terminal.list()) do
        local title = vim.b[t.buf].term_title or vim.api.nvim_buf_get_name(t.buf)
        table.insert(items, { text = term_id(t) .. ': ' .. title, buf = t.buf, term = t })
      end
      table.sort(items, function(a, b)
        return a.text < b.text
      end)
      return items
    end,
    confirm = function(p, item)
      p:close()
      if item then
        item.term:show():focus()
      end
    end,
    actions = {
      kill_terminal = function(p, item)
        if item then
          vim.api.nvim_buf_delete(item.buf, { force = true })
          p:find()
        end
      end,
    },
    win = {
      input = { keys = { ['<c-x>'] = { 'kill_terminal', mode = { 'n', 'i' } } } },
      list = { keys = { ['dd'] = 'kill_terminal' } },
    },
  }
end, { desc = 'List terminals' })

vim.keymap.set('n', '<leader>tf', function()
  terminal.toggle(nil, { count = 9, win = { position = 'float' } })
end, { desc = 'Toggle floating terminal' })

vim.keymap.set('n', '<leader>gg', function()
  require('snacks').lazygit()
end, { desc = 'Lazygit' })

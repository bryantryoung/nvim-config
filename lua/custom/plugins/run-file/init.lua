local M = {}

local function open_output_window(lines, opts)
  opts = opts or {}

  local buf = vim.api.nvim_create_buf(false, true)

  vim.api.nvim_buf_set_lines(buf, 0, -1, false, lines)

  vim.bo[buf].bufhidden = 'wipe'
  vim.bo[buf].buftype = 'nofile'
  vim.bo[buf].swapfile = false
  vim.bo[buf].filetype = opts.filetype or 'text'

  local width = math.floor(vim.o.columns * 0.8)
  local height = math.floor(vim.o.lines * 0.6)
  local row = math.floor((vim.o.lines - height) / 2)
  local col = math.floor((vim.o.columns - width) / 2)

  local win = vim.api.nvim_open_win(buf, true, {
    relative = 'editor',
    width = width,
    height = height,
    row = row,
    col = col,
    style = 'minimal',
    border = 'rounded',
    title = opts.title or ' Run Output ',
    title_pos = 'center',
  })

  vim.wo[win].wrap = false
  vim.wo[win].number = false
  vim.wo[win].relativenumber = false
  vim.wo[win].signcolumn = 'no'

  vim.keymap.set('n', 'q', function()
    vim.api.nvim_win_close(win, true)
  end, {
    buffer = buf,
    silent = true,
    desc = 'Close output window',
  })

  vim.keymap.set('n', '<Esc>', function()
    vim.api.nvim_win_close(win, true)
  end, {
    buffer = buf,
    silent = true,
    desc = 'Close output window',
  })
end

local function build_command(file)
  local ext = vim.fn.fnamemodify(file, ':e')

  if ext == 'ts' or ext == 'tsx' then
    if vim.fn.executable 'bun' == 1 then
      return { 'bun', file }
    end

    if vim.fn.executable 'tsx' == 1 then
      return { 'tsx', file }
    end

    return { 'npx', 'tsx', file }
  end

  if ext == 'js' or ext == 'jsx' or ext == 'mjs' or ext == 'cjs' then
    if vim.fn.executable 'bun' == 1 then
      return { 'bun', file }
    end

    return { 'node', file }
  end

  error('Unsupported file type: .' .. ext)
end

function M.run_current_file()
  local file = vim.fn.expand '%:p'

  if file == '' then
    vim.notify('No current file', vim.log.levels.WARN)
    return
  end

  if vim.bo.modified then
    vim.cmd.write()
  end

  local ok, cmd_or_err = pcall(build_command, file)

  if not ok then
    vim.notify(cmd_or_err, vim.log.levels.ERROR)
    return
  end

  local cmd = cmd_or_err

  vim.notify('Running: ' .. table.concat(cmd, ' '), vim.log.levels.INFO)

  vim.system(cmd, {
    text = true,
    cwd = vim.fn.getcwd(),
  }, function(result)
    vim.schedule(function()
      local lines = {}

      table.insert(lines, '$ ' .. table.concat(cmd, ' '))
      table.insert(lines, '')

      if result.stdout and result.stdout ~= '' then
        vim.list_extend(lines, vim.split(result.stdout, '\n', { plain = true }))
      end

      if result.stderr and result.stderr ~= '' then
        if #lines > 0 then
          table.insert(lines, '')
        end

        table.insert(lines, 'stderr:')
        vim.list_extend(lines, vim.split(result.stderr, '\n', { plain = true }))
      end

      if result.code ~= 0 then
        table.insert(lines, '')
        table.insert(lines, 'Exited with code: ' .. result.code)
      end

      if #lines <= 2 then
        table.insert(lines, 'No output')
      end

      open_output_window(lines, {
        title = ' Run Output ',
        filetype = 'text',
      })
    end)
  end)
end

function M.setup(opts)
  opts = opts or {}

  local keymap = opts.keymap or '<leader>rr'

  vim.keymap.set('n', keymap, M.run_current_file, {
    desc = 'Run current JS/TS file',
  })
end

return M

local themes = { 'photon', 'antiphoton', 'photon-rose-gold' }
local group = vim.api.nvim_create_augroup('photon', { clear = true })

-- photon sets 'background' too late for Neovim's default groups, so set it first.
vim.api.nvim_create_autocmd('ColorSchemePre', {
  group = group,
  pattern = themes,
  callback = function(ev)
    vim.g.colors_name = nil -- stop the option change reloading the old theme
    vim.o.background = ev.match == 'antiphoton' and 'light' or 'dark'
  end,
})

vim.api.nvim_create_autocmd('ColorScheme', {
  group = group,
  pattern = themes,
  callback = function(ev)
    -- Groups photon predates
    if ev.match ~= 'photon-rose-gold' then -- which sets its own
      vim.api.nvim_set_hl(0, '@variable', { link = 'Identifier' })
    end
    vim.api.nvim_set_hl(0, 'NormalFloat', { link = 'Pmenu' })
    vim.api.nvim_set_hl(0, 'WinSeparator', { link = 'VertSplit' })

    -- photon gives syntax groups the editor background, which shows as blocks
    -- in floats and on the cursor line. Let them use the window's background.
    local normal_bg = vim.api.nvim_get_hl(0, { name = 'Normal' }).bg
    for name, hl in pairs(vim.api.nvim_get_hl(0, {})) do
      if name ~= 'Normal' and not vim.startswith(name, '@') and not hl.link and hl.bg == normal_bg then
        hl.bg, hl.ctermbg = nil, nil
        vim.api.nvim_set_hl(0, name, hl)
      end
    end

    -- Smoke gray instead of photon's flat dark grays: every shade moves up a
    -- little and picks up a faint cool tint, keeping the same steps between them.
    if ev.match ~= 'antiphoton' then
      local smoke = {
        [0x1c1c1c] = 0x2b2c30, -- ColorColumn, Folded
        [0x262626] = 0x34353a, -- editor background
        [0x303030] = 0x3e3f44, -- cursor line, inactive status line, splits
        [0x3a3a3a] = 0x48494f, -- floats, menus, selection
        [0x444444] = 0x52535a, -- NonText
        [0x626262] = 0x74757b, -- comments, line numbers
        [0x767676] = 0x86878c, -- keywords, preprocessor, Special: kept brighter than comments
      }
      for name, hl in pairs(vim.api.nvim_get_hl(0, {})) do
        if not hl.link then
          local changed = false
          for _, key in ipairs { 'fg', 'bg', 'sp' } do
            if hl[key] and smoke[hl[key]] then
              hl[key], changed = smoke[hl[key]], true
            end
          end
          if changed then
            vim.api.nvim_set_hl(0, name, hl)
          end
        end
      end
    end

    -- Float titles link to Title, which has no background of its own
    vim.api.nvim_set_hl(0, 'FloatTitle', {
      fg = vim.api.nvim_get_hl(0, { name = 'Title' }).fg,
      bg = vim.api.nvim_get_hl(0, { name = 'Pmenu' }).bg,
      bold = true,
    })

    -- Picker: the selected row defaults to Visual and paths to NonText, which
    -- are nearly the same colour as the float background.
    local selected = { bg = ev.match == 'antiphoton' and '#d0d0d0' or '#5e5f66' }
    vim.api.nvim_set_hl(0, 'SnacksPickerListCursorLine', selected)
    vim.api.nvim_set_hl(0, 'SnacksPickerPreviewCursorLine', selected)
    vim.api.nvim_set_hl(0, 'SnacksPickerDir', { link = 'Special' })
    vim.api.nvim_set_hl(0, 'SnacksPickerTotals', { link = 'Special' })
    if ev.match ~= 'antiphoton' then
      require('config.org-colors').apply()
    end
  end,
})

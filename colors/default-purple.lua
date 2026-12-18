-- default-purple: Neovim's default dark theme with teal and green swapped for purples,
-- a softer white, and light gray in place of light blue
vim.g.colors_name = nil -- stop the option change reloading the old theme
vim.o.background = 'dark'
vim.cmd.runtime 'colors/default.vim'

local swaps = {
  NvimLightCyan = '#af87d7', -- teal: photon's purple
  NvimLightGreen = '#bdb6de', -- green: muted purple
  NvimLightGrey2 = '#d1d4e3', -- white: main text
  NvimLightBlue = '#b4b6bd', -- light blue: light gray
  -- Backgrounds in diffs
  NvimDarkCyan = '#5a4575',
  NvimDarkGreen = '#3b3650',
}

local by_color = {}
for name, hex in pairs(swaps) do
  by_color[vim.api.nvim_get_color_by_name(name)] = hex
end

for name, spec in pairs(vim.api.nvim_get_hl(0, {})) do
  local changed = false
  for _, key in ipairs { 'fg', 'bg', 'sp' } do
    if by_color[spec[key]] then
      spec[key] = by_color[spec[key]]
      changed = true
    end
  end
  if changed and not spec.link then
    spec.default = nil
    vim.api.nvim_set_hl(0, name, spec)
  end
end

-- Org headline colors shared with nord and photon
require('config.org-colors').apply()

vim.g.colors_name = 'default-purple'

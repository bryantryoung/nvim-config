-- photon-rose-gold: photon with nord's split of syntax colors, in muted purples with rose and gold.
--   dark purple   functions and type names   (nord: cyan / teal)
--   rose          keywords, builtin types, operators, preprocessor (nord: blue)
--   gold          strings, numbers, other literals (nord: green / purple)
--   white         variables, parameters, fields
-- Shared fixes for photon (floats, picker, smoke gray, org colors) are in plugins/photon.lua.
vim.cmd.runtime 'colors/photon.vim'

local purple = '#af87d7' -- photon's purple
local rose = '#d08c9c' -- dusty rose
local gold = '#d8c79a' -- pale gold
local white = '#c6c6c6' -- photon's text

local hi = function(name, spec)
  vim.api.nvim_set_hl(0, name, spec)
end

hi('Function', { fg = purple })
hi('Type', { fg = purple })
hi('Statement', { fg = rose })
hi('PreProc', { fg = rose })
hi('Operator', { fg = rose })
hi('Constant', { fg = gold }) -- String, Number, Boolean, Character link here
hi('Identifier', { fg = white })

local links = {
  -- Keywords (photon points these at Type)
  StorageClass = 'Statement',
  Structure = 'Statement',
  Typedef = 'Statement',
  ['@keyword'] = 'Statement',
  ['@type.builtin'] = 'Statement', -- int, char, void: nord colors these as keywords
  ['@constant.builtin'] = 'Constant',
  ['@string.escape'] = 'Function', -- \n stands out inside a string
  -- Functions and types
  ['@function'] = 'Function',
  ['@function.call'] = 'Function',
  ['@function.builtin'] = 'Function',
  ['@function.method'] = 'Function',
  ['@function.method.call'] = 'Function',
  ['@constructor'] = 'Function',
  ['@type'] = 'Type',
  ['@type.definition'] = 'Type',
  ['@lsp.type.function'] = 'Function',
  ['@lsp.type.method'] = 'Function',
  ['@lsp.type.macro'] = 'PreProc',
  ['@lsp.type.enumMember'] = 'Constant',
  -- Names
  ['@variable'] = 'Identifier',
  ['@variable.parameter'] = 'Identifier',
  ['@variable.member'] = 'Identifier',
  ['@property'] = 'Identifier',
  ['@module'] = 'Identifier',
  ['@module.builtin'] = 'Identifier',
  ['@lsp.type.variable'] = 'Identifier',
  ['@lsp.type.parameter'] = 'Identifier',
  ['@lsp.type.property'] = 'Identifier',
  ['@lsp.type.namespace'] = 'Identifier',
}
for _, kind in ipairs { 'type', 'class', 'struct', 'enum', 'interface', 'typeParameter' } do
  links['@lsp.type.' .. kind] = 'Type'
end
for from, to in pairs(links) do
  hi(from, { link = to })
end

vim.g.colors_name = 'photon-rose-gold'

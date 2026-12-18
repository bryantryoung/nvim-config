-- doom-one-soft: doom-one's palette with less saturated, slightly dimmer accents,
-- and bold kept only for headings, titles and explicit bold text.
-- doom-one's settings (lua/plugins/doom-one.lua) apply here too.
vim.cmd 'hi clear'
if vim.fn.exists 'syntax_on' == 1 then
  vim.cmd 'syntax reset'
end
package.loaded['doom-one'] = nil
require('doom-one').set_colorscheme()
require('config.org-colors').apply() -- softened below with everything else

-- How much to soften: chroma keeps 70%, lightness keeps 95%
local CHROMA, LIGHTNESS = 0.85, 0.97

-- sRGB <-> OKLab, so colours lose saturation without shifting hue
local function to_linear(c)
  c = c / 255
  return c <= 0.04045 and c / 12.92 or ((c + 0.055) / 1.055) ^ 2.4
end
local function to_srgb(c)
  c = c <= 0.0031308 and c * 12.92 or 1.055 * c ^ (1 / 2.4) - 0.055
  return math.max(0, math.min(255, math.floor(c * 255 + 0.5)))
end
local function cbrt(x)
  return x < 0 and -((-x) ^ (1 / 3)) or x ^ (1 / 3)
end

local function soften(rgb)
  local r = to_linear(bit.rshift(rgb, 16))
  local g = to_linear(bit.band(bit.rshift(rgb, 8), 0xff))
  local b = to_linear(bit.band(rgb, 0xff))
  local l = cbrt(0.4122214708 * r + 0.5363325363 * g + 0.0514459929 * b)
  local m = cbrt(0.2119034982 * r + 0.6806995451 * g + 0.1073969566 * b)
  local s = cbrt(0.0883024619 * r + 0.2817188376 * g + 0.6299787005 * b)
  local L = 0.2104542553 * l + 0.7936177850 * m - 0.0040720468 * s
  local A = 1.9779984951 * l - 2.4285922050 * m + 0.4505937099 * s
  local B = 0.0259040371 * l + 0.7827717662 * m - 0.8086757660 * s
  if math.sqrt(A * A + B * B) < 0.03 then
    return rgb -- greys and backgrounds stay as they are
  end
  L, A, B = L * LIGHTNESS, A * CHROMA, B * CHROMA
  l = (L + 0.3963377774 * A + 0.2158037573 * B) ^ 3
  m = (L - 0.1055613458 * A - 0.0638541728 * B) ^ 3
  s = (L - 0.0894841775 * A - 1.2914855480 * B) ^ 3
  r = to_srgb(4.0767416621 * l - 3.3077115913 * m + 0.2309699292 * s)
  g = to_srgb(-1.2684380046 * l + 2.6097574011 * m - 0.3413193965 * s)
  b = to_srgb(-0.0041960771 * l - 0.7034186147 * m + 1.7076549327 * s)
  return r * 0x10000 + g * 0x100 + b
end

-- Groups that keep bold: headings, titles and text marked bold
local function keeps_bold(name)
  return name == 'Title'
    or name == 'Bold'
    or name:find 'Bold$'
    or name:find '^OrgHeadline'
    or name:find '^markdownH'
    or name:find '^@markup%.heading'
    or name == '@markup.strong'
end

for name, hl in pairs(vim.api.nvim_get_hl(0, {})) do
  if not hl.link then
    for _, key in ipairs { 'fg', 'bg', 'sp' } do
      if hl[key] then
        hl[key] = soften(hl[key])
      end
    end
    if hl.bold and not keeps_bold(name) then
      hl.bold = nil
    end
    vim.api.nvim_set_hl(0, name, hl)
  end
end

for i = 0, 15 do
  local key = 'terminal_color_' .. i
  if vim.g[key] then
    vim.g[key] = string.format('#%06x', soften(tonumber(vim.g[key]:sub(2), 16)))
  end
end

vim.g.colors_name = 'doom-one-soft'

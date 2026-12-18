-- org.nvim headline colours shared by the nord, doom-one, doom-one-soft, photon and default-purple configs.
-- They follow Doom Emacs' outline-1..8 faces. Each theme applies them
-- only while it is active; any other theme keeps org.nvim's own defaults.
local M = {}

local function lighten(hex, amount)
  local out = {}
  for i = 1, 3 do
    local c = tonumber(hex:sub(2 * i, 2 * i + 1), 16)
    out[i] = math.floor(c + (255 - c) * amount + 0.5)
  end
  return string.format('#%02x%02x%02x', out[1], out[2], out[3])
end

local blue, magenta, violet = '#51afef', '#c678dd', '#a9a1e1'

--- { OrgHeadlineLevel1 = { fg = ..., bold = true }, ... }
M.highlights = {}
for level, fg in ipairs {
  blue,
  magenta,
  violet,
  lighten(blue, 0.25),
  lighten(magenta, 0.25),
  lighten(blue, 0.5),
  lighten(magenta, 0.5),
  lighten(blue, 0.8),
} do
  M.highlights['OrgHeadlineLevel' .. level] = { fg = fg, bold = true }
end

--- For a theme's `on_highlights(highlights, colors)` hook.
function M.extend(highlights)
  for name, spec in pairs(M.highlights) do
    highlights[name] = vim.deepcopy(spec)
  end
end

--- Set the groups directly, for themes without a highlights hook.
function M.apply()
  for name, spec in pairs(M.highlights) do
    vim.api.nvim_set_hl(0, name, spec)
  end
end

return M

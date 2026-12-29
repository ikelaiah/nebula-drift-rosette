-- Exercise the optional theme without installing Lualine.
local path = vim.api.nvim_get_runtime_file('lua/lualine/themes/nebula_drift_rosette.lua', false)[1]
assert(path, 'Missing Lualine theme on runtimepath')
local theme = dofile(path)
local function colour(group, field)
  return string.format('#%06x', vim.api.nvim_get_hl(0, { name = group, link = false })[field])
end
local background = vim.api.nvim_get_hl(0, {name='Normal'}).bg
  and colour('Normal', 'bg') or colour('Cursor', 'fg')
for mode, group in pairs({
  normal = 'Identifier', insert = 'Type', visual = 'Function', replace = 'Keyword',
  command = 'Number', terminal = 'Symbol', inactive = 'LineNr',
}) do
  assert(theme[mode].a.bg == colour(group, 'fg'), mode)
  assert(theme[mode].a.fg == background, mode)
  assert(theme[mode].c.bg == colour('StatusLine', 'bg'), mode)
end

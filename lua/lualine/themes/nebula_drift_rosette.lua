-- Lualine loads this file again on ColorScheme. Read the current variant.
local function colour(group, field)
  local value = vim.api.nvim_get_hl(0, { name = group, link = false })[field]
  if value then return string.format('#%06x', value) end
  return field == 'fg' and 'fg' or 'bg'
end

local text = colour('Normal', 'fg')
local background = colour('Normal', 'bg')
local panel = colour('StatusLine', 'bg')
local function mode(group)
  local accent = colour(group, 'fg')
  return {
    a = { fg = background, bg = accent, gui = 'bold' },
    b = { fg = accent, bg = background },
    c = { fg = text, bg = panel },
  }
end

return {
  normal = mode('Identifier'),
  insert = mode('Type'),
  visual = mode('Function'),
  replace = mode('Keyword'),
  command = mode('Number'),
  terminal = mode('Symbol'),
  inactive = mode('LineNr'),
}

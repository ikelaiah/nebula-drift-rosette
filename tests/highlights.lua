-- Check resolved text colours, including linked groups, on the same surfaces.
vim.opt.rtp:prepend('.')
vim.o.termguicolors = true
local rosette = vim.fn.filereadable('colors/nebula_drift_rosette.vim') == 1
local function luminance(rgb)
  local function linear(shift)
    local c = bit.band(bit.rshift(rgb, shift), 255) / 255
    if c <= 0.04045 then return c / 12.92 end
    return ((c + 0.055) / 1.055) ^ 2.4
  end
  return 0.2126 * linear(16) + 0.7152 * linear(8) + 0.0722 * linear(0)
end

local groups = {
  'Normal', 'Comment', 'Keyword', 'Function', 'Identifier', 'Type', 'String',
  'Number', 'DiagnosticError', 'DiagnosticWarn', 'DiagnosticInfo', 'DiagnosticHint',
  'Pmenu', 'PmenuSel', 'Visual', 'NormalFloat', 'StatusLine',
}
for _, mode in ipairs({'dark', 'light'}) do
  if rosette then
    vim.o.background = mode
    vim.cmd.colorscheme('nebula_drift_rosette')
  else
    vim.g.nebula_drift_omega_style = mode
    vim.cmd.colorscheme('nebula-drift-omega')
  end
  assert(vim.o.background == mode)
  local base = assert(vim.api.nvim_get_hl(0, {name='Normal', link=false}).bg)
  for _, name in ipairs(groups) do
    local hl = vim.api.nvim_get_hl(0, {name=name, link=false})
    local fg = luminance(assert(hl.fg, name .. ' missing foreground'))
    local bg = luminance(hl.bg or base)
    local ratio = (math.max(fg, bg) + 0.05) / (math.min(fg, bg) + 0.05)
    assert(ratio >= 4.5, ('%s %s contrast %.3f:1'):format(mode, name, ratio))
  end
  print(mode .. ': ' .. #groups .. ' shared highlight checks passed')
end

-- Run real servers only against self-contained files in a temporary directory.
vim.opt.rtp:prepend('.')
vim.diagnostic.config({virtual_text = true})
local root = vim.fn.tempname()
vim.fn.mkdir(root, 'p')
local cases = {
  {cmd={'clangd', '--background-index=false', '--clang-tidy=false'}, ft='cpp',
    file='star.cpp', text='int orbit(int n) { return n + 1; }'},
  {cmd={'pyright-langserver', '--stdio'}, ft='python',
    file='star.py', text='distance: int = "nebula"'},
  {cmd={'rust-analyzer'}, ft='rust',
    file='star.rs', text='pub fn orbit(n: i32) -> i32 { n + 1 }'},
}

local function check(case)
  local path = root .. '/' .. case.file
  vim.fn.writefile({case.text}, path)
  vim.cmd('edit ' .. vim.fn.fnameescape(path))
  vim.bo.filetype = case.ft
  local buf = vim.api.nvim_get_current_buf()
  local name = case.cmd[1]
  assert(vim.fn.executable(name) == 1, 'Missing ' .. name)
  local id = assert(vim.lsp.start({
    name=name, cmd=case.cmd, root_dir=root, cmd_cwd=root,
    settings = case.ft == "python" and {python={analysis={typeCheckingMode="basic",diagnosticMode="openFilesOnly"}}} or nil,
    init_options=case.ft == 'rust' and {detachedFiles={path}, checkOnSave=false} or nil,
  }))
  local last
  for _, style in ipairs({'dark', 'light'}) do
    vim.o.background = style
    vim.cmd.colorscheme('nebula_drift_rosette')
    local group, target
    if case.ft == 'python' then
      assert(vim.wait(20000, function()
        local errors = vim.diagnostic.get(buf, {severity=vim.diagnostic.severity.ERROR})
        return vim.tbl_contains(errors, function(d)
          return d.lnum == 0 and d.source == 'Pyright' and d.message:find('int')
        end, {predicate=true})
      end, 50), 'Pyright type error missing: ' .. vim.inspect(vim.diagnostic.get(buf)))
      group, target = 'DiagnosticVirtualTextError', 'DiagnosticError'
    else
      local col = case.text:find('orbit', 1, true) - 1
      assert(vim.wait(20000, function()
        local tokens = vim.lsp.semantic_tokens.get_at_pos(buf, 0, col) or {}
        return vim.tbl_contains(tokens, function(t)
          return t.client_id == id and t.type == 'function' and t.start_col == col
        end, {predicate=true})
      end, 50), name .. ' missing function token')
      group, target = '@lsp.type.function', 'Function'
    end
    local function fg(g)
      return vim.api.nvim_get_hl(0, {name=g,link=false}).fg
    end
    assert(fg(group) and fg(group) == fg(target) and fg(group) ~= last, name .. ': ' .. style)
    last = fg(group)
  end
  vim.lsp.stop_client(id)
  print(name .. ' passed both palettes')
end

local ok, err = pcall(function()
  for _, case in ipairs(cases) do check(case) end
end)
vim.lsp.stop_client(vim.lsp.get_clients(), true)
vim.fn.delete(root, 'rf')
assert(ok, err)

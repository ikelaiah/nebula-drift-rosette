" Run from the repository root with a clean editor configuration.
set runtimepath^=.
set nomore
if !has('nvim')
  set t_Co=256
endif

try
  let s:docs = readfile('README.md')
  call assert_equal(-1, match(s:docs, 'ikelaiah/nebula-drift-rosette\.vim'))
  call assert_true(index(s:docs, 'colorscheme nebula_drift_rosette') >= 0)
  syntax on
  set background=light
  colorscheme nebula_drift_rosette
  call assert_equal('light', &background, 'explicit light startup')
  let s:reports = {}
  for s:mode in ['dark', 'light']
    let s:bg = s:mode ==# 'light' ? '#faf7f5' : '#0d0918'
    for s:name in ['nebula_drift_rosette', 'nebula-drift-rosette']
      execute 'set background=' . s:mode
      execute 'colorscheme ' . s:name
      call assert_equal('nebula_drift_rosette', g:colors_name)
      call assert_equal(s:mode, &background)
      call assert_equal(s:bg, tolower(synIDattr(hlID('Normal'), 'bg#', 'gui')))
    endfor

    if s:mode ==# 'light'
      let s:expected = [
            \ ['Comment', '756580', '60'], ['LineNr', '6d5e79', '60'],
            \ ['Keyword', 'a52535', '124'], ['TabLine', '6d5e79', '60'],
            \ ['TabLineSel', '271930', '234'], ['Function', '7742a0', '90'],
            \ ['Type', '246b69', '23'], ['Identifier', '285a91', '24'],
            \ ['Symbol', '4356a0', '25']]
    else
      let s:expected = [
            \ ['Comment', '9986bc', '139'], ['LineNr', '907da6', '103'],
            \ ['Keyword', 'e05252', '203'], ['TabLine', '907da6', '103'],
            \ ['TabLineSel', 'f4f0e8', '231'], ['Function', 'a06dc8', '135'],
            \ ['Type', '4a9090', '72'], ['Identifier', '8ab4e8', '117'],
            \ ['Symbol', '5b8fd4', '111']]
    endif
    for [s:group, s:rgb, s:index] in s:expected
      let s:id = hlID(s:group)
      call assert_equal('#' . s:rgb, tolower(synIDattr(s:id, 'fg#', 'gui')), s:group)
      call assert_equal(s:index, synIDattr(s:id, 'fg', 'cterm'), s:group)
    endfor
    call assert_equal(s:mode ==# 'dark' ? '232' : '255', synIDattr(hlID('TabLineFill'), 'bg', 'cterm'))
    if has('nvim')
      luafile tests/lualine.lua
      for s:item in ['CmpItemAbbr', 'CmpItemMenu', 'CmpItemKind', 'TelescopeMatching', 'BlinkCmpLabel', 'BlinkCmpLabelMatch']
        let s:item_id = synIDtrans(hlID(s:item))
        for s:backend in ['gui', 'cterm']
          call assert_equal('', synIDattr(s:item_id, 'bg', s:backend), s:item . ' should inherit the row background')
        endfor
      endfor
      for [s:target, s:captures] in items({
            \ 'Identifier': ['@variable', '@variable.parameter', '@lsp.type.variable', '@lsp.type.property'],
            \ 'Function': ['@function.call', '@function.method', '@lsp.type.function', '@lsp.type.method.cpp'],
            \ 'Type': ['@type', '@type.builtin', '@lsp.type.class', '@lsp.type.struct'],
            \ 'Operator': ['@operator', '@lsp.type.operator'],
            \ 'Symbol': ['@symbol'],
            \ 'NormalFloat': ['TelescopeNormal', 'WhichKeyNormal', 'BlinkCmpDoc'],
            \ 'PmenuSel': ['TelescopeSelection', 'BlinkCmpMenuSelection'],
            \ 'RosetteMatch': ['CmpItemAbbrMatch', 'CmpItemAbbrMatchFuzzy', 'TelescopeMatching', 'BlinkCmpLabelMatch'],
            \ 'Visual': ['NeoTreeCursorLine', 'NvimTreeCursorLine'],
            \ 'GitSignsAdd': ['NeoTreeGitAdded', 'NvimTreeGitFileNewHL'],
            \ 'DiagnosticError': ['DiagnosticSignError', 'DiagnosticVirtualTextError'],
            \ 'DiagnosticWarn': ['DiagnosticFloatingWarn'],
            \ 'FloatBorder': ['TelescopeBorder', 'WhichKeyBorder']})
        for s:capture in s:captures
          call assert_equal(hlID(s:target), synIDtrans(hlID(s:capture)), s:capture)
        endfor
      endfor
    endif

    for [s:language, s:target] in items({'dosiniHeader': 'Title', 'dosiniLabel': 'Identifier',
          \ 'dosiniValue': 'String', 'luaFunction': 'Function', 'luaNumber': 'Number', 'luaOperator': 'Operator'})
      call assert_equal(hlID(s:target), synIDtrans(hlID(s:language)), s:language)
    endfor
    for s:hc in [0, 1]
      let g:nebula_drift_rosette_high_contrast = s:hc
      colorscheme nebula_drift_rosette
      let s:variant = s:mode . (s:hc ? '_hc' : '')
      " Inspect actual editor attributes, including each language's overrides.
      let s:colours = {}
      let s:indices = {}
      for s:line in readfile('colors/nebula_drift_rosette.vim')
        let s:group = matchstr(has('nvim') ? trim(s:line) : s:line, "^call s:paint('\\zs\\w\\+")
        if empty(s:group)
          continue
        endif
        let s:id = hlID(s:group)
        let s:colours[s:group] = []
        let s:indices[s:group] = []
        for s:attr in ['fg', 'bg']
          let s:rgb = synIDattr(s:id, s:attr . '#', 'gui')
          let s:index = synIDattr(s:id, s:attr, 'cterm')
          if s:rgb =~# '^#'
            call assert_match('^\d\+$', s:index, s:group)
          endif
          call add(s:colours[s:group], s:rgb)
          call add(s:indices[s:group], s:index)
        endfor
      endfor
      call assert_true(len(s:colours) > 300)
      let s:reports[s:variant] = {"gui": s:colours, "cterm": s:indices}
    endfor
    unlet g:nebula_drift_rosette_high_contrast
    colorscheme nebula_drift_rosette

    let s:files = filter(glob('samples/**/*', 0, 1), 'filereadable(v:val)')
    call assert_false(empty(s:files))
    for s:file in s:files
      execute 'edit ' . fnameescape(s:file)
      call assert_false(empty(&filetype), s:file)
      call assert_true(exists("b:current_syntax"), s:file)
      call synID(line('$'), 1, 1)
    endfor
  endfor
  " Changing the option alone must refresh an already loaded scheme.
  set background=dark
  call assert_equal('#0d0918', tolower(synIDattr(hlID('Normal'), 'bg#', 'gui')))
  set background=light
  call assert_equal('#faf7f5', tolower(synIDattr(hlID('Normal'), 'bg#', 'gui')))
  source tests/options.vim
  source tests/heuristics.vim
  if !empty($ROSETTE_REPORT)
    call writefile([json_encode(s:reports)], $ROSETTE_REPORT)
  endif
catch
  call add(v:errors, v:throwpoint . ': ' . v:exception)
endtry
if !empty(v:errors)
  call writefile(v:errors, '/dev/stderr')
  cquit
endif
qa!

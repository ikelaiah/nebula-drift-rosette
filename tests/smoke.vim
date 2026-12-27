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
  for s:name in ['nebula_drift_rosette', 'nebula-drift-rosette']
    colorscheme default
    set background=light
    execute 'colorscheme ' . s:name
    call assert_equal('nebula_drift_rosette', g:colors_name)
    call assert_equal('dark', &background)
    call assert_equal('#0d0918', tolower(synIDattr(hlID('Normal'), 'bg#', 'gui')))
  endfor

  " Check the actual attributes in both modes, including inherited defaults.
  for [s:group, s:rgb, s:index] in [
        \ ['Comment', '9986bc', '139'], ['LineNr', '89769f', '103'],
        \ ['Keyword', 'e05252', '203'], ['TabLine', '89769f', '103'],
        \ ['TabLineSel', 'f4f0e8', '231'], ['Function', 'a06dc8', '134'],
        \ ['Type', '4a9090', '72'], ['Identifier', '8ab4e8', '117'],
        \ ['Symbol', '5b8fd4', '111']]
    let s:id = hlID(s:group)
    call assert_equal('#' . s:rgb, tolower(synIDattr(s:id, 'fg#', 'gui')), s:group)
    call assert_equal(s:index, synIDattr(s:id, 'fg', 'cterm'), s:group)
  endfor
  call assert_equal('232', synIDattr(hlID('TabLineFill'), 'bg', 'cterm'))
  if has('nvim')
    call assert_equal(hlID('Identifier'), synIDtrans(hlID('@variable')))
    call assert_equal(hlID('Function'), synIDtrans(hlID('@lsp.type.function')))
  endif

  " Every explicit GUI colour should have a 256-colour equivalent.
  for s:line in readfile('colors/nebula_drift_rosette.vim')
    if s:line =~# '^hi '
      for s:attr in ['fg', 'bg']
        if s:line =~# 'gui' . s:attr . '=#'
          call assert_match('cterm' . s:attr . '=\d\+', s:line)
        endif
      endfor
    endif
  endfor

  let s:files = filter(glob('samples/**/*', 0, 1), 'filereadable(v:val)')
  call assert_false(empty(s:files))
  for s:file in s:files
    execute 'edit ' . fnameescape(s:file)
    call assert_false(empty(&filetype), s:file)
    call assert_true(exists("b:current_syntax"), s:file)
    call synID(line('$'), 1, 1)
  endfor
catch
  call add(v:errors, v:throwpoint . ': ' . v:exception)
endtry
if !empty(v:errors)
  call writefile(v:errors, '/dev/stderr')
  cquit
endif
qa!

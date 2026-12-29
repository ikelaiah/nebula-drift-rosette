" Sourced from smoke.vim, including when testing a downloaded plugin.
for s:style in ['dark', 'light']
  execute 'set background=' . s:style
  let g:nebula_drift_rosette_transparent = 1
  colorscheme nebula_drift_rosette
  for s:group in ['Normal', 'NormalNC', 'LineNr', 'SignColumn', 'FoldColumn']
    for s:backend in ['gui', 'cterm']
      call assert_equal('', synIDattr(hlID(s:group), 'bg', s:backend), s:group)
    endfor
  endfor
  for s:group in ['Pmenu', 'Visual', 'CursorLine', 'StatusLine']
    call assert_false(empty(synIDattr(hlID(s:group), 'bg#', 'gui')), s:group)
  endfor
  if has('nvim')
    luafile tests/lualine.lua
  endif
  unlet g:nebula_drift_rosette_transparent
  colorscheme nebula_drift_rosette
  call assert_false(empty(synIDattr(hlID('Normal'), 'bg#', 'gui')))
endfor

let g:nebula_drift_rosette_colors = {
      \ 'dark': {'violet': ['#abcdef', 153], 'red': ['#000000 | echo 1', 5]},
      \ 'light': {'violet': ['#123456', 24], 'red': ['#000000', 256]}}
set background=dark
colorscheme nebula-drift-rosette
call assert_equal('#abcdef', tolower(synIDattr(hlID('Function'), 'fg#', 'gui')))
call assert_equal('153', synIDattr(hlID('Function'), 'fg', 'cterm'))
call assert_equal('#e05252', tolower(synIDattr(hlID('Keyword'), 'fg#', 'gui')))
set background=light
call assert_equal('#123456', tolower(synIDattr(hlID('Function'), 'fg#', 'gui')))
call assert_equal('#a52535', tolower(synIDattr(hlID('Keyword'), 'fg#', 'gui')))
unlet g:nebula_drift_rosette_colors
colorscheme nebula_drift_rosette
call assert_equal('#7742a0', tolower(synIDattr(hlID('Function'), 'fg#', 'gui')))

if has('nvim')
  colorscheme default
  let g:terminal_color_1 = '#112233'
  unlet! g:terminal_color_3
  for s:style in ['dark', 'light', 'dark']
    execute 'set background=' . s:style
    colorscheme nebula_drift_rosette
    let s:profile = 'terminals/kitty/rosette-' . s:style . '.conf'
    for s:slot in range(16)
      if filereadable(s:profile)
        let s:entry = 'color' . s:slot . ' ' . g:terminal_color_{s:slot}
        call assert_true(index(readfile(s:profile), s:entry) >= 0, s:entry)
      endif
      call assert_match('^#\x\{6}$', g:terminal_color_{s:slot})
    endfor
    call assert_equal(tolower(g:terminal_color_1), tolower(synIDattr(hlID('Keyword'), 'fg#', 'gui')))
  endfor
  let g:nebula_drift_rosette_high_contrast = 1
  let g:nebula_drift_rosette_colors = {'dark': {'red': ['#FF9988', 210]}}
  colorscheme nebula_drift_rosette
  call assert_equal('#FF9988', g:terminal_color_1)
  call assert_equal('#F7C447', g:terminal_color_3)
  unlet g:nebula_drift_rosette_high_contrast g:nebula_drift_rosette_colors
  let g:terminal_color_4 = '#123456'
  colorscheme default
  call assert_equal('#112233', g:terminal_color_1)
  call assert_false(exists('g:terminal_color_3'))
  call assert_equal('#123456', g:terminal_color_4)
  let g:nebula_drift_rosette_terminal = 0
  colorscheme nebula_drift_rosette
  call assert_equal('#112233', g:terminal_color_1)
  call assert_false(exists('g:terminal_color_3'))
  unlet g:nebula_drift_rosette_terminal
endif

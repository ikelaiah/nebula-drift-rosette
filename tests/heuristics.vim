" Run in a clean editor from smoke.vim, also against the installed ZIP.
set hidden
function! s:token(col) abort
  return synIDattr(synID(1, a:col, 1), 'name')
endfunction
enew
setfiletype c
call setline(1, 'value = compute();')
call assert_notmatch('^Rosette', s:token(1))
let g:nebula_drift_rosette_heuristic_syntax = 1
colorscheme nebula_drift_rosette
call assert_equal('RosetteAssignment', s:token(1))
for s:lang in ['c', 'cpp', 'java', 'javascript', 'typescript']
  enew
  execute 'setfiletype ' . s:lang
  call setline(1, 'value = compute();')
  call assert_equal('RosetteAssignment', s:token(1), s:lang)
  call assert_equal('RosetteCall', s:token(9), s:lang)
  call assert_equal('RosettePunctuation', s:token(18), s:lang)
  for s:expr in ['value += 1', 'value *= 1', 'value /= 2']
    call setline(1, s:expr)
    call assert_equal('RosetteAssignment', s:token(1), s:expr)
  endfor
  for s:expr in ['value == 1', 'value === 1', 'value => 2', 'if (x)', 'while (x)']
    call setline(1, s:expr)
    call assert_notmatch('^Rosette', s:token(1), s:expr)
  endfor
  call setline(1, '// compute()')
  call assert_notequal('RosetteCall', s:token(4))
endfor
call setline(1, 'value = compute();')
let s:hidden = bufnr()
enew
setfiletype python
call setline(1, 'value = compute()')
call assert_notmatch('^Rosette', s:token(1))
enew
setfiletype c
call setline(1, 'value = compute();')
new
setfiletype javascript
call setline(1, 'value = compute();')
for s:bg in ['dark', 'light']
  execute 'set background=' . s:bg
  call assert_equal('RosetteCall', s:token(9))
  wincmd p
  call assert_equal('RosetteAssignment', s:token(1))
  wincmd p
endfor
colorscheme default
call assert_notmatch('^Rosette', s:token(9))
close
call assert_notmatch('^Rosette', s:token(1))
execute 'buffer ' . s:hidden
call assert_notmatch('^Rosette', s:token(9))
colorscheme nebula_drift_rosette
call assert_equal('RosetteCall', s:token(9))
unlet g:nebula_drift_rosette_heuristic_syntax
colorscheme nebula_drift_rosette
call assert_notmatch('^Rosette', s:token(1))

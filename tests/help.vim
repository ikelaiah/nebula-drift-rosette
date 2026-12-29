set runtimepath^=.
try
  helptags doc
  help nebula-drift-rosette
  call assert_equal('nebula-drift-rosette.txt', expand('%:t'))
  help nebula-drift-rosette-lualine
  call assert_match('rosette-lualine', getline('.'))
catch
  call add(v:errors, v:exception)
endtry
if !empty(v:errors)
  echom join(v:errors, "\n")
  cquit
endif
qa!

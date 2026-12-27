" ============================================================
"  nebula_drift_rosette.vim — Nebula Drift: Rosette
"  A Cosmic Vim Colour Scheme
"  by Iwan Kelaiah & Claude, in the spirit of C.S. Lewis & Dr. Seuss
" ============================================================
"
"  Inspired by the stellar nursery in Monoceros, 5,000 light-years away
"  Palette drawn from ESA/PACS imagery of NGC 2244
"
"  Installation:
"    Plugin manager (vim-plug):
"         Plug 'ikelaiah/nebula-drift-rosette'
"    Manual:
"         Copy this file to ~/.vim/colors/ (or ~\vimfiles\colors\ on Windows)
"    Then add to your .vimrc:
"         " Optional in a true-colour terminal: set termguicolors
"         colorscheme nebula_drift_rosette
"
"  Supports: SQL, Python, JS, TS, PHP, HTML, CSS, SCSS/SASS,
"            C, C++, Java, Rust, Go, Bash/Shell, PowerShell,
"            YAML, JSON, Markdown, Pascal/Delphi, Vimscript,
"            LISP, Scheme, Racket
" ============================================================

" Honour an explicit background. Classic Vim can start in light mode even
" in a dark terminal. Keep the original dark default for that unset case.
if !has('nvim') && !exists('g:colors_name') && &background ==# 'light'
      \ && exists('*execute') && execute('verbose set background?') !~# "\\n\\s*\\S.*\\n\\s*\\S"
  set background=dark
endif
hi clear
if exists("syntax_on")
  syntax reset
endif
let g:colors_name = "nebula_drift_rosette"

" ============================================================
" Palette entries pair a true-colour value with its xterm-256 index.
let s:dark = {
      \ 'void': ['#0D0918', 232],
      \ 'text': ['#D4C8E8', 189],
      \ 'muted': ['#A090C0', 146],
      \ 'shade': ['#0A0614', 232],
      \ 'dust': ['#89769F', 103],
      \ 'comment': ['#9986BC', 139],
      \ 'doc': ['#AE97CC', 146],
      \ 'line': ['#1A0F2E', 234],
      \ 'panel': ['#1E1040', 234],
      \ 'quiet': ['#120922', 232],
      \ 'edge': ['#2E2440', 236],
      \ 'purple': ['#7B4F9E', 97],
      \ 'violet': ['#A06DC8', 134],
      \ 'red': ['#E05252', 203],
      \ 'orange': ['#C86020', 166],
      \ 'gold': ['#D4A020', 178],
      \ 'yellow': ['#E8D080', 222],
      \ 'blue': ['#8AB4E8', 117],
      \ 'iris': ['#5B8FD4', 111],
      \ 'teal': ['#4A9090', 72],
      \ 'bright': ['#F4F0E8', 231],
      \ 'selected': ['#59417A', 60],
      \ 'error': ['#8B2020', 88],
      \ 'added': ['#1A2A10', 22],
      \ 'changed': ['#0A1A30', 17],
      \ 'removed': ['#2A0A0A', 52],
      \ 'diff': ['#3B5EA6', 25],
      \ }

let s:light = {
      \ 'void': ['#FAF7F5', 255],
      \ 'text': ['#352C40', 235],
      \ 'muted': ['#594965', 60],
      \ 'shade': ['#F6F1EF', 255],
      \ 'dust': ['#6D5E79', 60],
      \ 'comment': ['#756580', 60],
      \ 'doc': ['#694D77', 60],
      \ 'line': ['#F0EAF3', 254],
      \ 'panel': ['#EDE5F2', 254],
      \ 'quiet': ['#F4EFF4', 255],
      \ 'edge': ['#B3A5BC', 146],
      \ 'purple': ['#D6C1E7', 183],
      \ 'violet': ['#7742A0', 90],
      \ 'red': ['#A52535', 124],
      \ 'orange': ['#A34716', 130],
      \ 'gold': ['#875100', 94],
      \ 'yellow': ['#795900', 58],
      \ 'blue': ['#285A91', 24],
      \ 'iris': ['#4356A0', 25],
      \ 'teal': ['#246B69', 23],
      \ 'bright': ['#271930', 234],
      \ 'selected': ['#E5D9EF', 189],
      \ 'error': ['#F0B5B8', 217],
      \ 'added': ['#E4F3E8', 194],
      \ 'changed': ['#E4EFF7', 195],
      \ 'removed': ['#FCE5E5', 224],
      \ 'diff': ['#C4DDF1', 153],
      \ }

let s:palette = &background ==# 'light' ? s:light : s:dark

" Optional arguments are GUI style, terminal style and undercurl colour.
function! s:paint(group, fg, bg, ...) abort
  let cmd = 'highlight ' . a:group
  for [attr, role] in [['fg', a:fg], ['bg', a:bg]]
    let [rgb, index] = empty(role) ? ['NONE', 'NONE'] : s:palette[role]
    let cmd .= ' gui' . attr . '=' . rgb . ' cterm' . attr . '=' . index
  endfor
  let cmd .= ' gui=' . get(a:000, 0, 'none') . ' cterm=' . get(a:000, 1, 'none')
  if a:0 >= 3
    let cmd .= ' guisp=' . s:palette[a:3][0]
  endif
  execute cmd
endfunction

" ============================================================
" EDITOR CHROME
" ============================================================
call s:paint('Normal', 'text', 'void')
call s:paint('NormalNC', 'muted', 'shade')
call s:paint('LineNr', 'dust', 'void')
call s:paint('CursorLine', '', 'line')
call s:paint('CursorLineNr', 'violet', 'line')
call s:paint('SignColumn', 'dust', 'void')
call s:paint('ColorColumn', '', 'line')
call s:paint('VertSplit', 'edge', 'void')
call s:paint('StatusLine', 'text', 'panel', 'bold', 'bold')
call s:paint('StatusLineNC', 'dust', 'quiet')
call s:paint('Pmenu', 'text', 'panel')
call s:paint('PmenuSel', 'bright', 'purple')
call s:paint('PmenuSbar', '', 'edge')
call s:paint('PmenuThumb', '', 'purple')
call s:paint('TabLine', 'dust', 'void')
call s:paint('TabLineSel', 'bright', 'purple', 'bold', 'bold')
call s:paint('TabLineFill', '', 'shade')
call s:paint('WildMenu', 'void', 'gold')

" ============================================================
" SEARCH & SELECTION
" ============================================================
call s:paint('Visual', 'bright', 'selected')
call s:paint('VisualNOS', 'bright', 'selected')
call s:paint('Search', 'void', 'gold')
call s:paint('IncSearch', 'void', 'yellow', 'bold', 'bold')
call s:paint('MatchParen', 'void', 'yellow', 'bold,underline', 'bold,underline')

" ============================================================
" MESSAGES & PROMPTS
" ============================================================
call s:paint('ModeMsg', 'blue', '', 'bold', 'bold')
call s:paint('MoreMsg', 'teal', '')
call s:paint('Question', 'violet', '')
call s:paint('ErrorMsg', 'bright', 'error')
call s:paint('WarningMsg', 'orange', '')
call s:paint('Directory', 'blue', '')
call s:paint('Title', 'yellow', '', 'bold', 'bold')

" ============================================================
" DIFFS
" ============================================================
call s:paint('DiffAdd', 'yellow', 'added')
call s:paint('DiffChange', 'blue', 'changed')
call s:paint('DiffDelete', 'red', 'removed')
call s:paint('DiffText', 'bright', 'diff')

" ============================================================
" FOLDS & MISC
" ============================================================
call s:paint('Folded', 'violet', 'quiet')
call s:paint('FoldColumn', 'dust', 'void')
call s:paint('NonText', 'dust', '')
call s:paint('SpecialKey', 'dust', '')
call s:paint('Conceal', 'violet', '')
call s:paint('SpellBad', '', '', 'undercurl', 'underline', 'red')
call s:paint('SpellCap', '', '', 'undercurl', 'underline', 'iris')
call s:paint('SpellRare', '', '', 'undercurl', 'underline', 'violet')
call s:paint('SpellLocal', '', '', 'undercurl', 'underline', 'gold')
call s:paint('Cursor', 'void', 'bright')
call s:paint('CursorIM', 'void', 'yellow')
call s:paint('lCursor', 'void', 'gold')

" ============================================================
" SYNTAX — THE STELLAR MATTER ITSELF
" ============================================================

" Comments — muted violet against the void
call s:paint('Comment', 'comment', '', 'italic', 'none')

" Constants — golden starlight, steady and sure
call s:paint('Constant', 'gold', '')
call s:paint('String', 'yellow', '')
call s:paint('Character', 'orange', '')
call s:paint('Number', 'gold', '')
call s:paint('Boolean', 'violet', '')
call s:paint('Float', 'gold', '')

" Identifiers — the cool blue gas, calm and expansive
call s:paint('Identifier', 'blue', '')
call s:paint('Function', 'violet', '', 'bold', 'bold')

" Statements — stellar red, the hot heart of the nebula
call s:paint('Statement', 'red', '', 'bold', 'bold')
call s:paint('Conditional', 'red', '')
call s:paint('Repeat', 'red', '')
call s:paint('Label', 'orange', '')
call s:paint('Operator', 'orange', '')
call s:paint('Keyword', 'red', '', 'bold', 'bold')
call s:paint('Exception', 'red', '', 'bold', 'bold')

" Pre-processor — violet flame, mysterious and powerful
call s:paint('PreProc', 'violet', '')
call s:paint('Include', 'violet', '')
call s:paint('Define', 'violet', '')
call s:paint('Macro', 'violet', '')
call s:paint('PreCondit', 'violet', '')

" Types — nebula teal, structured and cool
call s:paint('Type', 'teal', '', 'bold', 'bold')
call s:paint('StorageClass', 'teal', '')
call s:paint('Structure', 'teal', '')
call s:paint('Typedef', 'teal', '')

" Special — teal wisps and young-star glow
call s:paint('Special', 'teal', '')
call s:paint('SpecialChar', 'orange', '')
call s:paint('Tag', 'gold', '')
call s:paint('Delimiter', 'violet', '')
call s:paint('SpecialComment', 'dust', '', 'italic', 'none')
call s:paint('Debug', 'red', '')

" Symbols — iris blue, cool and clear
call s:paint('Symbol', 'iris', '')

" Underlined & Errors
call s:paint('Underlined', 'blue', '', 'underline', 'underline')
call s:paint('Ignore', 'dust', '')
call s:paint('Error', 'bright', 'error')
call s:paint('Todo', 'void', 'gold', 'bold', 'bold')

" Tree-sitter capture links (Neovim)
if has("nvim")
  hi! link @variable Identifier
  hi! link @variable.builtin Identifier
  hi! link @variable.parameter Identifier
  hi! link @variable.member Identifier
  hi! link @parameter Identifier
  hi! link @field Identifier
  hi! link @property Identifier

  hi! link @constant Constant
  hi! link @constant.builtin Constant

  hi! link @type Type
  hi! link @type.builtin Type
  hi! link @type.definition Type

  hi! link @symbol Symbol

  hi! link @function Function
  hi! link @function.builtin Function
  hi! link @function.call Function
  hi! link @function.method Function
  hi! link @function.method.call Function
  hi! link @method Function
  hi! link @method.call Function
  hi! link @constructor Function

  hi! link @operator Operator
  hi! link @keyword.operator Operator
  hi! link @punctuation.delimiter Delimiter
  hi! link @punctuation.bracket Delimiter
  hi! link @punctuation.special Delimiter

  " LSP semantic token fallback links
  hi! link @lsp.type.variable Identifier
  hi! link @lsp.type.parameter Identifier
  hi! link @lsp.type.property Identifier
  hi! link @lsp.type.field Identifier
  hi! link @lsp.type.function Function
  hi! link @lsp.type.method Function
  hi! link @lsp.type.operator Operator
  hi! link @lsp.type.type Type
  hi! link @lsp.type.class Type
  hi! link @lsp.type.struct Type
  hi! link @lsp.type.interface Type
  hi! link @lsp.type.enum Type

  " Language-specific semantic token groups used by some servers.
  hi! link @lsp.type.variable.cpp Identifier
  hi! link @lsp.type.function.cpp Function
  hi! link @lsp.type.method.cpp Function
  hi! link @lsp.type.operator.cpp Operator
  hi! link @lsp.type.variable.go Identifier
  hi! link @lsp.type.function.go Function
  hi! link @lsp.type.method.go Function
  hi! link @lsp.type.operator.go Operator
  hi! link @lsp.type.variable.java Identifier
  hi! link @lsp.type.function.java Function
  hi! link @lsp.type.method.java Function
  hi! link @lsp.type.operator.java Operator
  hi! link @lsp.type.variable.python Identifier
  hi! link @lsp.type.function.python Function
  hi! link @lsp.type.method.python Function
  hi! link @lsp.type.operator.python Operator
  hi! link @lsp.type.variable.javascript Identifier
  hi! link @lsp.type.function.javascript Function
  hi! link @lsp.type.method.javascript Function
  hi! link @lsp.type.operator.javascript Operator
  hi! link @lsp.type.variable.typescript Identifier
  hi! link @lsp.type.function.typescript Function
  hi! link @lsp.type.method.typescript Function
  hi! link @lsp.type.operator.typescript Operator
endif

" Vim syntax fallback links for function/operator groups that vary by plugin.
" (No-op if a group is not present in the active syntax.)
hi! link pythonFunction Function
hi! link pythonFuncName Function
hi! link pythonLambda Function
hi! link pythonBuiltinFunction Function
hi! link javaScriptFuncName Function
hi! link javaScriptFuncCall Function
hi! link javaScriptFunction Function
hi! link jsFuncName Function
hi! link jsFuncCall Function
hi! link cFunction Function
hi! link cUserFunction Function
hi! link cCppOut Function
hi! link cppFunction Function
hi! link cppSTLfunction Function
hi! link cppUserFunction Function
hi! link cppMethod Function
hi! link cppMethodCall Function
hi! link cppMemberFunction Function
hi! link cppGlobalFunction Function
hi! link javaFuncDef Function
hi! link javaFuncCall Function
hi! link javaMethodDecl Function
hi! link javaMethodCall Function
hi! link javaMethod Function
hi! link goFunctionCall Function
hi! link goMethodCall Function
hi! link goFuncCall Function
hi! link cOperator Operator
hi! link cppOperator Operator
hi! link javaScriptOperator Operator
hi! link jsOperator Operator
hi! link typescriptOperator Operator
hi! link goOperator Operator
hi! link javaOperator Operator
hi! link javaParen Delimiter
hi! link javaParen1 Delimiter
hi! link javaParen2 Delimiter
hi! link javaParen3 Delimiter
hi! link javaParen4 Delimiter
hi! link javaBraces Delimiter
hi! link javaBrackets Delimiter
hi! link javaDot Delimiter
hi! link javaMethodRef Operator
hi! link javaLambdaDef Operator
hi! link javaLambdaFunc Function
hi! link javaIdentifier Identifier
hi! link javaField Identifier
hi! link javaMember Identifier
hi! link javaVariable Identifier
hi! link javaLocalVar Identifier

" Semantic-token fallback groups used by Vim LSP/Coc ecosystems.
" These are safe no-ops when the plugin/group is absent.
hi! link CocSemVariable Identifier
hi! link CocSemParameter Identifier
hi! link CocSemProperty Identifier
hi! link CocSemField Identifier
hi! link CocSemFunction Function
hi! link CocSemMethod Function
hi! link CocSemOperator Operator
hi! link CocSemClass Type
hi! link CocSemStruct Type
hi! link CocSemInterface Type
hi! link CocSemEnum Type
hi! link CocSemEnumMember Constant
hi! link CocSemType Type
hi! link CocSemTypeParameter Type
hi! link CocSemNamespace Include

hi! link LspSemanticVariable Identifier
hi! link LspSemanticParameter Identifier
hi! link LspSemanticProperty Identifier
hi! link LspSemanticField Identifier
hi! link LspSemanticFunction Function
hi! link LspSemanticMethod Function
hi! link LspSemanticOperator Operator
hi! link LspSemanticClass Type
hi! link LspSemanticStruct Type
hi! link LspSemanticInterface Type
hi! link LspSemanticEnum Type
hi! link LspSemanticEnumMember Constant
hi! link LspSemanticType Type
hi! link LspSemanticTypeParameter Type
hi! link LspSemanticNamespace Include

hi! link LspCxxHlSymVariable Identifier
hi! link LspCxxHlSymParameter Identifier
hi! link LspCxxHlSymField Identifier
hi! link LspCxxHlSymMember Identifier
hi! link LspCxxHlSymFunction Function
hi! link LspCxxHlSymMethod Function
hi! link LspCxxHlSymStaticMethod Function
hi! link LspCxxHlSymClass Type
hi! link LspCxxHlSymStruct Type
hi! link LspCxxHlSymTypeAlias Type
hi! link LspCxxHlSymEnum Type
hi! link LspCxxHlSymEnumMember Constant
hi! link LspCxxHlSymNamespace Include

" ============================================================
" LANGUAGE-SPECIFIC EXTRAS
" ============================================================

" ------------------------------------------------------------
" SQL (DB2, MySQL, PostgreSQL)
" ------------------------------------------------------------
call s:paint('sqlKeyword', 'red', '', 'bold', 'bold')
call s:paint('sqlType', 'teal', '')
call s:paint('sqlString', 'yellow', '')
call s:paint('sqlOperator', 'orange', '')
call s:paint('sqlSpecial', 'violet', '')
call s:paint('sqlNumber', 'gold', '')
call s:paint('sqlComment', 'comment', '', 'italic', 'none')
call s:paint('sqlFunction', 'violet', '', 'bold', 'bold')
call s:paint('sqlIdentifier', 'blue', '')

" ------------------------------------------------------------
" Python
" ------------------------------------------------------------
call s:paint('pythonBuiltin', 'teal', '')
call s:paint('pythonBuiltinObj', 'teal', '')
call s:paint('pythonBuiltinFunc', 'violet', '', 'bold', 'bold')
call s:paint('pythonDecorator', 'violet', '', 'bold', 'bold')
call s:paint('pythonDecoratorName', 'violet', '')
call s:paint('pythonDot', 'text', '')
call s:paint('pythonException', 'red', '', 'bold', 'bold')
call s:paint('pythonExceptions', 'red', '')
call s:paint('pythonImport', 'violet', '')
call s:paint('pythonRun', 'comment', '')
call s:paint('pythonOperator', 'orange', '')
call s:paint('pythonSelf', 'iris', '', 'italic', 'none')
call s:paint('pythonStatement', 'red', '', 'bold', 'bold')
call s:paint('pythonString', 'yellow', '')
call s:paint('pythonTripleQuotes', 'gold', '')
call s:paint('pythonDocstring', 'doc', '', 'italic', 'none')
call s:paint('pythonNumber', 'gold', '')
call s:paint('pythonBoolean', 'violet', '')
call s:paint('pythonNone', 'violet', '')

" ------------------------------------------------------------
" JavaScript / TypeScript
" ------------------------------------------------------------
call s:paint('javaScript', 'text', '')
call s:paint('javaScriptNumber', 'gold', '')
call s:paint('javaScriptNull', 'violet', '')
call s:paint('javaScriptBoolean', 'violet', '')
call s:paint('javaScriptRegexpString', 'teal', '')
call s:paint('jsFunction', 'red', '', 'bold', 'bold')
call s:paint('jsFuncName', 'violet', '', 'bold', 'bold')
call s:paint('jsArrowFunction', 'red', '')
call s:paint('jsFuncCall', 'violet', '')
call s:paint('jsThis', 'iris', '', 'italic', 'none')
call s:paint('jsSuper', 'iris', '')
call s:paint('jsReturn', 'red', '', 'bold', 'bold')
call s:paint('jsImport', 'violet', '')
call s:paint('jsExport', 'violet', '')
call s:paint('jsFrom', 'violet', '')
call s:paint('jsModuleKeyword', 'violet', '')
call s:paint('jsClassKeyword', 'red', '', 'bold', 'bold')
call s:paint('jsClassDefinition', 'teal', '', 'bold', 'bold')
call s:paint('jsTemplateBraces', 'orange', '')
call s:paint('jsTemplateString', 'yellow', '')
call s:paint('jsObjectKey', 'blue', '')
call s:paint('jsObjectValue', 'text', '')
call s:paint('jsDestructuringBlock', 'blue', '')
call s:paint('jsSpreadOperator', 'orange', '')
call s:paint('tsxTagName', 'red', '')
call s:paint('tsxComponentName', 'teal', '')
call s:paint('typescriptKeyword', 'red', '', 'bold', 'bold')
call s:paint('typescriptType', 'teal', '')
call s:paint('typescriptDecorator', 'violet', '')

" ------------------------------------------------------------
" PHP
" ------------------------------------------------------------
" Variables — flame orange, unmistakably distinct from all else
" Covering all known group names across php.vim plugin variants:
call s:paint('phpVarSelector', 'blue', '', 'bold', 'bold')
call s:paint('phpVar', 'blue', '', 'bold', 'bold')
call s:paint('phpVariableSelector', 'blue', '', 'bold', 'bold')
call s:paint('phpVariable', 'blue', '', 'bold', 'bold')
call s:paint('phpSuperGlobal', 'iris', '', 'bold', 'bold')
call s:paint('phpSuperGlobalArray', 'iris', '', 'bold', 'bold')
call s:paint('phpSuperGlobalValue', 'iris', '', 'bold', 'bold')
call s:paint('phpThis', 'iris', '', 'bold,italic', 'bold,')
" Member/object access
call s:paint('phpMemberSelector', 'text', '')
call s:paint('phpObjectOperator', 'orange', '')
call s:paint('phpNullCoalescing', 'orange', '')
call s:paint('phpParent', 'iris', '', 'bold', 'bold')
call s:paint('phpStaticOperator', 'orange', '')
" Values
call s:paint('phpNullValue', 'violet', '')
call s:paint('phpBoolean', 'violet', '')
call s:paint('phpNumber', 'gold', '')
call s:paint('phpFloat', 'gold', '')
call s:paint('phpStringSingle', 'yellow', '')
call s:paint('phpStringDouble', 'yellow', '')
call s:paint('phpStringDelimiter', 'gold', '')
call s:paint('phpBacktick', 'teal', '')
call s:paint('phpHereDoc', 'yellow', '')
call s:paint('phpNowDoc', 'yellow', '')
" Functions, classes, types
call s:paint('phpFunctions', 'violet', '', 'bold', 'bold')
call s:paint('phpMethods', 'violet', '', 'bold', 'bold')
call s:paint('phpClasses', 'teal', '', 'bold', 'bold')
call s:paint('phpKeyword', 'red', '', 'bold', 'bold')
call s:paint('phpType', 'teal', '')
call s:paint('phpCast', 'violet', '')
call s:paint('phpOperator', 'orange', '')
call s:paint('phpFatArrow', 'orange', '', 'bold', 'bold')
call s:paint('phpAssignByRef', 'orange', '')
" Namespaces
call s:paint('phpDefine', 'violet', '')
call s:paint('phpUseNamespaceSeparator', 'text', '')
call s:paint('phpNamespaceSeparator', 'text', '')
call s:paint('phpUseClass', 'teal', '')
" Docblocks
call s:paint('phpDocTags', 'iris', '', 'italic', 'none')
call s:paint('phpDocParam', 'blue', '', 'italic', 'none')
call s:paint('phpDocIdentifier', 'blue', '', 'italic', 'none')

" ------------------------------------------------------------
" C / C++
" ------------------------------------------------------------
" Types — nebula teal, clearly distinct from blue identifiers
call s:paint('cType', 'teal', '', 'bold', 'bold')
call s:paint('cStorageClass', 'teal', '', 'bold', 'bold')
call s:paint('cConditional', 'red', '')
call s:paint('cRepeat', 'red', '')
call s:paint('cOperator', 'orange', '')
call s:paint('cStructure', 'teal', '', 'bold', 'bold')
call s:paint('cLabel', 'orange', '')
" C++ — types teal, modifiers violet, keywords red
call s:paint('cppType', 'teal', '', 'bold', 'bold')
call s:paint('cppStorageClass', 'teal', '', 'bold', 'bold')
call s:paint('cppModifier', 'violet', '')
call s:paint('cppAccess', 'red', '', 'bold', 'bold')
call s:paint('cppStatement', 'red', '', 'bold', 'bold')
call s:paint('cppStructure', 'teal', '', 'bold', 'bold')
call s:paint('cppExceptions', 'red', '')
call s:paint('cppOperator', 'orange', '')
call s:paint('cppCast', 'violet', '')
call s:paint('cppBoolean', 'violet', '')
call s:paint('cppRawStringDelimiter', 'gold', '')
call s:paint('cppNumber', 'gold', '')
" Preprocessor
call s:paint('cPreCondit', 'violet', '')
call s:paint('cDefine', 'violet', '')
call s:paint('cInclude', 'violet', '')
call s:paint('cIncluded', 'yellow', '')

" ------------------------------------------------------------
" Java
" ------------------------------------------------------------
call s:paint('javaType', 'teal', '', 'bold', 'bold')
call s:paint('javaTypedef', 'teal', '')
call s:paint('javaClassDecl', 'red', '', 'bold', 'bold')
call s:paint('javaScopeDecl', 'red', '', 'bold', 'bold')
call s:paint('javaStorageClass', 'teal', '')
call s:paint('javaBoolean', 'violet', '')
call s:paint('javaConstant', 'gold', '')
call s:paint('javaAnnotation', 'violet', '', 'bold', 'bold')
call s:paint('javaDocComment', 'doc', '', 'italic', 'none')
call s:paint('javaDocTags', 'iris', '', 'italic', 'none')
call s:paint('javaDocParam', 'blue', '', 'italic', 'none')
call s:paint('javaLangObject', 'teal', '')
call s:paint('javaOperator', 'orange', '')
call s:paint('javaExceptions', 'red', '')
call s:paint('javaStatement', 'red', '', 'bold', 'bold')

" ------------------------------------------------------------
" Rust
" ------------------------------------------------------------
call s:paint('rustKeyword', 'red', '', 'bold', 'bold')
call s:paint('rustModifier', 'violet', '')
call s:paint('rustStorage', 'teal', '')
call s:paint('rustStructure', 'teal', '', 'bold', 'bold')
call s:paint('rustType', 'teal', '', 'bold', 'bold')
call s:paint('rustTrait', 'teal', '', 'bold', 'bold')
call s:paint('rustEnum', 'teal', '')
call s:paint('rustEnumVariant', 'orange', '')
call s:paint('rustMacro', 'violet', '', 'bold', 'bold')
call s:paint('rustMacroVariable', 'blue', '')
call s:paint('rustLifetime', 'orange', '', 'italic', 'none')
call s:paint('rustLabel', 'orange', '')
call s:paint('rustSelf', 'iris', '', 'italic', 'none')
call s:paint('rustFuncName', 'violet', '', 'bold', 'bold')
call s:paint('rustSigil', 'iris', '')
call s:paint('rustOperator', 'orange', '')
call s:paint('rustArrowCharacter', 'orange', '')
call s:paint('rustFatArrowCharacter', 'orange', '')
call s:paint('rustString', 'yellow', '')
call s:paint('rustStringDelimiter', 'gold', '')
call s:paint('rustNumber', 'gold', '')
call s:paint('rustBoolean', 'violet', '')
call s:paint('rustAttribute', 'violet', '')
call s:paint('rustDerive', 'violet', '', 'italic', 'none')
call s:paint('rustCommentLine', 'comment', '', 'italic', 'none')
call s:paint('rustCommentLineDoc', 'doc', '', 'italic', 'none')

" ------------------------------------------------------------
" Go
" ------------------------------------------------------------
call s:paint('goKeyword', 'red', '', 'bold', 'bold')
call s:paint('goDeclaration', 'red', '', 'bold', 'bold')
call s:paint('goStatement', 'red', '')
call s:paint('goDeclType', 'teal', '', 'bold', 'bold')
call s:paint('goType', 'teal', '')
call s:paint('goBuiltins', 'violet', '', 'bold', 'bold')
call s:paint('goBuiltinVariable', 'blue', '')
call s:paint('goBoolean', 'violet', '')
call s:paint('goConst', 'gold', '')
call s:paint('goVar', 'blue', '')
call s:paint('goField', 'blue', '')
call s:paint('goFunction', 'violet', '', 'bold', 'bold')
call s:paint('goMethod', 'violet', '', 'bold', 'bold')
call s:paint('goPackage', 'violet', '')
call s:paint('goImport', 'violet', '')
call s:paint('goOperator', 'orange', '')
call s:paint('goSignedInts', 'teal', '')
call s:paint('goUnsignedInts', 'teal', '')
call s:paint('goFloats', 'teal', '')
call s:paint('goComplexes', 'teal', '')
call s:paint('goFormatSpecifier', 'teal', '')
call s:paint('goVarArgs', 'orange', '')
call s:paint('goReceiverType', 'teal', '', 'italic', 'none')
call s:paint('goEscapeC', 'orange', '')

" ------------------------------------------------------------
" Pascal / Delphi
" ------------------------------------------------------------
call s:paint('pascalKeyword', 'red', '', 'bold', 'bold')
call s:paint('pascalString', 'yellow', '')
call s:paint('pascalNumber', 'gold', '')
call s:paint('pascalFloat', 'gold', '')
call s:paint('pascalType', 'teal', '', 'bold', 'bold')
call s:paint('pascalBoolean', 'violet', '')
call s:paint('pascalOperator', 'orange', '')
call s:paint('pascalLabel', 'orange', '')
call s:paint('pascalFunction', 'violet', '', 'bold', 'bold')
call s:paint('pascalProcedure', 'violet', '', 'bold', 'bold')
call s:paint('pascalIdentifier', 'blue', '')
call s:paint('pascalSymbol', 'iris', '')
call s:paint('pascalPreProc', 'violet', '')
call s:paint('pascalTodo', 'void', 'gold', 'bold', 'bold')

" ------------------------------------------------------------
" JSON
" ------------------------------------------------------------
call s:paint('jsonKeyword', 'blue', '')
call s:paint('jsonString', 'yellow', '')
call s:paint('jsonBoolean', 'violet', '')
call s:paint('jsonNull', 'violet', '')
call s:paint('jsonNumber', 'gold', '')
call s:paint('jsonBraces', 'text', '')
call s:paint('jsonBrackets', 'orange', '')
call s:paint('jsonComma', 'text', '')
call s:paint('jsonQuote', 'doc', '')
call s:paint('jsonNoise', 'text', '')

" ------------------------------------------------------------
" YAML
" ------------------------------------------------------------
call s:paint('yamlKey', 'blue', '', 'bold', 'bold')
call s:paint('yamlAnchor', 'violet', '')
call s:paint('yamlAlias', 'teal', '')
call s:paint('yamlDocumentStart', 'red', '', 'bold', 'bold')
call s:paint('yamlDocumentEnd', 'red', '', 'bold', 'bold')
call s:paint('yamlBlockCollectionItemStart', 'orange', '')
call s:paint('yamlFlowIndicator', 'text', '')
call s:paint('yamlBool', 'violet', '')
call s:paint('yamlNull', 'violet', '')
call s:paint('yamlInteger', 'gold', '')
call s:paint('yamlFloat', 'gold', '')
call s:paint('yamlString', 'yellow', '')
call s:paint('yamlPlainScalar', 'text', '')
call s:paint('yamlComment', 'comment', '', 'italic', 'none')
call s:paint('yamlTag', 'orange', '')

" ------------------------------------------------------------
" Markdown
" ------------------------------------------------------------
call s:paint('markdownH1', 'bright', '', 'bold', 'bold')
call s:paint('markdownH2', 'yellow', '', 'bold', 'bold')
call s:paint('markdownH3', 'gold', '', 'bold', 'bold')
call s:paint('markdownH4', 'orange', '', 'bold', 'bold')
call s:paint('markdownH5', 'red', '')
call s:paint('markdownH6', 'violet', '')
call s:paint('markdownHeadingDelimiter', 'red', '', 'bold', 'bold')
call s:paint('markdownBold', 'bright', '', 'bold', 'bold')
call s:paint('markdownItalic', 'yellow', '', 'italic', 'none')
call s:paint('markdownBoldItalic', 'bright', '', 'bold,italic', 'bold,')
call s:paint('markdownCode', 'teal', 'line')
call s:paint('markdownCodeBlock', 'teal', '')
call s:paint('markdownCodeDelimiter', 'gold', '')
call s:paint('markdownBlockquote', 'doc', '', 'italic', 'none')
call s:paint('markdownListMarker', 'red', '', 'bold', 'bold')
call s:paint('markdownOrderedListMarker', 'orange', '', 'bold', 'bold')
call s:paint('markdownRule', 'dust', '')
call s:paint('markdownLinkText', 'blue', '', 'underline', 'underline')
call s:paint('markdownLinkDelimiter', 'dust', '')
call s:paint('markdownUrl', 'iris', '', 'underline', 'underline')
call s:paint('markdownUrlTitle', 'yellow', '')
call s:paint('markdownIdDeclaration', 'violet', '')
call s:paint('markdownId', 'gold', '')
call s:paint('markdownAutomaticLink', 'iris', '', 'underline', 'underline')

" ------------------------------------------------------------
" BASH / Shell
" ------------------------------------------------------------
call s:paint('bashStatement', 'red', '', 'bold', 'bold')
call s:paint('shStatement', 'red', '', 'bold', 'bold')
call s:paint('shCommandSub', 'teal', '')
call s:paint('shDeref', 'blue', '')
call s:paint('shVariable', 'blue', '')
call s:paint('shVarAssign', 'blue', '')
call s:paint('shSpecialVar', 'blue', '', 'bold', 'bold')
call s:paint('shOperator', 'orange', '')
call s:paint('shOption', 'text', '')
call s:paint('shPipe', 'red', '')
call s:paint('shCtrlSeq', 'orange', '')
call s:paint('shRange', 'gold', '')
call s:paint('shTestOpr', 'orange', '')
call s:paint('shCmdSubRegion', 'teal', '')
call s:paint('shFunctionKey', 'red', '', 'bold', 'bold')
call s:paint('shFunction', 'violet', '', 'bold', 'bold')
call s:paint('shHereDoc', 'yellow', '')
call s:paint('shQuote', 'yellow', '')
call s:paint('shDoubleQuote', 'yellow', '')
call s:paint('shSingleQuote', 'yellow', '')
call s:paint('shComment', 'comment', '', 'italic', 'none')

" ------------------------------------------------------------
" PowerShell
" ------------------------------------------------------------
call s:paint('ps1Keyword', 'red', '', 'bold', 'bold')
call s:paint('ps1Function', 'violet', '', 'bold', 'bold')
call s:paint('ps1Variable', 'blue', '')
call s:paint('ps1Boolean', 'violet', '')
call s:paint('ps1Number', 'gold', '')
call s:paint('ps1String', 'yellow', '')
call s:paint('ps1Type', 'teal', '', 'bold', 'bold')
call s:paint('ps1CmdletBinding', 'violet', '')
call s:paint('ps1Comment', 'comment', '', 'italic', 'none')
call s:paint('ps1CommentDoc', 'doc', '', 'italic', 'none')
call s:paint('ps1Operator', 'orange', '')
call s:paint('ps1BuiltIn', 'teal', '')
call s:paint('ps1Cmdlet', 'violet', '')
call s:paint('ps1Constant', 'gold', '')
call s:paint('ps1Escape', 'orange', '')

" ------------------------------------------------------------
" LISP (Common Lisp, Emacs Lisp)
" ------------------------------------------------------------
call s:paint('lispKey', 'red', '', 'bold', 'bold')
call s:paint('lispFunc', 'violet', '', 'bold', 'bold')
call s:paint('lispVar', 'blue', '')
call s:paint('lispDecl', 'red', '', 'bold', 'bold')
call s:paint('lispSymbol', 'iris', '')
call s:paint('lispAtom', 'gold', '')
call s:paint('lispString', 'yellow', '')
call s:paint('lispNumber', 'gold', '')
call s:paint('lispSpecial', 'violet', '')
call s:paint('lispBracket', 'orange', '')
call s:paint('lispList', 'text', '')
call s:paint('lispBarSymbol', 'iris', '')
call s:paint('lispComment', 'comment', '', 'italic', 'none')
call s:paint('lispCommentString', 'doc', '', 'italic', 'none')

" ------------------------------------------------------------
" Scheme (Racket, Guile, R7RS)
" ------------------------------------------------------------
call s:paint('schemeKeyword', 'red', '', 'bold', 'bold')
call s:paint('schemeSyntax', 'violet', '', 'bold', 'bold')
call s:paint('schemeFunc', 'violet', '', 'bold', 'bold')
call s:paint('schemeBoolean', 'violet', '')
call s:paint('schemeNumber', 'gold', '')
call s:paint('schemeString', 'yellow', '')
call s:paint('schemeCharacter', 'orange', '')
call s:paint('schemeSymbol', 'iris', '')
call s:paint('schemeVector', 'teal', '')
call s:paint('schemeParen', 'orange', '')
call s:paint('schemeComment', 'comment', '', 'italic', 'none')
call s:paint('racketKeyword', 'red', '', 'bold', 'bold')
call s:paint('racketSyntax', 'violet', '')
call s:paint('racketFunc', 'violet', '', 'bold', 'bold')

" ------------------------------------------------------------
" Vim script
" ------------------------------------------------------------
call s:paint('vimCommand', 'red', '', 'bold', 'bold')
call s:paint('vimVar', 'blue', '')
call s:paint('vimString', 'yellow', '')
call s:paint('vimOption', 'iris', '')
call s:paint('vimAutoCmd', 'violet', '')
call s:paint('vimFunction', 'violet', '', 'bold', 'bold')
call s:paint('vimUserFunc', 'violet', '')
call s:paint('vimHighlight', 'teal', '')
call s:paint('vimGroup', 'iris', '')
call s:paint('vimHiGroup', 'iris', '')
call s:paint('vimSet', 'orange', '')
call s:paint('vimSetEqual', 'orange', '')
call s:paint('vimCommentTitle', 'doc', '', 'italic,bold', 'bold')
call s:paint('vimContinue', 'comment', '')

" ------------------------------------------------------------
" HTML / HTML5
" ------------------------------------------------------------
call s:paint('htmlTag', 'dust', '')
call s:paint('htmlEndTag', 'dust', '')
call s:paint('htmlTagName', 'red', '', 'bold', 'bold')
call s:paint('htmlSpecialTagName', 'red', '', 'bold', 'bold')
call s:paint('htmlArg', 'blue', '')
call s:paint('htmlString', 'yellow', '')
call s:paint('htmlValue', 'yellow', '')
call s:paint('htmlTitle', 'bright', '', 'bold', 'bold')
call s:paint('htmlH1', 'bright', '', 'bold', 'bold')
call s:paint('htmlH2', 'yellow', '', 'bold', 'bold')
call s:paint('htmlH3', 'gold', '', 'bold', 'bold')
call s:paint('htmlH4', 'orange', '')
call s:paint('htmlH5', 'red', '')
call s:paint('htmlH6', 'violet', '')
call s:paint('htmlLink', 'iris', '', 'underline', 'underline')
call s:paint('htmlBold', 'bright', '', 'bold', 'bold')
call s:paint('htmlItalic', 'yellow', '', 'italic', 'none')
call s:paint('htmlBoldItalic', 'bright', '', 'bold,italic', 'bold,')
call s:paint('htmlComment', 'comment', '', 'italic', 'none')
call s:paint('htmlCommentPart', 'comment', '', 'italic', 'none')
call s:paint('htmlSpecialChar', 'orange', '')
call s:paint('htmlEvent', 'violet', '')
call s:paint('htmlCSSStyleComment', 'comment', '', 'italic', 'none')
call s:paint('htmlScriptTag', 'dust', '')
call s:paint('htmlPreStmt', 'violet', '')
call s:paint('htmlPreAttr', 'blue', '')
call s:paint('htmlPreError', 'red', '')

" ------------------------------------------------------------
" CSS / SCSS / SASS
" ------------------------------------------------------------
call s:paint('cssTagName', 'red', '', 'bold', 'bold')
call s:paint('cssClassName', 'yellow', '', 'bold', 'bold')
call s:paint('cssClassNameDot', 'gold', '')
call s:paint('cssIdentifier', 'yellow', '')
call s:paint('cssIdChar', 'orange', '')
call s:paint('cssPseudoClassId', 'violet', '')
call s:paint('cssPseudoClassFn', 'violet', '')
call s:paint('cssPseudoClass', 'violet', '')
call s:paint('cssAtRule', 'red', '', 'bold', 'bold')
call s:paint('cssAtKeyword', 'red', '', 'bold', 'bold')
call s:paint('cssMediaType', 'teal', '')
call s:paint('cssProperty', 'blue', '')
call s:paint('cssValueLength', 'gold', '')
call s:paint('cssValueNumber', 'gold', '')
call s:paint('cssValueAngle', 'gold', '')
call s:paint('cssValueTime', 'gold', '')
call s:paint('cssValueFrequency', 'gold', '')
call s:paint('cssValueInteger', 'gold', '')
call s:paint('cssColor', 'teal', '')
call s:paint('cssColorProp', 'teal', '')
call s:paint('cssStringQ', 'yellow', '')
call s:paint('cssStringQQ', 'yellow', '')
call s:paint('cssURL', 'iris', '', 'underline', 'underline')
call s:paint('cssImportant', 'red', '', 'bold', 'bold')
call s:paint('cssBraces', 'text', '')
call s:paint('cssBracket', 'text', '')
call s:paint('cssUnitDecorators', 'orange', '')
call s:paint('cssFunctionName', 'violet', '')
call s:paint('cssFunctionComma', 'text', '')
call s:paint('cssComment', 'comment', '', 'italic', 'none')
call s:paint('cssVendor', 'violet', '')
call s:paint('cssDefinition', 'blue', '')
call s:paint('cssNoise', 'dust', '')
call s:paint('cssSelectorOp', 'orange', '')
call s:paint('cssSelectorOp2', 'orange', '')
call s:paint('cssAnimationProp', 'blue', '')
call s:paint('cssTransitionProp', 'blue', '')
" SCSS extras
call s:paint('scssVariable', 'blue', '')
call s:paint('scssVariableAssignment', 'text', '')
call s:paint('scssMixinName', 'violet', '', 'bold', 'bold')
call s:paint('scssInclude', 'violet', '')
call s:paint('scssExtend', 'violet', '')
call s:paint('scssReturn', 'red', '')
call s:paint('scssDefault', 'violet', '')
call s:paint('scssNestedProperty', 'blue', '')
call s:paint('scssComment', 'comment', '', 'italic', 'none')

" ============================================================
" GIT / SIGNS (GitGutter, Signify etc.)
" ============================================================
call s:paint('GitGutterAdd', 'teal', '')
call s:paint('GitGutterChange', 'gold', '')
call s:paint('GitGutterDelete', 'red', '')
call s:paint('SignifySignAdd', 'teal', '')
call s:paint('SignifySignChange', 'gold', '')
call s:paint('SignifySignDelete', 'red', '')

" Neovim UI and optional plugin groups. No plugin is loaded by the theme.
if has('nvim')
  call s:paint('NormalFloat', 'text', 'panel')
  call s:paint('FloatBorder', 'doc', 'panel')
  call s:paint('FloatTitle', 'blue', 'panel', 'bold', 'bold')
  call s:paint('FloatFooter', 'doc', 'panel')
  call s:paint('PmenuKind', 'violet', 'panel')
  call s:paint('PmenuExtra', 'doc', 'panel')
  call s:paint('PmenuMatch', 'gold', 'panel', 'bold', 'bold')
  call s:paint('PmenuMatchSel', 'bright', 'purple', 'bold,underline', 'bold,underline')
  call s:paint('RosetteAccent', 'blue', '')
  call s:paint('RosetteHint', 'teal', '')
  call s:paint('RosetteMuted', 'dust', '')
  call s:paint('RosetteFocus', 'orange', '')
  call s:paint('DiagnosticError', 'red', '')
  call s:paint('DiagnosticWarn', 'orange', '')
  call s:paint('DiagnosticInfo', 'blue', '')
  call s:paint('DiagnosticHint', 'teal', '')
  call s:paint('DiagnosticOk', 'teal', '')
  call s:paint('GitSignsAdd', 'teal', '')
  call s:paint('GitSignsChange', 'gold', '')
  call s:paint('GitSignsDelete', 'red', '')
  call s:paint('DiagnosticUnderlineError', '', '', 'undercurl', 'underline', 'red')
  call s:paint('DiagnosticUnderlineWarn', '', '', 'undercurl', 'underline', 'orange')
  call s:paint('DiagnosticUnderlineInfo', '', '', 'undercurl', 'underline', 'blue')
  call s:paint('DiagnosticUnderlineHint', '', '', 'undercurl', 'underline', 'teal')
  call s:paint('DiagnosticUnderlineOk', '', '', 'undercurl', 'underline', 'teal')
  hi! link PmenuKindSel PmenuSel
  hi! link PmenuExtraSel PmenuSel
  hi! link PmenuBorder FloatBorder
  hi! link PmenuSelBorder FloatBorder
  " Match spans must inherit the host row, including its selection colour.
  call s:paint('RosetteMatch', 'gold', '', 'bold,underline', 'bold,underline')
  call s:paint('RosetteLabel', 'text', '')
  call s:paint('RosetteDetail', 'doc', '')
  call s:paint('WinSeparator', 'dust', '')
  hi! link TelescopeNormal NormalFloat
  hi! link TelescopeBorder FloatBorder
  hi! link TelescopeTitle FloatTitle
  hi! link TelescopePromptPrefix RosetteFocus
  hi! link TelescopeMatching RosetteMatch
  hi! link TelescopeSelection PmenuSel
  hi! link TelescopeSelectionCaret PmenuSel
  hi! link TelescopeMultiSelection Visual
  hi! link TelescopeResultsComment Comment
  hi! link GitSignsTopdelete GitSignsDelete
  hi! link GitSignsChangedelete GitSignsChange
  hi! link GitSignsUntracked GitSignsAdd
  hi! link NvimTreeGitFileDirtyHL GitSignsChange
  hi! link NvimTreeGitFileNewHL GitSignsAdd
  hi! link NvimTreeGitFileDeletedHL GitSignsDelete
  hi! link NvimTreeGitFileIgnoredHL RosetteMuted
  hi! link NvimTreeGitFileMergeHL DiagnosticError
  hi! link NeoTreeFileName Normal
  hi! link NeoTreeGitRenamed RosetteHint
  hi! link NeoTreeGitStaged GitSignsAdd
  hi! link WhichKey RosetteAccent
  hi! link WhichKeyGroup Function
  hi! link WhichKeyDesc NormalFloat
  hi! link WhichKeySeparator RosetteMuted
  hi! link WhichKeyValue String
  hi! link WhichKeyNormal NormalFloat
  hi! link WhichKeyBorder FloatBorder
  hi! link WhichKeyTitle FloatTitle
  hi! link WhichKeyIcon RosetteHint
  hi! link CmpItemAbbr RosetteLabel
  hi! link CmpItemAbbrMatch RosetteMatch
  hi! link CmpItemAbbrMatchFuzzy RosetteMatch
  hi! link CmpItemAbbrDeprecated RosetteMuted
  hi! link CmpItemKind PreProc
  hi! link CmpItemMenu RosetteDetail
  hi! link CmpItemKindFunction Function
  hi! link CmpItemKindMethod Function
  hi! link CmpItemKindVariable Identifier
  hi! link CmpItemKindClass Type
  hi! link CmpItemKindKeyword Keyword
  hi! link BlinkCmpMenu Pmenu
  hi! link BlinkCmpMenuBorder FloatBorder
  hi! link BlinkCmpMenuSelection PmenuSel
  hi! link BlinkCmpLabel RosetteLabel
  hi! link BlinkCmpLabelMatch RosetteMatch
  hi! link BlinkCmpKind PreProc
  hi! link BlinkCmpDoc NormalFloat
  hi! link BlinkCmpDocBorder FloatBorder
  hi! link BlinkCmpGhostText Comment
  hi! link NeoTreeNormal Normal
  hi! link NeoTreeNormalNC NormalNC
  hi! link NeoTreeCursorLine Visual
  hi! link NeoTreeRootFolder Function
  hi! link NeoTreeDirectoryName Directory
  hi! link NeoTreeDirectoryIcon RosetteAccent
  hi! link NeoTreeIndentMarker RosetteMuted
  hi! link NeoTreeGitAdded GitSignsAdd
  hi! link NeoTreeGitModified GitSignsChange
  hi! link NeoTreeGitDeleted GitSignsDelete
  hi! link NeoTreeGitIgnored RosetteMuted
  hi! link NeoTreeGitUntracked RosetteHint
  hi! link NeoTreeGitConflict DiagnosticError
  hi! link NeoTreeSymbolicLink RosetteHint
  hi! link NeoTreeFloatBorder FloatBorder
  hi! link NeoTreeWinSeparator WinSeparator
  hi! link NvimTreeNormal Normal
  hi! link NvimTreeNormalNC NormalNC
  hi! link NvimTreeCursorLine Visual
  hi! link NvimTreeRootFolder Function
  hi! link NvimTreeFolderName Directory
  hi! link NvimTreeFolderIcon RosetteAccent
  hi! link NvimTreeOpenedFolderName Function
  hi! link NvimTreeIndentMarker RosetteMuted
  hi! link NvimTreeGitNew GitSignsAdd
  hi! link NvimTreeGitDirty GitSignsChange
  hi! link NvimTreeGitDeleted GitSignsDelete
  hi! link NvimTreeGitIgnored RosetteMuted
  hi! link NvimTreeGitUntracked RosetteHint
  hi! link NvimTreeGitConflict DiagnosticError
  hi! link NvimTreeSymbolicLink RosetteHint
  hi! link NvimTreeFloatBorder FloatBorder
  hi! link NvimTreeWinSeparator WinSeparator
  hi! link DiagnosticSignError DiagnosticError
  hi! link DiagnosticFloatingError DiagnosticError
  hi! link DiagnosticVirtualTextError DiagnosticError
  hi! link DiagnosticVirtualLinesError DiagnosticError
  hi! link DiagnosticSignWarn DiagnosticWarn
  hi! link DiagnosticFloatingWarn DiagnosticWarn
  hi! link DiagnosticVirtualTextWarn DiagnosticWarn
  hi! link DiagnosticVirtualLinesWarn DiagnosticWarn
  hi! link DiagnosticSignInfo DiagnosticInfo
  hi! link DiagnosticFloatingInfo DiagnosticInfo
  hi! link DiagnosticVirtualTextInfo DiagnosticInfo
  hi! link DiagnosticVirtualLinesInfo DiagnosticInfo
  hi! link DiagnosticSignHint DiagnosticHint
  hi! link DiagnosticFloatingHint DiagnosticHint
  hi! link DiagnosticVirtualTextHint DiagnosticHint
  hi! link DiagnosticVirtualLinesHint DiagnosticHint
  hi! link DiagnosticSignOk DiagnosticOk
  hi! link DiagnosticFloatingOk DiagnosticOk
  hi! link DiagnosticVirtualTextOk DiagnosticOk
  hi! link DiagnosticVirtualLinesOk DiagnosticOk
endif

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

set background=dark
hi clear
if exists("syntax_on")
  syntax reset
endif
let g:colors_name = "nebula_drift_rosette"

" ============================================================
" PALETTE (extracted from the Nebula Drift - Rosette image)
" ============================================================
" Void Black       #0D0918   - the deep cosmic dark
" Nebula Ink       #12091E   - dark purple-black background
" Dust Gray        #2E2440   - faint dust cloud, subtle UI
" Stardust         #9986BC   - muted violet, comments
" Dust Violet      #89769F   - line numbers, inactive tabs
" Nebula Blue      #3B5EA6   - deep cool blue gas cloud
" Iris Blue        #5B8FD4   - mid blue, cool tones
" Celestial Blue   #8AB4E8   - bright blue-white hot gas
" Nebula Purple    #7B4F9E   - deep purple cloud
" Violet Flame     #A06DC8   - bright violet-magenta emission
" Crimson Cloud    #8B2020   - deep red star-forming region
" Stellar Red      #E05252   - bright emission red
" Flame Orange     #C86020   - orange-red hot gas
" Solar Gold       #D4A020   - yellow-gold star light
" Young Star       #E8D080   - pale yellow, newly born stars
" White Hot        #F4F0E8   - white-hot stellar core
" Nebula Teal      #4A9090   - cool teal wisps

" ============================================================
" EDITOR CHROME
" ============================================================
hi Normal           guifg=#D4C8E8  guibg=#0D0918  ctermfg=189  ctermbg=232
hi NormalNC         guifg=#A090C0  guibg=#0A0614  ctermfg=146  ctermbg=232
hi LineNr           guifg=#89769F  guibg=#0D0918  ctermfg=103  ctermbg=232
hi CursorLine       guifg=NONE     guibg=#1A0F2E  cterm=none   ctermbg=234
hi CursorLineNr     guifg=#A06DC8  guibg=#1A0F2E  ctermfg=134  ctermbg=234
hi SignColumn       guifg=#89769F  guibg=#0D0918  ctermfg=103  ctermbg=232
hi ColorColumn      guifg=NONE     guibg=#1A1030  ctermbg=233
hi VertSplit        guifg=#2E2440  guibg=#0D0918  ctermfg=236  ctermbg=232
hi StatusLine       guifg=#D4C8E8  guibg=#1E1040  ctermfg=189  ctermbg=234  cterm=bold gui=bold
hi StatusLineNC     guifg=#89769F  guibg=#120922  ctermfg=103  ctermbg=232  cterm=none gui=none
hi Pmenu            guifg=#D4C8E8  guibg=#1E1040  ctermfg=189  ctermbg=234
hi PmenuSel         guifg=#F4F0E8  guibg=#7B4F9E  ctermfg=231  ctermbg=97
hi PmenuSbar        guibg=#2E2440  ctermbg=237
hi PmenuThumb       guibg=#7B4F9E  ctermbg=97
hi TabLine          guifg=#89769F  guibg=#0D0918  cterm=none  ctermfg=103  ctermbg=232  gui=none
hi TabLineSel       guifg=#F4F0E8  guibg=#7B4F9E  cterm=bold gui=bold  ctermfg=231  ctermbg=97
hi TabLineFill      guibg=#0A0614  ctermbg=232  cterm=none gui=none
hi WildMenu         guifg=#0D0918  guibg=#D4A020  ctermfg=232  ctermbg=178

" ============================================================
" SEARCH & SELECTION
" ============================================================
hi Visual           guibg=#2E1A50  ctermbg=237
hi VisualNOS        guibg=#1E1030  ctermbg=234
hi Search           guifg=#0D0918  guibg=#D4A020  ctermfg=232  ctermbg=178
hi IncSearch        guifg=#0D0918  guibg=#E8D080  ctermfg=232  ctermbg=222  cterm=bold gui=bold
hi MatchParen       guifg=#F4F0E8  guibg=#C86020  ctermfg=231  ctermbg=166  cterm=bold gui=bold

" ============================================================
" MESSAGES & PROMPTS
" ============================================================
hi ModeMsg          guifg=#8AB4E8  cterm=bold gui=bold  ctermfg=117
hi MoreMsg          guifg=#4A9090  ctermfg=72
hi Question         guifg=#A06DC8  ctermfg=134
hi ErrorMsg         guifg=#F4F0E8  guibg=#8B2020  ctermfg=231  ctermbg=88
hi WarningMsg       guifg=#C86020  ctermfg=166
hi Directory        guifg=#8AB4E8  ctermfg=117
hi Title            guifg=#E8D080  cterm=bold gui=bold  ctermfg=222

" ============================================================
" DIFFS
" ============================================================
hi DiffAdd          guifg=#E8D080  guibg=#1A2A10  ctermfg=222  ctermbg=22
hi DiffChange       guifg=#8AB4E8  guibg=#0A1A30  ctermfg=117  ctermbg=17
hi DiffDelete       guifg=#E05252  guibg=#2A0A0A  ctermfg=203  ctermbg=52
hi DiffText         guifg=#F4F0E8  guibg=#3B5EA6  ctermfg=231  ctermbg=25

" ============================================================
" FOLDS & MISC
" ============================================================
hi Folded           guifg=#7B4F9E  guibg=#120922  ctermfg=97   ctermbg=232
hi FoldColumn       guifg=#89769F  guibg=#0D0918  ctermfg=103  ctermbg=232
hi NonText          guifg=#2E2440  ctermfg=236
hi SpecialKey       guifg=#89769F  ctermfg=103
hi Conceal          guifg=#A06DC8  guibg=NONE     ctermfg=134
hi SpellBad         guisp=#E05252  gui=undercurl  cterm=underline
hi SpellCap         guisp=#5B8FD4  gui=undercurl  cterm=underline
hi SpellRare        guisp=#A06DC8  gui=undercurl  cterm=underline
hi SpellLocal       guisp=#D4A020  gui=undercurl  cterm=underline
hi Cursor           guifg=#0D0918  guibg=#F4F0E8  ctermfg=232  ctermbg=231
hi CursorIM         guifg=#0D0918  guibg=#E8D080  ctermfg=232  ctermbg=222
hi lCursor          guifg=#0D0918  guibg=#D4A020  ctermfg=232  ctermbg=178

" ============================================================
" SYNTAX — THE STELLAR MATTER ITSELF
" ============================================================

" Comments — muted violet against the void
hi Comment          guifg=#9986BC  ctermfg=139  gui=italic cterm=none

" Constants — golden starlight, steady and sure
hi Constant         guifg=#D4A020  ctermfg=178
hi String           guifg=#E8D080  ctermfg=222
hi Character        guifg=#C86020  ctermfg=166
hi Number           guifg=#D4A020  ctermfg=178
hi Boolean          guifg=#A06DC8  ctermfg=134
hi Float            guifg=#D4A020  ctermfg=178

" Identifiers — the cool blue gas, calm and expansive
hi Identifier       guifg=#8AB4E8  ctermfg=117
hi Function         guifg=#A06DC8  ctermfg=134  gui=bold cterm=bold

" Statements — stellar red, the hot heart of the nebula
hi Statement        guifg=#E05252  ctermfg=203  gui=bold cterm=bold
hi Conditional      guifg=#E05252  ctermfg=203
hi Repeat           guifg=#E05252  ctermfg=203
hi Label            guifg=#C86020  ctermfg=166
hi Operator         guifg=#C86020  ctermfg=166
hi Keyword          guifg=#E05252  ctermfg=203  gui=bold cterm=bold
hi Exception        guifg=#E05252  ctermfg=203  gui=bold cterm=bold

" Pre-processor — violet flame, mysterious and powerful
hi PreProc          guifg=#A06DC8  ctermfg=134
hi Include          guifg=#A06DC8  ctermfg=134
hi Define           guifg=#7B4F9E  ctermfg=97
hi Macro            guifg=#A06DC8  ctermfg=134
hi PreCondit        guifg=#7B4F9E  ctermfg=97

" Types — nebula teal, structured and cool
hi Type             guifg=#4A9090  ctermfg=72   gui=bold cterm=bold
hi StorageClass     guifg=#4A9090  ctermfg=72
hi Structure        guifg=#4A9090  ctermfg=72
hi Typedef          guifg=#4A9090  ctermfg=72

" Special — teal wisps and young-star glow
hi Special          guifg=#4A9090  ctermfg=72
hi SpecialChar      guifg=#C86020  ctermfg=166
hi Tag              guifg=#D4A020  ctermfg=178
hi Delimiter        guifg=#7B4F9E  ctermfg=97
hi SpecialComment   guifg=#89769F  ctermfg=103  gui=italic
hi Debug            guifg=#E05252  ctermfg=203

" Symbols — iris blue, cool and clear
hi Symbol            guifg=#5B8FD4  ctermfg=111

" Underlined & Errors
hi Underlined       guifg=#8AB4E8  gui=underline  cterm=underline  ctermfg=117
hi Ignore           guifg=#2E2440  ctermfg=236
hi Error            guifg=#F4F0E8  guibg=#8B2020  ctermfg=231  ctermbg=88
hi Todo             guifg=#0D0918  guibg=#D4A020  ctermfg=232  ctermbg=178  gui=bold cterm=bold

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
hi sqlKeyword           guifg=#E05252  ctermfg=203  gui=bold
hi sqlType              guifg=#4A9090  ctermfg=72
hi sqlString            guifg=#E8D080  ctermfg=222
hi sqlOperator          guifg=#D4C8E8  ctermfg=189
hi sqlSpecial           guifg=#A06DC8  ctermfg=134
hi sqlNumber            guifg=#D4A020  ctermfg=178
hi sqlComment           guifg=#9986BC  ctermfg=139  gui=italic
hi sqlFunction          guifg=#A06DC8  ctermfg=134  gui=bold
hi sqlIdentifier        guifg=#8AB4E8  ctermfg=117

" ------------------------------------------------------------
" Python
" ------------------------------------------------------------
hi pythonBuiltin        guifg=#4A9090  ctermfg=72
hi pythonBuiltinObj     guifg=#4A9090  ctermfg=72
hi pythonBuiltinFunc    guifg=#A06DC8  ctermfg=134  gui=bold
hi pythonDecorator      guifg=#A06DC8  ctermfg=134  gui=bold
hi pythonDecoratorName  guifg=#A06DC8  ctermfg=134
hi pythonDot            guifg=#D4C8E8  ctermfg=189
hi pythonException      guifg=#E05252  ctermfg=203  gui=bold
hi pythonExceptions     guifg=#E05252  ctermfg=203
hi pythonImport         guifg=#A06DC8  ctermfg=134
hi pythonRun            guifg=#9986BC  ctermfg=139
hi pythonOperator       guifg=#E05252  ctermfg=203
hi pythonSelf           guifg=#5B8FD4  ctermfg=111  gui=italic
hi pythonStatement      guifg=#E05252  ctermfg=203  gui=bold
hi pythonString         guifg=#E8D080  ctermfg=222
hi pythonTripleQuotes   guifg=#D4A020  ctermfg=178
hi pythonDocstring      guifg=#AE97CC  ctermfg=146  gui=italic
hi pythonNumber         guifg=#D4A020  ctermfg=178
hi pythonBoolean        guifg=#A06DC8  ctermfg=134
hi pythonNone           guifg=#A06DC8  ctermfg=134

" ------------------------------------------------------------
" JavaScript / TypeScript
" ------------------------------------------------------------
hi javaScript           guifg=#D4C8E8  ctermfg=189
hi javaScriptNumber     guifg=#D4A020  ctermfg=178
hi javaScriptNull       guifg=#A06DC8  ctermfg=134
hi javaScriptBoolean    guifg=#A06DC8  ctermfg=134
hi javaScriptRegexpString guifg=#4A9090 ctermfg=72
hi jsFunction           guifg=#E05252  ctermfg=203  gui=bold
hi jsFuncName           guifg=#A06DC8  ctermfg=134  gui=bold
hi jsArrowFunction      guifg=#E05252  ctermfg=203
hi jsFuncCall           guifg=#A06DC8  ctermfg=134
hi jsThis               guifg=#5B8FD4  ctermfg=111  gui=italic
hi jsSuper              guifg=#5B8FD4  ctermfg=111
hi jsReturn             guifg=#E05252  ctermfg=203  gui=bold
hi jsImport             guifg=#A06DC8  ctermfg=134
hi jsExport             guifg=#A06DC8  ctermfg=134
hi jsFrom               guifg=#A06DC8  ctermfg=134
hi jsModuleKeyword      guifg=#A06DC8  ctermfg=134
hi jsClassKeyword       guifg=#E05252  ctermfg=203  gui=bold
hi jsClassDefinition    guifg=#4A9090  ctermfg=72   gui=bold
hi jsTemplateBraces     guifg=#C86020  ctermfg=166
hi jsTemplateString     guifg=#E8D080  ctermfg=222
hi jsObjectKey          guifg=#8AB4E8  ctermfg=117
hi jsObjectValue        guifg=#D4C8E8  ctermfg=189
hi jsDestructuringBlock guifg=#8AB4E8  ctermfg=117
hi jsSpreadOperator     guifg=#C86020  ctermfg=166
hi tsxTagName           guifg=#E05252  ctermfg=203
hi tsxComponentName     guifg=#4A9090  ctermfg=72
hi typescriptKeyword    guifg=#E05252  ctermfg=203  gui=bold
hi typescriptType       guifg=#4A9090  ctermfg=72
hi typescriptDecorator  guifg=#A06DC8  ctermfg=134

" ------------------------------------------------------------
" PHP
" ------------------------------------------------------------
" Variables — flame orange, unmistakably distinct from all else
" Covering all known group names across php.vim plugin variants:
hi phpVarSelector           guifg=#E8720A  ctermfg=208  gui=bold
hi phpVar                   guifg=#E8720A  ctermfg=208  gui=bold
hi phpVariableSelector      guifg=#E8720A  ctermfg=208  gui=bold
hi phpVariable              guifg=#E8720A  ctermfg=208  gui=bold
hi phpSuperGlobal           guifg=#F4900A  ctermfg=214  gui=bold  " brighter for $_SERVER, $_POST etc
hi phpSuperGlobalArray      guifg=#F4900A  ctermfg=214  gui=bold
hi phpSuperGlobalValue      guifg=#F4900A  ctermfg=214  gui=bold
hi phpThis                  guifg=#F4900A  ctermfg=214  gui=bold,italic
" Member/object access
hi phpMemberSelector        guifg=#D4C8E8  ctermfg=189
hi phpObjectOperator        guifg=#D4C8E8  ctermfg=189
hi phpNullCoalescing        guifg=#D4C8E8  ctermfg=189
hi phpParent                guifg=#5B8FD4  ctermfg=111  gui=bold  " parent:: / self:: / static::
hi phpStaticOperator        guifg=#D4C8E8  ctermfg=189
" Values
hi phpNullValue             guifg=#A06DC8  ctermfg=134
hi phpBoolean               guifg=#A06DC8  ctermfg=134
hi phpNumber                guifg=#D4A020  ctermfg=178
hi phpFloat                 guifg=#D4A020  ctermfg=178
hi phpStringSingle          guifg=#E8D080  ctermfg=222
hi phpStringDouble          guifg=#E8D080  ctermfg=222
hi phpStringDelimiter       guifg=#D4A020  ctermfg=178
hi phpBacktick              guifg=#4A9090  ctermfg=72
hi phpHereDoc               guifg=#E8D080  ctermfg=222
hi phpNowDoc                guifg=#E8D080  ctermfg=222
" Functions, classes, types
hi phpFunctions             guifg=#A06DC8  ctermfg=134  gui=bold
hi phpMethods               guifg=#A06DC8  ctermfg=134  gui=bold
hi phpClasses               guifg=#4A9090  ctermfg=72   gui=bold
hi phpKeyword               guifg=#E05252  ctermfg=203  gui=bold
hi phpType                  guifg=#4A9090  ctermfg=72
hi phpCast                  guifg=#A06DC8  ctermfg=134
hi phpOperator              guifg=#D4C8E8  ctermfg=189
hi phpFatArrow              guifg=#C86020  ctermfg=166  gui=bold  " => pops in arrays
hi phpAssignByRef           guifg=#C86020  ctermfg=166
" Namespaces
hi phpDefine                guifg=#A06DC8  ctermfg=134
hi phpUseNamespaceSeparator guifg=#D4C8E8  ctermfg=189
hi phpNamespaceSeparator    guifg=#D4C8E8  ctermfg=189
hi phpUseClass              guifg=#4A9090  ctermfg=72
" Docblocks
hi phpDocTags               guifg=#5B8FD4  ctermfg=111  gui=italic
hi phpDocParam              guifg=#8AB4E8  ctermfg=117  gui=italic
hi phpDocIdentifier         guifg=#E8720A  ctermfg=208  gui=italic

" ------------------------------------------------------------
" C / C++
" ------------------------------------------------------------
" Types — nebula teal, clearly distinct from blue identifiers
hi cType                guifg=#4A9090  ctermfg=72   gui=bold
hi cStorageClass        guifg=#4A9090  ctermfg=72   gui=bold  " const, static, extern, register
hi cConditional         guifg=#E05252  ctermfg=203
hi cRepeat              guifg=#E05252  ctermfg=203
hi cOperator            guifg=#C86020  ctermfg=166
hi cStructure           guifg=#4A9090  ctermfg=72   gui=bold  " struct, union, enum
hi cLabel               guifg=#C86020  ctermfg=166             " case, default labels
" C++ — types teal, modifiers violet, keywords red
hi cppType              guifg=#4A9090  ctermfg=72   gui=bold  " std::string, std::vector etc
hi cppStorageClass      guifg=#4A9090  ctermfg=72   gui=bold  " static, const, volatile
hi cppModifier          guifg=#A06DC8  ctermfg=134            " virtual, override, final, explicit
hi cppAccess            guifg=#E05252  ctermfg=203  gui=bold  " public, private, protected
hi cppStatement         guifg=#E05252  ctermfg=203  gui=bold  " return, new, delete, throw
hi cppStructure         guifg=#4A9090  ctermfg=72   gui=bold  " class, struct, namespace, template
hi cppExceptions        guifg=#E05252  ctermfg=203            " try, catch, throw
hi cppOperator          guifg=#C86020  ctermfg=166
hi cppCast              guifg=#A06DC8  ctermfg=134            " static_cast, dynamic_cast etc
hi cppBoolean           guifg=#A06DC8  ctermfg=134            " true, false
hi cppRawStringDelimiter guifg=#D4A020 ctermfg=178
hi cppNumber            guifg=#D4A020  ctermfg=178
" Preprocessor
hi cPreCondit           guifg=#7B4F9E  ctermfg=97
hi cDefine              guifg=#A06DC8  ctermfg=134
hi cInclude             guifg=#A06DC8  ctermfg=134
hi cIncluded            guifg=#E8D080  ctermfg=222            " the <filename> in #include

" ------------------------------------------------------------
" Java
" ------------------------------------------------------------
hi javaType             guifg=#4A9090  ctermfg=72   gui=bold
hi javaTypedef          guifg=#4A9090  ctermfg=72
hi javaClassDecl        guifg=#E05252  ctermfg=203  gui=bold
hi javaScopeDecl        guifg=#E05252  ctermfg=203  gui=bold
hi javaStorageClass     guifg=#4A9090  ctermfg=72
hi javaBoolean          guifg=#A06DC8  ctermfg=134
hi javaConstant         guifg=#D4A020  ctermfg=178
hi javaAnnotation       guifg=#A06DC8  ctermfg=134  gui=bold
hi javaDocComment       guifg=#AE97CC  ctermfg=146  gui=italic
hi javaDocTags          guifg=#5B8FD4  ctermfg=111  gui=italic
hi javaDocParam         guifg=#8AB4E8  ctermfg=117  gui=italic
hi javaLangObject       guifg=#4A9090  ctermfg=72
hi javaOperator         guifg=#E05252  ctermfg=203
hi javaExceptions       guifg=#E05252  ctermfg=203
hi javaStatement        guifg=#E05252  ctermfg=203  gui=bold

" ------------------------------------------------------------
" Rust
" ------------------------------------------------------------
hi rustKeyword          guifg=#E05252  ctermfg=203  gui=bold
hi rustModifier         guifg=#A06DC8  ctermfg=134
hi rustStorage          guifg=#4A9090  ctermfg=72
hi rustStructure        guifg=#4A9090  ctermfg=72   gui=bold
hi rustType             guifg=#4A9090  ctermfg=72   gui=bold
hi rustTrait            guifg=#4A9090  ctermfg=72   gui=bold
hi rustEnum             guifg=#4A9090  ctermfg=72
hi rustEnumVariant      guifg=#C86020  ctermfg=166
hi rustMacro            guifg=#A06DC8  ctermfg=134  gui=bold
hi rustMacroVariable    guifg=#C86020  ctermfg=166
hi rustLifetime         guifg=#C86020  ctermfg=166  gui=italic
hi rustLabel            guifg=#C86020  ctermfg=166
hi rustSelf             guifg=#5B8FD4  ctermfg=111  gui=italic
hi rustFuncName         guifg=#A06DC8  ctermfg=134  gui=bold
hi rustSigil            guifg=#5B8FD4  ctermfg=111
hi rustOperator         guifg=#C86020  ctermfg=166
hi rustArrowCharacter   guifg=#C86020  ctermfg=166
hi rustFatArrowCharacter guifg=#E05252 ctermfg=203
hi rustString           guifg=#E8D080  ctermfg=222
hi rustStringDelimiter  guifg=#D4A020  ctermfg=178
hi rustNumber           guifg=#D4A020  ctermfg=178
hi rustBoolean          guifg=#A06DC8  ctermfg=134
hi rustAttribute        guifg=#A06DC8  ctermfg=134
hi rustDerive           guifg=#A06DC8  ctermfg=134  gui=italic
hi rustCommentLine      guifg=#9986BC  ctermfg=139  gui=italic
hi rustCommentLineDoc   guifg=#AE97CC  ctermfg=146  gui=italic

" ------------------------------------------------------------
" Go
" ------------------------------------------------------------
hi goKeyword            guifg=#E05252  ctermfg=203  gui=bold
hi goDeclaration        guifg=#E05252  ctermfg=203  gui=bold
hi goStatement          guifg=#E05252  ctermfg=203
hi goDeclType           guifg=#4A9090  ctermfg=72   gui=bold
hi goType               guifg=#4A9090  ctermfg=72
hi goBuiltins           guifg=#A06DC8  ctermfg=134  gui=bold
hi goBuiltinVariable    guifg=#8AB4E8  ctermfg=117
hi goBoolean            guifg=#A06DC8  ctermfg=134
hi goConst              guifg=#D4A020  ctermfg=178
hi goVar                guifg=#8AB4E8  ctermfg=117
hi goField              guifg=#8AB4E8  ctermfg=117
hi goFunction           guifg=#A06DC8  ctermfg=134  gui=bold
hi goMethod             guifg=#A06DC8  ctermfg=134  gui=bold
hi goPackage            guifg=#A06DC8  ctermfg=134
hi goImport             guifg=#A06DC8  ctermfg=134
hi goOperator           guifg=#C86020  ctermfg=166
hi goSignedInts         guifg=#4A9090  ctermfg=72
hi goUnsignedInts       guifg=#4A9090  ctermfg=72
hi goFloats             guifg=#4A9090  ctermfg=72
hi goComplexes          guifg=#4A9090  ctermfg=72
hi goFormatSpecifier    guifg=#4A9090  ctermfg=72
hi goVarArgs            guifg=#C86020  ctermfg=166
hi goReceiverType       guifg=#4A9090  ctermfg=72   gui=italic
hi goEscapeC            guifg=#C86020  ctermfg=166

" ------------------------------------------------------------
" Pascal / Delphi
" ------------------------------------------------------------
hi pascalKeyword        guifg=#E05252  ctermfg=203  gui=bold
hi pascalString         guifg=#E8D080  ctermfg=222
hi pascalNumber         guifg=#D4A020  ctermfg=178
hi pascalFloat          guifg=#D4A020  ctermfg=178
hi pascalType           guifg=#4A9090  ctermfg=72   gui=bold
hi pascalBoolean        guifg=#A06DC8  ctermfg=134
hi pascalOperator       guifg=#D4C8E8  ctermfg=189
hi pascalLabel          guifg=#C86020  ctermfg=166
hi pascalFunction       guifg=#A06DC8  ctermfg=134  gui=bold
hi pascalProcedure      guifg=#A06DC8  ctermfg=134  gui=bold
hi pascalIdentifier     guifg=#8AB4E8  ctermfg=117
hi pascalSymbol         guifg=#5B8FD4  ctermfg=111
hi pascalPreProc        guifg=#A06DC8  ctermfg=134
hi pascalTodo           guifg=#0D0918  guibg=#D4A020  ctermfg=232  ctermbg=178  gui=bold

" ------------------------------------------------------------
" JSON
" ------------------------------------------------------------
hi jsonKeyword          guifg=#8AB4E8  ctermfg=117
hi jsonString           guifg=#E8D080  ctermfg=222
hi jsonBoolean          guifg=#A06DC8  ctermfg=134
hi jsonNull             guifg=#A06DC8  ctermfg=134
hi jsonNumber           guifg=#D4A020  ctermfg=178
hi jsonBraces           guifg=#D4C8E8  ctermfg=189
hi jsonBrackets         guifg=#C86020  ctermfg=166
hi jsonComma            guifg=#D4C8E8  ctermfg=189
hi jsonQuote            guifg=#AE97CC  ctermfg=146
hi jsonNoise            guifg=#D4C8E8  ctermfg=189

" ------------------------------------------------------------
" YAML
" ------------------------------------------------------------
hi yamlKey              guifg=#8AB4E8  ctermfg=117  gui=bold
hi yamlAnchor           guifg=#A06DC8  ctermfg=134
hi yamlAlias            guifg=#4A9090  ctermfg=72
hi yamlDocumentStart    guifg=#E05252  ctermfg=203  gui=bold
hi yamlDocumentEnd      guifg=#E05252  ctermfg=203  gui=bold
hi yamlBlockCollectionItemStart guifg=#C86020 ctermfg=166
hi yamlFlowIndicator    guifg=#D4C8E8  ctermfg=189
hi yamlBool             guifg=#A06DC8  ctermfg=134
hi yamlNull             guifg=#A06DC8  ctermfg=134
hi yamlInteger          guifg=#D4A020  ctermfg=178
hi yamlFloat            guifg=#D4A020  ctermfg=178
hi yamlString           guifg=#E8D080  ctermfg=222
hi yamlPlainScalar      guifg=#D4C8E8  ctermfg=189
hi yamlComment          guifg=#9986BC  ctermfg=139  gui=italic
hi yamlTag              guifg=#C86020  ctermfg=166

" ------------------------------------------------------------
" Markdown
" ------------------------------------------------------------
hi markdownH1               guifg=#F4F0E8  ctermfg=231  gui=bold  cterm=bold
hi markdownH2               guifg=#E8D080  ctermfg=222  gui=bold  cterm=bold
hi markdownH3               guifg=#D4A020  ctermfg=178  gui=bold
hi markdownH4               guifg=#C86020  ctermfg=166  gui=bold
hi markdownH5               guifg=#E05252  ctermfg=203
hi markdownH6               guifg=#A06DC8  ctermfg=134
hi markdownHeadingDelimiter guifg=#E05252  ctermfg=203  gui=bold
hi markdownBold             guifg=#F4F0E8  ctermfg=231  gui=bold  cterm=bold
hi markdownItalic           guifg=#E8D080  ctermfg=222  gui=italic
hi markdownBoldItalic       guifg=#F4F0E8  ctermfg=231  gui=bold,italic
hi markdownCode             guifg=#4A9090  ctermfg=72   guibg=#1A0F2E  ctermbg=234
hi markdownCodeBlock        guifg=#4A9090  ctermfg=72
hi markdownCodeDelimiter    guifg=#D4A020  ctermfg=178
hi markdownBlockquote       guifg=#AE97CC  ctermfg=146  gui=italic
hi markdownListMarker       guifg=#E05252  ctermfg=203  gui=bold
hi markdownOrderedListMarker guifg=#C86020 ctermfg=166  gui=bold
hi markdownRule             guifg=#89769F  ctermfg=103
hi markdownLinkText         guifg=#8AB4E8  ctermfg=117  gui=underline
hi markdownLinkDelimiter    guifg=#89769F  ctermfg=103
hi markdownUrl              guifg=#5B8FD4  ctermfg=111  gui=underline
hi markdownUrlTitle         guifg=#E8D080  ctermfg=222
hi markdownIdDeclaration    guifg=#A06DC8  ctermfg=134
hi markdownId               guifg=#D4A020  ctermfg=178
hi markdownAutomaticLink    guifg=#5B8FD4  ctermfg=111  gui=underline

" ------------------------------------------------------------
" BASH / Shell
" ------------------------------------------------------------
hi bashStatement        guifg=#E05252  ctermfg=203  gui=bold
hi shStatement          guifg=#E05252  ctermfg=203  gui=bold
hi shCommandSub         guifg=#4A9090  ctermfg=72
hi shDeref              guifg=#C86020  ctermfg=166
hi shVariable           guifg=#8AB4E8  ctermfg=117
hi shVarAssign          guifg=#8AB4E8  ctermfg=117
hi shSpecialVar         guifg=#C86020  ctermfg=166  gui=bold
hi shOperator           guifg=#C86020  ctermfg=166
hi shOption             guifg=#D4C8E8  ctermfg=189
hi shPipe               guifg=#E05252  ctermfg=203
hi shCtrlSeq            guifg=#C86020  ctermfg=166
hi shRange              guifg=#D4A020  ctermfg=178
hi shTestOpr            guifg=#D4C8E8  ctermfg=189
hi shCmdSubRegion       guifg=#4A9090  ctermfg=72
hi shFunctionKey        guifg=#E05252  ctermfg=203  gui=bold
hi shFunction           guifg=#A06DC8  ctermfg=134  gui=bold
hi shHereDoc            guifg=#E8D080  ctermfg=222
hi shQuote              guifg=#E8D080  ctermfg=222
hi shDoubleQuote        guifg=#E8D080  ctermfg=222
hi shSingleQuote        guifg=#E8D080  ctermfg=222
hi shComment            guifg=#9986BC  ctermfg=139  gui=italic

" ------------------------------------------------------------
" PowerShell
" ------------------------------------------------------------
hi ps1Keyword           guifg=#E05252  ctermfg=203  gui=bold
hi ps1Function          guifg=#A06DC8  ctermfg=134  gui=bold
hi ps1Variable          guifg=#C86020  ctermfg=166
hi ps1Boolean           guifg=#A06DC8  ctermfg=134
hi ps1Number            guifg=#D4A020  ctermfg=178
hi ps1String            guifg=#E8D080  ctermfg=222
hi ps1Type              guifg=#4A9090  ctermfg=72   gui=bold
hi ps1CmdletBinding     guifg=#A06DC8  ctermfg=134
hi ps1Comment           guifg=#9986BC  ctermfg=139  gui=italic
hi ps1CommentDoc        guifg=#AE97CC  ctermfg=146  gui=italic
hi ps1Operator          guifg=#C86020  ctermfg=166
hi ps1BuiltIn           guifg=#4A9090  ctermfg=72
hi ps1Cmdlet            guifg=#A06DC8  ctermfg=134
hi ps1Constant          guifg=#D4A020  ctermfg=178
hi ps1Escape            guifg=#C86020  ctermfg=166

" ------------------------------------------------------------
" LISP (Common Lisp, Emacs Lisp)
" ------------------------------------------------------------
hi lispKey              guifg=#E05252  ctermfg=203  gui=bold
hi lispFunc             guifg=#A06DC8  ctermfg=134  gui=bold
hi lispVar              guifg=#8AB4E8  ctermfg=117
hi lispDecl             guifg=#E05252  ctermfg=203  gui=bold
hi lispSymbol           guifg=#5B8FD4  ctermfg=111
hi lispAtom             guifg=#D4A020  ctermfg=178
hi lispString           guifg=#E8D080  ctermfg=222
hi lispNumber           guifg=#D4A020  ctermfg=178
hi lispSpecial          guifg=#A06DC8  ctermfg=134
hi lispBracket          guifg=#C86020  ctermfg=166
hi lispList             guifg=#D4C8E8  ctermfg=189
hi lispBarSymbol        guifg=#4A9090  ctermfg=72
hi lispComment          guifg=#9986BC  ctermfg=139  gui=italic
hi lispCommentString    guifg=#AE97CC  ctermfg=146  gui=italic

" ------------------------------------------------------------
" Scheme (Racket, Guile, R7RS)
" ------------------------------------------------------------
hi schemeKeyword        guifg=#E05252  ctermfg=203  gui=bold
hi schemeSyntax         guifg=#A06DC8  ctermfg=134  gui=bold
hi schemeFunc           guifg=#A06DC8  ctermfg=134  gui=bold
hi schemeBoolean        guifg=#A06DC8  ctermfg=134
hi schemeNumber         guifg=#D4A020  ctermfg=178
hi schemeString         guifg=#E8D080  ctermfg=222
hi schemeCharacter      guifg=#C86020  ctermfg=166
hi schemeSymbol         guifg=#5B8FD4  ctermfg=111
hi schemeVector         guifg=#4A9090  ctermfg=72
hi schemeParen          guifg=#C86020  ctermfg=166
hi schemeComment        guifg=#9986BC  ctermfg=139  gui=italic
hi racketKeyword        guifg=#E05252  ctermfg=203  gui=bold
hi racketSyntax         guifg=#A06DC8  ctermfg=134
hi racketFunc           guifg=#A06DC8  ctermfg=134  gui=bold

" ------------------------------------------------------------
" Vim script
" ------------------------------------------------------------
hi vimCommand           guifg=#E05252  ctermfg=203  gui=bold
hi vimVar               guifg=#8AB4E8  ctermfg=117
hi vimString            guifg=#E8D080  ctermfg=222
hi vimOption            guifg=#5B8FD4  ctermfg=111
hi vimAutoCmd           guifg=#A06DC8  ctermfg=134
hi vimFunction          guifg=#A06DC8  ctermfg=134  gui=bold
hi vimUserFunc          guifg=#A06DC8  ctermfg=134
hi vimHighlight         guifg=#4A9090  ctermfg=72
hi vimGroup             guifg=#5B8FD4  ctermfg=111
hi vimHiGroup           guifg=#5B8FD4  ctermfg=111
hi vimSet               guifg=#C86020  ctermfg=166
hi vimSetEqual          guifg=#D4C8E8  ctermfg=189
hi vimCommentTitle      guifg=#AE97CC  ctermfg=146  gui=italic,bold
hi vimContinue          guifg=#9986BC  ctermfg=139

" ------------------------------------------------------------
" HTML / HTML5
" ------------------------------------------------------------
hi htmlTag              guifg=#89769F  ctermfg=103
hi htmlEndTag           guifg=#89769F  ctermfg=103
hi htmlTagName          guifg=#E05252  ctermfg=203  gui=bold
hi htmlSpecialTagName   guifg=#E05252  ctermfg=203  gui=bold
hi htmlArg              guifg=#8AB4E8  ctermfg=117
hi htmlString           guifg=#E8D080  ctermfg=222
hi htmlValue            guifg=#E8D080  ctermfg=222
hi htmlTitle            guifg=#F4F0E8  ctermfg=231  gui=bold
hi htmlH1               guifg=#F4F0E8  ctermfg=231  gui=bold
hi htmlH2               guifg=#E8D080  ctermfg=222  gui=bold
hi htmlH3               guifg=#D4A020  ctermfg=178  gui=bold
hi htmlH4               guifg=#C86020  ctermfg=166
hi htmlH5               guifg=#E05252  ctermfg=203
hi htmlH6               guifg=#A06DC8  ctermfg=134
hi htmlLink             guifg=#5B8FD4  ctermfg=111  gui=underline
hi htmlBold             guifg=#F4F0E8  ctermfg=231  gui=bold
hi htmlItalic           guifg=#E8D080  ctermfg=222  gui=italic
hi htmlBoldItalic       guifg=#F4F0E8  ctermfg=231  gui=bold,italic
hi htmlComment          guifg=#9986BC  ctermfg=139  gui=italic
hi htmlCommentPart      guifg=#9986BC  ctermfg=139  gui=italic
hi htmlSpecialChar      guifg=#C86020  ctermfg=166
hi htmlEvent            guifg=#A06DC8  ctermfg=134
hi htmlCSSStyleComment  guifg=#9986BC  ctermfg=139  gui=italic
hi htmlScriptTag        guifg=#89769F  ctermfg=103
hi htmlPreStmt          guifg=#A06DC8  ctermfg=134
hi htmlPreAttr          guifg=#8AB4E8  ctermfg=117
hi htmlPreError         guifg=#E05252  ctermfg=203

" ------------------------------------------------------------
" CSS / SCSS / SASS
" ------------------------------------------------------------
hi cssTagName           guifg=#E05252  ctermfg=203  gui=bold
hi cssClassName         guifg=#E8D080  ctermfg=222  gui=bold
hi cssClassNameDot      guifg=#D4A020  ctermfg=178
hi cssIdentifier        guifg=#E8D080  ctermfg=222
hi cssIdChar            guifg=#C86020  ctermfg=166
hi cssPseudoClassId     guifg=#A06DC8  ctermfg=134
hi cssPseudoClassFn     guifg=#A06DC8  ctermfg=134
hi cssPseudoClass       guifg=#A06DC8  ctermfg=134
hi cssAtRule            guifg=#E05252  ctermfg=203  gui=bold
hi cssAtKeyword         guifg=#E05252  ctermfg=203  gui=bold
hi cssMediaType         guifg=#4A9090  ctermfg=72
hi cssProperty          guifg=#8AB4E8  ctermfg=117
hi cssValueLength       guifg=#D4A020  ctermfg=178
hi cssValueNumber       guifg=#D4A020  ctermfg=178
hi cssValueAngle        guifg=#D4A020  ctermfg=178
hi cssValueTime         guifg=#D4A020  ctermfg=178
hi cssValueFrequency    guifg=#D4A020  ctermfg=178
hi cssValueInteger      guifg=#D4A020  ctermfg=178
hi cssColor             guifg=#4A9090  ctermfg=72
hi cssColorProp         guifg=#4A9090  ctermfg=72
hi cssStringQ           guifg=#E8D080  ctermfg=222
hi cssStringQQ          guifg=#E8D080  ctermfg=222
hi cssURL               guifg=#5B8FD4  ctermfg=111  gui=underline
hi cssImportant         guifg=#E05252  ctermfg=203  gui=bold
hi cssBraces            guifg=#D4C8E8  ctermfg=189
hi cssBracket           guifg=#D4C8E8  ctermfg=189
hi cssUnitDecorators    guifg=#C86020  ctermfg=166
hi cssFunctionName      guifg=#A06DC8  ctermfg=134
hi cssFunctionComma     guifg=#D4C8E8  ctermfg=189
hi cssComment           guifg=#9986BC  ctermfg=139  gui=italic
hi cssVendor            guifg=#7B4F9E  ctermfg=97
hi cssDefinition        guifg=#8AB4E8  ctermfg=117
hi cssNoise             guifg=#89769F  ctermfg=103
hi cssSelectorOp        guifg=#C86020  ctermfg=166
hi cssSelectorOp2       guifg=#C86020  ctermfg=166
hi cssAnimationProp     guifg=#8AB4E8  ctermfg=117
hi cssTransitionProp    guifg=#8AB4E8  ctermfg=117
" SCSS extras
hi scssVariable         guifg=#C86020  ctermfg=166
hi scssVariableAssignment guifg=#D4C8E8 ctermfg=189
hi scssMixinName        guifg=#8AB4E8  ctermfg=117  gui=bold
hi scssInclude          guifg=#A06DC8  ctermfg=134
hi scssExtend           guifg=#A06DC8  ctermfg=134
hi scssReturn           guifg=#E05252  ctermfg=203
hi scssDefault          guifg=#A06DC8  ctermfg=134
hi scssNestedProperty   guifg=#8AB4E8  ctermfg=117
hi scssComment          guifg=#9986BC  ctermfg=139  gui=italic

" ============================================================
" GIT / SIGNS (GitGutter, Signify etc.)
" ============================================================
hi GitGutterAdd         guifg=#4A9090  ctermfg=72
hi GitGutterChange      guifg=#D4A020  ctermfg=178
hi GitGutterDelete      guifg=#E05252  ctermfg=203
hi SignifySignAdd        guifg=#4A9090  ctermfg=72
hi SignifySignChange     guifg=#D4A020  ctermfg=178
hi SignifySignDelete     guifg=#E05252  ctermfg=203

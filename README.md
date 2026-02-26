# 🌸 Nebula Drift - Rosette — A Vim Colour Scheme

> *"A stellar nursery, 5,000 light-years away, in the constellation Monoceros — the unicorn."*

A Vim colour scheme drawn from the cosmic palette of the Rosette Nebula (NGC 2244),
captured by ESA's Herschel Space Observatory. Crimson star-forming clouds, violet gas wisps,
celestial blue emission regions, and solar gold starlight — all at your fingertips.

---

## Screenshot

![Nebula Drift: Rosette screenshot 01](assets/screenshot_01.png)
![Nebula Drift: Rosette screenshot 02](assets/screenshot_02.png)

---

## Palette

| Name           | Hex       | Used For                          |
|----------------|-----------|-----------------------------------|
| Void Black     | `#0D0918` | Background                        |
| Stellar Red    | `#C43030` | Keywords, statements              |
| Solar Gold     | `#D4A020` | Constants, numbers                |
| Young Star     | `#E8D080` | Strings                           |
| Celestial Blue | `#8AB4E8` | Identifiers, functions            |
| Iris Blue      | `#5B8FD4` | References (self, this, links)    |
| Nebula Teal    | `#4A9090` | Types, structures, Git additions  |
| Violet Flame   | `#A06DC8` | Preprocessor, macros, decorators  |
| Flame Orange   | `#C86020` | Characters, labels, variables     |
| Stardust       | `#4A3A6A` | Comments                          |
| White Hot      | `#F4F0E8` | Selected text, cursor             |

---

## Installation

### [vim-plug](https://github.com/junegunn/vim-plug)

```vim
Plug 'ikelaiah/nebula-drift-rosette.vim'
```

Then in your `.vimrc`:

```vim
colorscheme nebula_drift_rosette
```

### [Packer.nvim](https://github.com/wbthomason/packer.nvim)

```lua
use 'ikelaiah/nebula-drift-rosette.vim'
```

### [Lazy.nvim](https://github.com/folke/lazy.nvim)

```lua
{ 'ikelaiah/nebula-drift-rosette.vim' }
```

### Manual

Copy `colors/nebula_drift_rosette.vim` into your `~/.vim/colors/` directory (or
`~\vimfiles\colors\` on Windows), then add to your `.vimrc`:

```vim
colorscheme nebula_drift_rosette
```

---

## Requirements

- Vim 7.0+ or Neovim
- A terminal with 256-colour support (for best results, a true-colour terminal with `set termguicolors`)

For the richest rendering of the nebula's hues, add this to your `.vimrc`:

```vim
set termguicolors
```

> **Note on `background`:** You do not need to manually set `set background=dark` — the theme sets it automatically when loaded. Be careful not to place `set background=dark` *after* the `colorscheme` line in your `.vimrc`, as this can cause Vim to reload the scheme unexpectedly. The safe order is always:
> ```vim
> " ✅ Correct
> colorscheme nebula_drift_rosette
>
> " ❌ Avoid
> set background=dark
> colorscheme nebula_drift_rosette
> ```

---

## Features

- Full syntax highlighting coverage for all standard Vim groups
- Supports GitGutter / Signify signs
- Diff colours
- Spell-check highlighting

### Language Support

Dedicated, language-specific highlight groups for:

| Language | Language | Language |
|---|---|---|
| SQL (DB2, MySQL, PostgreSQL) | Python | JavaScript / TypeScript |
| PHP | C | C++ |
| Java | Rust | Go |
| Pascal / Delphi | JSON | YAML |
| Markdown | Bash / Shell | PowerShell |
| LISP | Scheme / Racket | HTML / HTML5 |
| CSS / SCSS / SASS | Vim script | |

All other languages fall back gracefully to the universal highlight groups.

> **Note on user-defined type names:** Vim's built-in syntax engine does not distinguish between a user-defined class or struct name (e.g. `ColorEntry`, `StarCluster`) and a regular variable name — both are treated as plain identifiers. This is a fundamental limitation shared by all zero-dependency Vim colour schemes. Built-in types (`int`, `string`, `size_t` etc.) are correctly coloured in **Nebula Teal**. For full semantic separation of user-defined types, an LSP plugin such as `nvim-lsp` or `coc.nvim` is required — but that is intentionally outside the scope of this scheme.

---

## Inspiration

The palette was extracted from ESA/Herschel imagery of the **Nebula Drift - Rosette**, a stellar
nursery approximately 5,000 light-years from Earth in the constellation Monoceros (the unicorn).
The nebula's vivid crimson, violet, and blue tones make for a striking yet readable dark theme.

*Image credit: ESA and the PACS, SPIRE & HSC consortia, F. Motte AIM Saclay,
CEA/IRFU — CNRS/INSU — U.ParisDiderot for the HOBYS key programme.*

---

## License

MIT — free as starlight, open as the cosmos.
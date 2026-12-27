# 🌸 Nebula Drift - Rosette — A Vim Colour Scheme

> *"A stellar nursery, 5,000 light-years away, in the constellation Monoceros — the unicorn."*

A Vim colour scheme drawn from the cosmic palette of the Rosette Nebula (NGC 2244),
captured by ESA's Herschel Space Observatory. Crimson star-forming clouds, violet gas wisps,
celestial blue emission regions, and solar gold starlight — all at your fingertips.

---

## Screenshots

These previews show the earlier palette. The current version brightens comments, line numbers and keywords.

![Nebula Drift: Rosette screenshot 01](assets/screenshot_01.png)
![Nebula Drift: Rosette screenshot 02](assets/screenshot_02.png)

---

## Palette

| Name           | Hex       | Used For                          |
|----------------|-----------|-----------------------------------|
| Void Black     | `#0D0918` | Background                       |
| Stellar Red    | `#E05252` | Keywords, statements             |
| Solar Gold     | `#D4A020` | Constants, numbers               |
| Young Star     | `#E8D080` | Strings                          |
| Celestial Blue | `#8AB4E8` | Identifiers, semantic variables  |
| Iris Blue      | `#5B8FD4` | Symbols, some references         |
| Nebula Teal    | `#4A9090` | Types, structures, Git additions |
| Violet Flame   | `#A06DC8` | Functions, macros, decorators    |
| Flame Orange   | `#C86020` | Characters, labels, operators    |
| Stardust       | `#9986BC` | Comments                         |
| Dust Violet    | `#89769F` | Line numbers, inactive tabs      |
| White Hot      | `#F4F0E8` | Selected menu item, cursor       |

---

## Requirements

- Vim or Neovim with syntax highlighting enabled
- A GUI, a 256-colour terminal or a true-colour terminal

## Installation

Choose one installation method. The scheme sets a dark background automatically.

### [vim-plug](https://github.com/junegunn/vim-plug)

Add this line between `plug#begin()` and `plug#end()`, then run `:PlugInstall`.

```vim
Plug 'ikelaiah/nebula-drift-rosette'
```

After `plug#end()`, add the activation command shown below.

### [Packer.nvim](https://github.com/wbthomason/packer.nvim)

```lua
use {
  'ikelaiah/nebula-drift-rosette',
  config = function()
    vim.cmd('colorscheme nebula_drift_rosette')
  end,
}
```

### [lazy.nvim](https://github.com/folke/lazy.nvim)

```lua
{
  'ikelaiah/nebula-drift-rosette',
  lazy = false,
  priority = 1000,
  config = function()
    vim.cmd('colorscheme nebula_drift_rosette')
  end,
}
```

### Manual

Copy [nebula_drift_rosette.vim](colors/nebula_drift_rosette.vim) into
`~/.vim/colors/` (Vim), `~\vimfiles\colors\` (Vim on Windows) or the
`colors/` directory under Neovim's `stdpath('config')`.

### Activation for vim-plug and manual installs

In `.vimrc` or `init.vim`:

```vim
" Optional in a true-colour terminal: set termguicolors
colorscheme nebula_drift_rosette
```

In `init.lua`, use `vim.cmd('colorscheme nebula_drift_rosette')`.
Plugin installs also accept the original `nebula-drift-rosette` name.

---

## Features

- Standard Vim syntax groups and Neovim Tree-sitter and LSP highlights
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

Highlighting depends on the syntax groups your editor or plugins supply.
For example, a basic syntax file may treat class names and variables alike.
When Neovim receives distinct Tree-sitter captures or LSP semantic tokens,
the theme can colour types, variables and functions separately.

## Testing

From the repository root, run either or both commands with Vim 9.1 or Neovim 0.11:

```sh
vim -Nu NONE -i NONE -n -es -S tests/smoke.vim
nvim --headless -u NONE -i NONE -n -S tests/smoke.vim
```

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

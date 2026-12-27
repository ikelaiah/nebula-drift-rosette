# 🌸 Nebula Drift - Rosette — A Vim Colour Scheme

[![CI](https://github.com/ikelaiah/nebula-drift-rosette/actions/workflows/test.yml/badge.svg)](https://github.com/ikelaiah/nebula-drift-rosette/actions/workflows/test.yml)
[![Release](https://img.shields.io/github/v/release/ikelaiah/nebula-drift-rosette)](https://github.com/ikelaiah/nebula-drift-rosette/releases/latest)
[Changelog](CHANGELOG.md)

> *"A stellar nursery, 5,000 light-years away, in the constellation Monoceros — the unicorn."*

A Vim colour scheme drawn from the cosmic palette of the Rosette Nebula (NGC 2244),
captured by ESA's Herschel Space Observatory. Crimson star-forming clouds, violet gas wisps,
celestial blue emission regions, and solar gold starlight — all at your fingertips.

---

## Screenshots

Python and SQL in GVim. Select a preview to see it at full size.

| Rosette Dark | Rosette Light |
|---|---|
| ![Python in Rosette Dark](assets/dark/py.png) | ![Python in Rosette Light](assets/light/py.png) |
| ![SQL in Rosette Dark](assets/dark/sql.png) | ![SQL in Rosette Light](assets/light/sql.png) |

## Dark palette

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

## Light palette

| Role | Colour | Role | Colour |
|---|---|---|---|
| Background | `#FAF7F5` | Foreground | `#352C40` |
| Comment | `#756580` | Keyword | `#A52535` |
| Function | `#7742A0` | Identifier | `#285A91` |
| Type | `#246B69` | String | `#795900` |
| Number | `#875100` | Operator | `#A34716` |
| Selection | `#E5D9EF` | Cursor line | `#F0EAF3` |

## Requirements

- Vim or Neovim with syntax highlighting enabled
- A GUI, a 256-colour terminal or a true-colour terminal

## Installation

Choose one installation method. Use `set background=dark` or `set background=light`
before loading the theme to select a variant explicitly.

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
set background=dark
colorscheme nebula_drift_rosette
```

In `init.lua`, use `vim.cmd('colorscheme nebula_drift_rosette')`.
Plugin installs also accept the original `nebula-drift-rosette` name.

---

## Switching variants

Use `:set background=light` or `:set background=dark` to change the active
theme without restarting. Both variants use the same file.

```vim
set background=light
colorscheme nebula_drift_rosette
```

```lua
vim.opt.background = "light"
vim.cmd.colorscheme("nebula_drift_rosette")
```

## Features

- Standard Vim syntax groups and Neovim Tree-sitter and LSP highlights
- Supports GitGutter / Signify signs
- Diff colours
- Spell-check highlighting

### Neovim integrations

Rosette provides highlight groups for native diagnostics, floating windows,
completion menus, Telescope, Gitsigns, Neo-tree, nvim-tree, which-key, nvim-cmp
and blink.cmp. The theme never installs or loads these plugins.

For Lualine, install the whole plugin or extract the release ZIP into a directory
on your runtime path. The standalone Vim file contains all colour groups.
The Lualine module lives separately under `lua/lualine/themes/` and uses
Neovim 0.9 or later. Load Rosette before configuring Lualine.

```lua
vim.cmd.colorscheme("nebula_drift_rosette")
require("lualine").setup({
  options = { theme = "nebula_drift_rosette" },
})
```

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

CI checks both variants and live switching. It also exports the active highlight colours in each editor and checks text contrast
against a 4.5:1 minimum. To run this locally, set `ROSETTE_REPORT` to a temporary
JSON file before running either command, then run `python3 tests/contrast.py "$ROSETTE_REPORT"`.

## Publishing a release

Push a stable version tag from the commit you want to release. For example, to
publish version 1.0.1 from an up-to-date main branch:

```sh
git tag -a v1.0.1 -m "Nebula Drift: Rosette v1.0.1"
git push origin refs/tags/v1.0.1
```

The [workflow](.github/workflows/test.yml) tests Vim and Neovim, builds the
plugin ZIP with both colour scheme filenames, the Lualine module and the licence, and verifies the
archive. Only tags matching `vMAJOR.MINOR.PATCH` publish a stable GitHub release.
Branches, pull requests and other tags produce a preview artifact for seven days.

The release includes generated notes, the ZIP, the standalone Vim file and
`SHA256SUMS`. Download all three files into one directory and run
`sha256sum --check SHA256SUMS` to verify them. Publishing uses the built-in
GitHub Actions token. No personal access token is needed.

After publication, the workflow downloads the three public assets for that tag,
checks both SHA-256 entries, compares the standalone file and ZIP contents with
the tagged source, and reruns the Vim and Neovim tests on the downloaded plugin.
A failed check marks the run as failed and leaves the release published.

To recheck an existing release without publishing, open **Actions → Verify
Rosette in Vim and Neovim → Run workflow**, select `main`, and enter the
published tag (for example, `v1.0.1`).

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

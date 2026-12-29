# 🌸 Nebula Drift - Rosette — A Vim Colour Scheme

> [!IMPORTANT]
> **Development has moved to [Nebula Drift](https://github.com/ikelaiah/nebula-drift).**
> Omega and Rosette now ship together. Use the unified repository for [new releases](https://github.com/ikelaiah/nebula-drift/releases/latest), [issues](https://github.com/ikelaiah/nebula-drift/issues) and pull requests.
>
> Replace the individual plugin with `ikelaiah/nebula-drift`. Change `nebula_drift_rosette` to `nebula-drift-rosette` in your colourscheme command, Lualine theme and `ColorScheme` callbacks. Keep underscores in `g:nebula_drift_rosette_*` options.
> See the [migration guide](https://github.com/ikelaiah/nebula-drift/blob/main/MIGRATION.md).
>
> The instructions below cover the legacy plugin. To stay on v1, pin [v1.5.0](https://github.com/ikelaiah/nebula-drift-rosette/releases/tag/v1.5.0).

[![CI](https://github.com/ikelaiah/nebula-drift-rosette/actions/workflows/test.yml/badge.svg)](https://github.com/ikelaiah/nebula-drift-rosette/actions/workflows/test.yml)
[![Release](https://img.shields.io/github/v/release/ikelaiah/nebula-drift-rosette)](https://github.com/ikelaiah/nebula-drift-rosette/releases/latest)
[Changelog](CHANGELOG.md)

> *"A stellar nursery, 5,000 light-years away, in the constellation Monoceros — the unicorn."*

A Vim and Neovim colour scheme drawn from the cosmic palette of the Rosette Nebula (NGC 2244),
captured by ESA's Herschel Space Observatory. Crimson star-forming clouds, violet gas wisps,
celestial blue emission regions, and solar gold starlight — all at your fingertips.

---

[Accessibility and customisation](#accessibility-and-customisation) · [Ecosystem](#ecosystem) · [Neovim plugin gallery](#plugin-gallery) · [Git Bash and Windows Terminal](#git-bash-and-windows-terminal) · [Alacritty and kitty](#alacritty-and-kitty)

## Screenshots

GVim in standard and [high contrast](#high-contrast) modes. Select a preview to see it at full size.

| Rosette Dark | Rosette Light |
|---|---|
| ![Python in Rosette Dark](assets/dark/py.png) | ![Python in Rosette Light](assets/light/py.png) |
| ![SQL in Rosette Dark](assets/dark/sql.png) | ![SQL in Rosette Light](assets/light/sql.png) |

| High contrast dark | High contrast light |
|---|---|
| ![Python in high contrast in Rosette dark](assets/dark/py-hc.png) | ![Python in high contrast in Rosette light](assets/light/py-hc.png) |

<details>
<summary>Compare Lua, INI and SQL</summary>

| Dark | Light |
|---|---|
| ![Lua in Rosette dark](assets/dark/lua.png) | ![Lua in Rosette light](assets/light/lua.png) |
| ![Lua in high contrast in Rosette dark](assets/dark/lua-hc.png) | ![Lua in high contrast in Rosette light](assets/light/lua-hc.png) |
| ![INI in Rosette dark](assets/dark/ini.png) | ![INI in Rosette light](assets/light/ini.png) |
| ![INI in high contrast in Rosette dark](assets/dark/ini-hc.png) | ![INI in high contrast in Rosette light](assets/light/ini-hc.png) |
| ![SQL in high contrast in Rosette dark](assets/dark/sql-hc.png) | ![SQL in high contrast in Rosette light](assets/light/sql-hc.png) |

</details>

## Ecosystem

All integrations support dark and light variants.

| Area | Integrations |
|---|---|
| [Editors](#installation) | Vim, GVim and Neovim |
| [File navigation and shortcuts](#plugin-gallery) | Telescope, Neo-tree, nvim-tree, which-key and fzf |
| [Completion and status](#neovim-integrations) | nvim-cmp, blink.cmp, coc.nvim, Lualine and mini.statusline |
| Version control | Gitsigns, GitGutter, Signify, Fugitive, mini.diff and built-in diffs |
| [Code navigation](#plugin-colours) | vim-illuminate and vim-indent-guides |
| Native highlighting | Tree-sitter, LSP semantic tokens, diagnostics, completion, floats and [language syntax](#language-support) |
| [Terminal profiles](#alacritty-and-kitty) | Alacritty and kitty |
| [Git Bash and Windows](#git-bash-and-windows-terminal) | Mintty and Windows Terminal |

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
| Flame Orange   | `#D16A27` | Characters, labels, operators    |
| Stardust       | `#9986BC` | Comments                         |
| Dust Violet    | `#907DA6` | Line numbers, inactive tabs      |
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

## Accessibility and customisation

Set options before loading Rosette. After editing an option, run
`:colorscheme nebula_drift_rosette` to apply it. See `:help nebula-drift-rosette`
for the full reference.

### High contrast

Both variants support high contrast. Choose `dark` or `light` as usual.

```vim
set background=dark
let g:nebula_drift_rosette_high_contrast = 1
colorscheme nebula_drift_rosette
```

```lua
vim.opt.background = "light"
vim.g.nebula_drift_rosette_high_contrast = true
vim.cmd.colorscheme("nebula_drift_rosette")
```

The high-contrast tests require **7:1** for primary text, syntax and diagnostics
on the opaque editor background in true colour and standard xterm-256.
Other tested text pairs, including menus and selections, retain a 4.5:1 minimum.
To restore standard colours, set the option to `0` in Vim or `false` in Lua.
Transparency, user overrides and terminal colour remapping can change these ratios.

### Transparent background

Set `let g:nebula_drift_rosette_transparent = 1` or
`vim.g.nebula_drift_rosette_transparent = true`. The editor and gutters inherit
the terminal background. The cursor line, menus and selections keep their colours.
Set opacity in the terminal itself. The default is opaque.

### Custom colours

Use `g:nebula_drift_rosette_colors` to override roles from [palette.toml](palette.toml)
per variant. Each pair contains a six-digit RGB colour and a terminal index from
0 to 255. For example, change functions and other violet highlights with either
of these configurations.

```vim
let g:nebula_drift_rosette_colors = {
      \ 'dark':  {'violet': ['#D7AFFF', 183]},
      \ 'light': {'violet': ['#5F0087', 54]}}
colorscheme nebula_drift_rosette
```

```lua
vim.g.nebula_drift_rosette_colors = {
  dark = { violet = { "#D7AFFF", 183 } },
  light = { violet = { "#5F0087", 54 } },
}
vim.cmd.colorscheme("nebula_drift_rosette")
```

Overrides take precedence over high contrast. Unknown roles and malformed
pairs are ignored. Clear the dictionary and reload to restore the palette.

### Neovim terminal buffers

New `:terminal` buffers use Rosette's 16 ANSI colours by default. Slots linked
to palette roles follow variant changes, high contrast and your overrides.
Existing terminal buffers keep their colours. Switching away restores previous
slots, including unset ones, and preserves edits made after Rosette loaded.
To keep your own terminal palette, set `vim.g.nebula_drift_rosette_terminal = false`
before loading Rosette. The external terminal presets remain independent.

## Features

- Standard Vim syntax groups and Neovim Tree-sitter and LSP highlights
- Supports GitGutter / Signify signs
- Diff colours
- Spell-check highlighting

### Plugin colours

- **mini.statusline** uses a distinct colour for each mode. **mini.diff** uses
  the same addition, change and deletion colours as Gitsigns.
- **Fugitive** distinguishes staged, unstaged and untracked files.
  **vim-illuminate** underlines references and adds bold emphasis to writes.
- **coc.nvim** uses Rosette for diagnostic signs, underlines, virtual text,
  floating windows, menu selections and semantic tokens.

If you use mini.nvim, load the theme before setting up your modules.

```lua
vim.cmd.colorscheme("nebula_drift_rosette")
require("mini.statusline").setup()
require("mini.diff").setup()
```

For **vim-indent-guides**, set `let g:indent_guides_auto_colors = 0` before
the plugin loads so it keeps Rosette's alternating guide colours.

For the **fzf Vim plugin**, map the picker elements to Rosette highlights.
Merge these entries with any existing `g:fzf_colors` settings.

```vim
let g:fzf_colors = {
      \ 'fg': ['fg', 'Normal'], 'bg': ['bg', 'Normal'],
      \ 'fg+': ['fg', 'PmenuSel'], 'bg+': ['bg', 'PmenuSel'],
      \ 'prompt': ['fg', 'fzf1'], 'pointer': ['fg', 'fzf2'],
      \ 'info': ['fg', 'fzf3']}
```

### Optional syntax matching

If your syntax files leave function calls, simple assignments or punctuation
uncoloured, try this option in C, C++, Java, JavaScript or TypeScript.

```vim
let g:nebula_drift_rosette_heuristic_syntax = 1
colorscheme nebula_drift_rosette
```

In Neovim use `vim.g.nebula_drift_rosette_heuristic_syntax = true` before loading
the theme. These approximate matches are off by default. They can override native
syntax and mistake declarations for calls. Set the option to `0` or `false` and
reload Rosette to remove them. Switching themes also removes the matches.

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

#### Plugin gallery

Captured in Neovim 0.11.5 running in kitty. The Python examples use Lualine, sample diagnostics and a small completion source. The Lua example shows mini.diff against a sample revision and vim-illuminate highlighting references to `names`. The Fugitive example uses sample Git status data. Both new examples use mini.statusline. The which-key example uses text labels and hides the help footer with `show_help = false` for fonts without icon glyphs.

| Rosette Dark | Rosette Light |
|---|---|
| **Telescope**<br>![Telescope in Rosette dark](assets/dark/telescope.png) | **Telescope**<br>![Telescope in Rosette light](assets/light/telescope.png) |
| **Gitsigns, diagnostics and Lualine**<br>![Gitsigns, diagnostics and Lualine in Rosette dark](assets/dark/git.png) | **Gitsigns, diagnostics and Lualine**<br>![Gitsigns, diagnostics and Lualine in Rosette light](assets/light/git.png) |
| **mini.diff, vim-illuminate and mini.statusline**<br>![mini.diff, vim-illuminate and mini.statusline in Rosette dark](assets/dark/mini.png) | **mini.diff, vim-illuminate and mini.statusline**<br>![mini.diff, vim-illuminate and mini.statusline in Rosette light](assets/light/mini.png) |
| **Fugitive and mini.statusline**<br>![Fugitive and mini.statusline in Rosette dark](assets/dark/fugitive.png) | **Fugitive and mini.statusline**<br>![Fugitive and mini.statusline in Rosette light](assets/light/fugitive.png) |

<details>
<summary>File trees and which-key</summary>

| Rosette Dark | Rosette Light |
|---|---|
| **Neo-tree**<br>![Neo-tree in Rosette dark](assets/dark/neo.png) | **Neo-tree**<br>![Neo-tree in Rosette light](assets/light/neo.png) |
| **nvim-tree**<br>![nvim-tree in Rosette dark](assets/dark/tree.png) | **nvim-tree**<br>![nvim-tree in Rosette light](assets/light/tree.png) |
| **which-key**<br>![which-key in Rosette dark](assets/dark/which.png) | **which-key**<br>![which-key in Rosette light](assets/light/which.png) |

</details>

<details>
<summary>Completion menus and diagnostic floats</summary>

| Rosette Dark | Rosette Light |
|---|---|
| **nvim-cmp**<br>![nvim-cmp in Rosette dark](assets/dark/cmp.png) | **nvim-cmp**<br>![nvim-cmp in Rosette light](assets/light/cmp.png) |
| **blink.cmp**<br>![blink.cmp in Rosette dark](assets/dark/blink.png) | **blink.cmp**<br>![blink.cmp in Rosette light](assets/light/blink.png) |
| **Neovim completion**<br>![Neovim completion in Rosette dark](assets/dark/native.png) | **Neovim completion**<br>![Neovim completion in Rosette light](assets/light/native.png) |
| **Diagnostic float**<br>![Diagnostic float in Rosette dark](assets/dark/float.png) | **Diagnostic float**<br>![Diagnostic float in Rosette light](assets/light/float.png) |

</details>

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
| CSS / SCSS / SASS | Vim script | Lua / INI |

Highlighting depends on the syntax groups your editor or plugins supply.
For example, a basic syntax file may treat class names and variables alike.
When Neovim receives distinct Tree-sitter captures or LSP semantic tokens,
the theme can colour types, variables and functions separately.

## Git Bash and Windows Terminal

Git Bash is a shell. Choose the colours for the application that displays it.
The default Git for Windows shortcut usually opens Mintty. If you open Git Bash
in a Windows Terminal tab, use the Windows Terminal instructions.

Download the [terminal ZIP](https://github.com/ikelaiah/nebula-drift-rosette/releases/latest)
and extract it, or save the raw files below.

| Terminal | Dark | Light |
|---|---|---|
| Mintty | [rosette-dark.minttyrc](terminals/mintty/rosette-dark.minttyrc) | [rosette-light.minttyrc](terminals/mintty/rosette-light.minttyrc) |
| Windows Terminal | [rosette-dark.json](terminals/windows-terminal/rosette-dark.json) | [rosette-light.json](terminals/windows-terminal/rosette-light.json) |

| Rosette Dark | Rosette Light |
|---|---|
| ![Git Bash in Mintty with Rosette Dark](assets/dark/mintty.png) | ![Git Bash in Mintty with Rosette Light](assets/light/mintty.png) |
| ![Git Bash in Windows Terminal with Rosette Dark](assets/dark/windows-terminal.png) | ![Git Bash in Windows Terminal with Rosette Light](assets/light/windows-terminal.png) |

### Git Bash in Mintty

From the extracted folder containing `terminals/`, run these commands in Git Bash.
They leave your current `~/.minttyrc` intact.

```bash
mkdir -p ~/.mintty/themes
cp terminals/mintty/rosette-dark.minttyrc ~/.mintty/themes/Rosette-Dark
cp terminals/mintty/rosette-light.minttyrc ~/.mintty/themes/Rosette-Light
```

Right-click the title bar, open **Options → Looks → Theme**, select
**Rosette-Dark** or **Rosette-Light**, and click **Save**.

### Windows Terminal

1. Open **Settings → Open JSON file**. Find the top-level `"schemes"` array.
2. Paste each downloaded JSON object inside that array. Separate objects with commas
   and keep any existing schemes. Save the file.
3. Under **Settings → Profiles**, choose Git Bash, PowerShell or another profile.
   Open **Appearance → Color scheme**, select **Rosette Dark** or **Rosette Light** and save.

Both formats share all 16 ANSI colours, foreground, background, cursor and selection
background. Windows Terminal controls the selected text colour.

## Alacritty and kitty

Both terminals use the same 16 ANSI colours, foreground, background, cursor and
selection for each variant. The terminal profiles work independently of Vim.
The plugin ZIP contains the editor theme only. Download the profile for your terminal and place it beside its main config file.

| Terminal | Dark | Light |
|---|---|---|
| Alacritty | [rosette-dark.toml](terminals/alacritty/rosette-dark.toml) | [rosette-light.toml](terminals/alacritty/rosette-light.toml) |
| kitty | [rosette-dark.conf](terminals/kitty/rosette-dark.conf) | [rosette-light.conf](terminals/kitty/rosette-light.conf) |

**Alacritty 0.14+** — Add the import to `~/.config/alacritty/alacritty.toml`.
If you already have a `[general]` table or an import list, merge the entry into it.
For 0.13, put `import` at the top of the file before any table headings.

```toml
[general]
import = ["~/.config/alacritty/rosette-dark.toml"]
```

**kitty** — Add this line to `~/.config/kitty/kitty.conf` after any other colour settings.

```conf
include rosette-dark.conf
```

Replace `dark` with `light` to switch variants and reload the terminal configuration.

| Rosette Dark | Rosette Light |
|---|---|
| **Alacritty**<br>![Alacritty in Rosette dark](assets/dark/alacritty.png) | **Alacritty**<br>![Alacritty in Rosette light](assets/light/alacritty.png) |
| **kitty**<br>![kitty in Rosette dark](assets/dark/kitty.png) | **kitty**<br>![kitty in Rosette light](assets/light/kitty.png) |

## Vim help

With the full plugin installed, run `:help nebula-drift-rosette`. For manual
installs copy the help file into your runtime directory under `doc/` and run
`:helptags` with that directory as the argument.

## Maintaining the palette

Edit [palette.toml](palette.toml) to change the shared colours. The high-contrast tables override standard roles. Each editor role has
an RGB value and a fixed xterm-256 index. ANSI slots can reference roles or specify
terminal-only colours. With Python 3.11 or later, run `python3 scripts/generate.py`
to refresh the embedded Vim palettes and all eight terminal profiles. Lualine
reads the active editor colours. Installed themes need no generator or Python.

## Testing

Follow the [shared engineering standard](ENGINEERING.md). Run
`python3 tests/check.py` with Python 3.11+, Vim 9.1 and Neovim 0.11.5 for
the local baseline. Use `--nvim-only` to skip Vim on Windows or macOS.

Run `python3 scripts/generate.py --check` to detect stale generated files.

Run `python3 tests/terminals.py` with Python 3.11+ to check that all four terminal formats agree and match the editor palette.

From the repository root, run either or both commands with Vim 9.1 or Neovim 0.11:

```sh
vim -Nu NONE -i NONE -n -es -S tests/smoke.vim
nvim --headless -u NONE -i NONE -n -S tests/smoke.vim
```

CI checks both variants and live switching. It also exports the active highlight colours in each editor and checks text contrast
against a 4.5:1 minimum for true colour and standard xterm-256. The audit covers
explicit text pairs, inherited editor backgrounds and diagnostic and completion
text on popup backgrounds. Custom terminal palettes can change the result. To run this locally, set `ROSETTE_REPORT` to a temporary
JSON file before running either command, then run `python3 tests/contrast.py "$ROSETTE_REPORT"`.

### Visual regression tests

CI captures Python, SQL, Lua and INI in both variants with high contrast on and off
in GVim on Ubuntu 24.04. It compares them with the 16 screenshots above and uploads captures and any difference
images as the `gvim-screenshots` artifact. Plugin and terminal gallery images
are reviewed separately. To reproduce with GVim, Xvfb, xauth, xdotool, ImageMagick,
DejaVu Sans Mono and Pillow installed, run these commands from the repository root.

```sh
xvfb-run -a bash scripts/screenshots.sh captures
python3 tests/visual.py captures
```

A size change or more than 32 pixels differing by over 12 levels in any RGB
channel fails the comparison. Review intentional changes before copying the
affected captures into `assets/dark/` or `assets/light/`.

### Integration tests

Linux CI checks the plugins in `tests/ecosystem.lock` and `tests/rosette.lock` and exercises live
language servers. With Neovim 0.11.5, Git, Node.js, npm, a C compiler, clangd
and rust-analyzer with a Rust toolchain installed, run these from the root.

```sh
ROSETTE_PLUGINS="$(mktemp -d)" sh tests/ecosystem.sh
npm ci --prefix tests/integration --ignore-scripts
sh tests/integration/parsers.sh
PATH="$PWD/tests/integration/node_modules/.bin:$PATH" nvim --headless -u NONE -i NONE -l tests/integration/servers.lua
```

## Publishing a release

Push a stable version tag from the commit you want to release. For example, to
publish version 1.0.1 from an up-to-date main branch:

```sh
git tag -a v1.0.1 -m "Nebula Drift: Rosette v1.0.1"
git push origin refs/tags/v1.0.1
```

The [workflow](.github/workflows/test.yml) tests Vim and Neovim, builds the
plugin ZIP with both colour scheme filenames, the Lualine module, Vim help and the licence, and verifies both the plugin and terminal archives. Only tags matching `vMAJOR.MINOR.PATCH` publish a stable GitHub release.
Branches, pull requests and other tags produce a preview artifact for seven days.

The release includes generated notes, the plugin ZIP, the terminal ZIP, the standalone Vim file and
`SHA256SUMS`. Download all four files into one directory and run
`sha256sum --check SHA256SUMS` to verify them. Publishing uses the built-in
GitHub Actions token. No personal access token is needed.

After publication, the workflow downloads the public assets for that tag,
checks all SHA-256 entries, compares the standalone file and both ZIP archives with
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

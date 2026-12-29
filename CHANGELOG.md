# Changelog

## v1.5.0

- Added mini.statusline, mini.diff, Fugitive, fzf, vim-indent-guides and vim-illuminate highlights.
- Extended coc.nvim support to diagnostic signs, underlines, floating windows and completion.
- Added opt-in syntax matches for calls, assignment targets and punctuation in C, C++, Java, JavaScript and TypeScript.
- Added pinned plugin tests and regression checks for syntax cleanup across buffers and colour schemes.

## v1.4.0

- Added optional high contrast, transparent backgrounds and per-variant palette overrides.
- Applied the active ANSI palette to new Neovim terminals and restored previous slots on theme changes. Set `g:nebula_drift_rosette_terminal` to 0 to opt out.
- Added Lua and INI highlighting, samples and Vim help for all four options.
- Extended the regression suite to 16 GVim screenshots and checked primary high-contrast text at 7:1 in true colour and xterm-256.

## v1.3.2

- Added Vim help, the shared engineering baseline and cross-platform, plugin, parser and live language-server checks.

## v1.3.1

- Improved dark popup contrast and adjusted the xterm-256 fallbacks for orange and violet.
- Audited editor text in both variants in true colour and xterm-256.
- Centralised palette definitions and added generation checks for Vim and all terminal profiles.
- Added a README ecosystem overview and automated GVim screenshot comparisons for Python and SQL.

## v1.3.0

- Added Git Bash (Mintty) and Windows Terminal profiles in both variants.
- Packaged all eight terminal profiles in a separate ZIP with SHA-256 and post-release checks.

- Added dark and light Alacritty and kitty profiles with checks for palette consistency.
- Improved the active row in Neo-tree and nvim-tree and the visibility of split separators.
- Let Telescope and completion highlights inherit the row background so selections stay continuous.

## v1.2.0

- Added optional Neovim highlight groups for Telescope, Gitsigns, Neo-tree, nvim-tree, which-key, nvim-cmp and blink.cmp.
- Styled diagnostics, floating windows and completion menus in both variants.
- Added a Lualine theme to plugin installations and the ZIP. The standalone colourscheme remains dependency-free.

## v1.1.0

- Added Rosette Light and live switching with Vim's background option.
- Kept both palettes and the shared highlight engine in one standalone file.
- Extended editor, sample and contrast checks to both variants.

## v1.0.3

- Centralised the dark palette and xterm colours in the standalone theme.
- Made variables and operators consistent across syntax files. Strengthened visual selection and matching brackets.
- Added editor-based contrast, semantic highlight and language consistency checks. Updated sample palette values.

## v1.0.2

- Added post-release verification of downloads and editor tests.

## v1.0.1

- Automated packaging and publication for stable version tags.

## v1.0.0

- Released the original dark theme for Vim and Neovim.

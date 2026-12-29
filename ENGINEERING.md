# Nebula Drift engineering standard · 1.0

[Omega](https://github.com/ikelaiah/nebula-drift-omega) and
[Rosette](https://github.com/ikelaiah/nebula-drift-rosette) share this standard.
Each project owns its palette, supported features and version numbers.

## Run before submitting changes

From a checkout with Python 3.11+, Vim 9.1 and Neovim 0.11.5 on PATH, run
`python3 tests/check.py`. Windows and macOS runners use
`python tests/check.py --nvim-only`. These commands need no external plugins.
Keep the editor runtime free of Python, Node and test-only dependencies.

- Exercise dark and light styles, switching, sample files and Vim help tags.
- Check normal text against its opaque editor background at 4.5:1 or higher.
  Both projects measure the same 17 resolved Neovim highlight groups per style.
  Check enhanced contrast at 7:1 for key syntax and diagnostics where offered.
  Document any exceptions and avoid promising ratios with user transparency.
- Validate both variants in Alacritty, kitty, Mintty and Windows Terminal.
  Check foreground, background, cursor, selection and all 16 ANSI slots.
- Keep the palette authoritative. Run Rosette's `python3 scripts/generate.py`
  or Omega's `UPDATE_TERMINAL=1 nvim --headless -u NONE -i NONE -l tests/terminal.lua`
  for intentional palette updates. Review the generated diff.

## Continuous integration

Run the baseline on Linux and the Neovim subset on macOS and Windows.
On Linux also test GVim, a visual reference for each variant, locked plugin
revisions, Python, JavaScript and Lua Tree-sitter captures, clangd and
rust-analyzer semantic tokens, and Pyright diagnostics. See each README for
reproduction commands. Rosette compares GVim pixels and Omega compares Neovim
screen grids. Review visual changes before replacing the reference files.

Keep workflow permissions read-only except for publishing. Pin actions and
plugin revisions by commit, verify downloaded editor archives, and use
`npm ci --ignore-scripts` with the committed test lockfile. Record user-facing
changes in CHANGELOG.md and update the README and Vim help when usage changes.

## Release procedure

1. Confirm the exact commit passed all required jobs. Push a stable
   `vMAJOR.MINOR.PATCH` tag to that commit. Branches and pull requests only
   build preview artifacts.
2. Publish an editor ZIP (colours, Lua, help and licence), standalone Vim file,
   terminal ZIP (eight presets and licence), and `SHA256SUMS`. The editor and
   terminal archive names retain their project-specific prefixes.
3. Download the four published assets, recompute all three hashes, and
   compare the complete file lists and contents with the tag. Test Vim,
   Neovim and help from the extracted plugin.
4. If verification fails, inspect the failing job and rerun verification
   for transient download errors. Publish fixes under a new patch tag.
   Never silently replace a published version.

## Keeping both projects aligned

When changing the standard, update this document and `tests/check.py` in
both projects together. From their parent directory, check for drift with
`diff -u nebula-drift-{omega,rosette}/ENGINEERING.md` and
`diff -u nebula-drift-{omega,rosette}/tests/check.py` in Bash.
Also compare `tests/highlights.lua` and `tests/ecosystem.lock` when revising the baseline.

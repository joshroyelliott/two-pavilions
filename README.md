<p align="center">
  <img src="assets/logo.png" width="420" alt="Kinkaku / Ginkaku: the golden and silver pavilions sharing one roof, maple leaves and gold reflections on the left, a pine sprig and raked sand on the right">
</p>

<h1 align="center">Two Pavilions</h1>

<p align="center">
  Three base16 colour themes inspired by the Kinkaku-ji and Ginkaku-ji temples in Kyoto, Japan.
</p>

<p align="center">
  <img src="assets/demo.gif" width="800" alt="A desktop with nvim, yazi and lazygit in Ginkaku, then Kinkaku, then Kinkaku Hiru">
</p>

<p align="center">
  <img src="assets/screenshots.png" width="830" alt="Neovim with its file explorer and two splits, Python on the left and TOML on the right, in Kinkaku Hiru, Ginkaku and Kinkaku, as three overlapping windows">
</p>

## The themes

| | |
|---|---|
| **Kinkaku** · dark | The Golden Pavilion at dusk in autumn: dark pines for the background, warm parchment text, and the gold leaf as the most colourful accent. |
| **Ginkaku** · dark | The Silver Pavilion's garden, calmer and more natural: dark cedar wood for the background, sand-white text, and the pines as the most colourful accent. |
| **Kinkaku Hiru** · light | Kinkaku's garden by day: dark wood for the text, on warm paper a little below white. |

<p align="center">
  <img src="assets/palettes.webp" width="634" alt="The sixteen colours of each theme">
</p>

Every accent is sampled from the photos: the gold leaf, maple leaves, pines, the
pond, the sky. Each one is then moved only as far as it needs to be, until all the
accents are readable at the same contrast and as distinct as possible from one
another, including under colour blindness. Red and green, used for errors and diff
lines, are kept well apart.

<details>
<summary>All colours</summary>

| | Kinkaku | Ginkaku | Kinkaku Hiru |
|---|---|---|---|
| base00 background | `#151812` | `#1c160e` | `#f7ebd7` |
| base01 | `#1d2119` | `#251e16` | `#ebe0cb` |
| base02 selection | `#2c2f28` | `#342c24` | `#dcd1bd` |
| base03 comments | `#8e8e84` | `#938c84` | `#9e9684` |
| base04 | `#a4a096` | `#a59f99` | `#7e7767` |
| base05 text | `#ddd4c9` | `#d9d4cf` | `#4d483b` |
| base06 | `#e9dfd4` | `#e4e0db` | `#3c382b` |
| base07 | `#f2e8de` | `#eee9e4` | `#2f2b1e` |
| base08 red | `#dc7c62` | `#db7d53` | `#8d3a0c` |
| base09 orange | `#db9671` | `#c6926f` | `#785a4d` |
| base0A yellow | `#e5ad3c` | `#c8b177` | `#a86f00` |
| base0B green | `#aabd94` | `#8fc08c` | `#70815b` |
| base0C cyan | `#95b0c3` | `#8bb0ad` | `#4e6c7e` |
| base0D blue | `#78a2f1` | `#8baed2` | `#5073b2` |
| base0E violet | `#c28cd5` | `#a29ad8` | `#714c99` |
| base0F brown | `#b4a58b` | `#ae9981` | `#776933` |

</details>

## Install

The schemes are in [`schemes/base16`](schemes/base16), in the standard
[base16](https://github.com/tinted-theming/home) format, so anything that reads
base16 schemes can use them. Ready-made themes for common apps are in
[`themes`](themes), and the Vim themes are in [`colors`](colors), so the repo
works as a Vim or Neovim plugin. Replace `kinkaku` below with `ginkaku` or `kinkaku-hiru` for the
other two.

### Terminals

<details>
<summary>Alacritty</summary>

Copy `themes/alacritty/base16-kinkaku.toml` to `~/.config/alacritty/themes/`, then in
`alacritty.toml`:

```toml
[general]
import = ["~/.config/alacritty/themes/base16-kinkaku.toml"]
```
</details>

<details>
<summary>foot</summary>

Copy `themes/foot/base16-kinkaku.ini` to `~/.config/foot/themes/`, then in `foot.ini`:

```ini
[main]
include=~/.config/foot/themes/base16-kinkaku.ini
```
</details>

<details>
<summary>Ghostty</summary>

Copy `themes/ghostty/base16-kinkaku` to `~/.config/ghostty/themes/`, then in the
Ghostty config:

```
theme = base16-kinkaku
```
</details>

<details>
<summary>iTerm2</summary>

Settings → Profiles → Colors → Color Presets… → Import, and choose
`themes/iterm2/base16-kinkaku.itermcolors`.
</details>

<details>
<summary>kitty</summary>

Copy `themes/kitty/base16-kinkaku.conf` to `~/.config/kitty/themes/`, then in
`kitty.conf`:

```
include themes/base16-kinkaku.conf
```
</details>

<details>
<summary>Konsole</summary>

Copy `themes/konsole/base16-kinkaku.colorscheme` to `~/.local/share/konsole/`, then
choose it under Settings → Edit Current Profile → Appearance.
</details>

<details>
<summary>WezTerm</summary>

In `wezterm.lua`, point WezTerm at the themes and pick one by file name:

```lua
config.color_scheme_dirs = { '/path/to/two-pavilions/themes/wezterm' }
config.color_scheme = 'base16-kinkaku'
```
</details>

<details>
<summary>Windows Terminal</summary>

Add the object in `themes/windows-terminal/base16-kinkaku.theme` to the `schemes`
array in `settings.json`, then choose **Kinkaku** as the profile's colour scheme.
</details>

<details>
<summary>Any terminal, from the shell</summary>

`themes/shell` holds [tinted-shell](https://github.com/tinted-theming/tinted-shell)
scripts that set the terminal's palette with escape codes:

```sh
sh themes/shell/sh/base16-kinkaku.sh
```
</details>

### Editors and tools

<details>
<summary>Neovim and Vim</summary>

The repo is a plugin. With [lazy.nvim](https://github.com/folke/lazy.nvim):

```lua
{
  "joshroyelliott/two-pavilions",
  lazy = false,
  priority = 1000,
  config = function()
    vim.cmd.colorscheme("base16-kinkaku")
  end,
}
```

With [vim-plug](https://github.com/junegunn/vim-plug), or Vim on its own:

```vim
Plug 'joshroyelliott/two-pavilions'
" ...after plug#end():
set termguicolors
colorscheme base16-kinkaku
```

Or copy a file from `colors/` to `~/.config/nvim/colors/` (Neovim) or
`~/.vim/colors/` (Vim). The themes set `background` to light or dark to match, and
in Neovim they cover Treesitter, LSP and diagnostics.
</details>

<details>
<summary>Emacs</summary>

The themes use the [`base16-theme`](https://github.com/tinted-theming/base16-emacs)
package from MELPA, which themes over 600 faces, built-in and from popular packages.
With the repo cloned to `~/src/two-pavilions`:

```elisp
(use-package base16-theme
  :ensure t
  :config
  (add-to-list 'custom-theme-load-path "~/src/two-pavilions/themes/emacs")
  (load-theme 'base16-kinkaku t))
```

In Doom Emacs, add `(package! base16-theme)` to `packages.el`, then in `config.el`:

```elisp
(add-to-list 'custom-theme-load-path "~/src/two-pavilions/themes/emacs")
(setq doom-theme 'base16-kinkaku)
```
</details>

<details>
<summary>Helix</summary>

Copy `themes/helix/base16-kinkaku.toml` to `~/.config/helix/themes/`, then in
`config.toml`:

```toml
theme = "base16-kinkaku"
```
</details>

<details>
<summary>tmux</summary>

```
source-file /path/to/two-pavilions/themes/tmux/base16-kinkaku.conf
```
</details>

<details>
<summary>fzf</summary>

In your shell's startup file:

```sh
source /path/to/two-pavilions/themes/fzf/sh/base16-kinkaku.sh
```

For fish, use `themes/fzf/fish/base16-kinkaku.fish`.
</details>

### Theme managers

<details>
<summary>Stylix (NixOS / Home Manager)</summary>

```nix
stylix.base16Scheme = ./two-pavilions/schemes/base16/kinkaku.yaml;
```
</details>

<details>
<summary>Tinty</summary>

Copy the files in `schemes/base16` to
`~/.local/share/tinted-theming/tinty/custom-schemes/base16/`, then:

```sh
tinty apply base16-kinkaku
```
</details>

## Building

The app themes in `themes/` and `colors/` are generated from the schemes with
[tinted-builder-rust](https://github.com/tinted-theming/tinted-builder-rust) and the
tinted-theming templates, each pinned to a commit in
[`tools/build-themes.sh`](tools/build-themes.sh). To regenerate them:

```sh
cargo install tinted-builder-rust
tools/build-themes.sh
```

## License

[MIT](LICENSE). The app themes are built from the
[tinted-theming](https://github.com/tinted-theming) templates, which are also MIT.

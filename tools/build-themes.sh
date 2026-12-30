#!/usr/bin/env bash
# Regenerate themes/ and colors/ from schemes/base16 with the tinted-theming
# templates. colors/ holds the Vim themes at the top level, so the repo itself is
# a Vim/Neovim plugin.
#
#   tools/build-themes.sh
#
# Needs git and tinted-builder-rust (cargo install tinted-builder-rust) on PATH.
# Each template repo is pinned to a commit below; bump one to pick up its fixes,
# then rerun and review the diff.
set -euo pipefail

root="$(cd "$(dirname "$0")/.." && pwd)"
work="$(mktemp -d)"
trap 'rm -rf "$work"' EXIT

# template repo, commit, and the generated paths to keep:
#   <path in the template repo> -> <path in this repo>
templates=(
  "tinted-terminal 04fabf362fcee067ddf9dac1788178e398769738"
  "tinted-vim      17e8761922179d73bf0756b5eada76882564c051"
  "tinted-tmux     8a1a4f8c850b3645764c14eb53c4c678124d1d02"
  "tinted-fzf      e19a5e74bca9c1da8cf6f85f9e3225891d6fda98"
  "tinted-shell    e13e5017c8d6bd76edb9cef9e0b7c4f7f4e8435d"
  "base16-helix    4d508123037e7851ad36ebf7d9c48b0e9e1eb581"
  "base16-emacs    cd03d303a1a62897899c0e01efefb1f2e1436ea8"
)
outputs=(
  "tinted-terminal themes/alacritty        themes/alacritty"
  "tinted-terminal themes/foot             themes/foot"
  "tinted-terminal themes/ghostty          themes/ghostty"
  "tinted-terminal themes/iterm2           themes/iterm2"
  "tinted-terminal themes/kitty            themes/kitty"
  "tinted-terminal themes/konsole          themes/konsole"
  "tinted-terminal themes/wezterm          themes/wezterm"
  "tinted-terminal themes/windows-terminal themes/windows-terminal"
  "tinted-vim      colors                  colors"
  "tinted-tmux     colors                  themes/tmux"
  "tinted-fzf      sh                      themes/fzf/sh"
  "tinted-fzf      fish                    themes/fzf/fish"
  "tinted-shell    scripts                 themes/shell/sh"
  "tinted-shell    fish                    themes/shell/fish"
  "base16-helix    themes                  themes/helix"
  "base16-emacs    build                   themes/emacs"
)

for entry in "${templates[@]}"; do
  read -r repo rev <<<"$entry"
  git init -q "$work/$repo"
  git -C "$work/$repo" fetch -q --depth 1 "https://github.com/tinted-theming/$repo.git" "$rev"
  git -C "$work/$repo" checkout -q FETCH_HEAD
  tinted-builder-rust build --quiet --schemes-dir "$root/schemes" "$work/$repo"
done

rm -rf "$root/themes" "$root/colors"
slugs=()
for f in "$root"/schemes/base16/*.yaml; do slugs+=("$(basename "$f" .yaml)"); done
for entry in "${outputs[@]}"; do
  read -r repo from to <<<"$entry"
  mkdir -p "$root/$to"
  for slug in "${slugs[@]}"; do
    # Generated names are base16-<slug>, with an extension or not; Emacs adds -theme.el.
    for file in "$work/$repo/$from"/base16-"$slug" "$work/$repo/$from"/base16-"$slug".* \
      "$work/$repo/$from"/base16-"$slug"-theme.el; do
      [ -e "$file" ] && cp "$file" "$root/$to/"
    done
  done
done
# tinted-vim leaves 'background' alone, so plugins treat a light theme as dark.
# Set it from the scheme's variant. Unset colors_name first: changing
# 'background' while it is set makes Vim reload the previous colorscheme.
for slug in "${slugs[@]}"; do
  variant="$(sed -n 's/^variant: *"\{0,1\}\([a-z]*\)"\{0,1\}$/\1/p' "$root/schemes/base16/$slug.yaml")"
  case "$variant" in light | dark) ;; *) echo >&2 "$slug: no variant"; exit 1 ;; esac
  sed -i "/^let g:colors_name = /i\\
\" Set by two-pavilions' build: the scheme is $variant.\\
unlet! g:colors_name\\
set background=$variant" "$root/colors/base16-$slug.vim"
done

# Emacs 30+ warns about a theme file without a lexical-binding cookie.
for slug in "${slugs[@]}"; do
  sed -i '1s/$/ -*- lexical-binding: t; -*-/' "$root/themes/emacs/base16-$slug-theme.el"
done

echo "themes/ and colors/ rebuilt for: ${slugs[*]}"

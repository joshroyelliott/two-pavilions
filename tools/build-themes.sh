#!/usr/bin/env bash
# Regenerate themes/ from schemes/base16 with the tinted-theming templates.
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
#   <path in the template repo> -> themes/<app>
templates=(
  "tinted-terminal 04fabf362fcee067ddf9dac1788178e398769738"
  "tinted-vim      17e8761922179d73bf0756b5eada76882564c051"
  "tinted-tmux     8a1a4f8c850b3645764c14eb53c4c678124d1d02"
  "tinted-fzf      e19a5e74bca9c1da8cf6f85f9e3225891d6fda98"
  "tinted-shell    e13e5017c8d6bd76edb9cef9e0b7c4f7f4e8435d"
  "base16-helix    4d508123037e7851ad36ebf7d9c48b0e9e1eb581"
)
outputs=(
  "tinted-terminal themes/alacritty        alacritty"
  "tinted-terminal themes/foot             foot"
  "tinted-terminal themes/ghostty          ghostty"
  "tinted-terminal themes/iterm2           iterm2"
  "tinted-terminal themes/kitty            kitty"
  "tinted-terminal themes/konsole          konsole"
  "tinted-terminal themes/wezterm          wezterm"
  "tinted-terminal themes/windows-terminal windows-terminal"
  "tinted-vim      colors                  vim"
  "tinted-tmux     colors                  tmux"
  "tinted-fzf      sh                      fzf/sh"
  "tinted-fzf      fish                    fzf/fish"
  "tinted-shell    scripts                 shell/sh"
  "tinted-shell    fish                    shell/fish"
  "base16-helix    themes                  helix"
)

for entry in "${templates[@]}"; do
  read -r repo rev <<<"$entry"
  git init -q "$work/$repo"
  git -C "$work/$repo" fetch -q --depth 1 "https://github.com/tinted-theming/$repo.git" "$rev"
  git -C "$work/$repo" checkout -q FETCH_HEAD
  tinted-builder-rust build --quiet --schemes-dir "$root/schemes" "$work/$repo"
done

rm -rf "$root/themes"
slugs=()
for f in "$root"/schemes/base16/*.yaml; do slugs+=("$(basename "$f" .yaml)"); done
for entry in "${outputs[@]}"; do
  read -r repo from to <<<"$entry"
  mkdir -p "$root/themes/$to"
  for slug in "${slugs[@]}"; do
    # Generated names start base16-<slug>, with or without an extension.
    for file in "$work/$repo/$from"/base16-"$slug" "$work/$repo/$from"/base16-"$slug".*; do
      [ -e "$file" ] && cp "$file" "$root/themes/$to/"
    done
  done
done
echo "themes/ rebuilt for: ${slugs[*]}"

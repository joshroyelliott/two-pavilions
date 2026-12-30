# Scheme name: Ginkaku
# Scheme system: base16
# Scheme author: Josh Elliott
# Template author: Tinted Theming (https://github.com/tinted-theming)

set -l color00 '#19151c'
set -l color01 '#211d24'
set -l color02 '#302c33'
set -l color03 '#8d8c95'
set -l color04 '#9da0aa'
set -l color05 '#ced5e1'
set -l color06 '#d9e1ed'
set -l color07 '#e3eaf6'
set -l color08 '#db7d53'
set -l color09 '#c99472'
set -l color0A '#c9b379'
set -l color0B '#a6bd96'
set -l color0C '#8bafad'
set -l color0D '#8cafd3'
set -l color0E '#a199d7'
set -l color0F '#a9937e'

set -l FZF_NON_COLOR_OPTS

for arg in (echo $FZF_DEFAULT_OPTS | tr " " "\n")
    if not string match -q -- "--color*" $arg
        set -a FZF_NON_COLOR_OPTS $arg
    end
end

set -Ux FZF_DEFAULT_OPTS "$FZF_NON_COLOR_OPTS"\
" --color=bg+:$color01,bg:$color00,spinner:$color0C,hl:$color0D"\
" --color=fg:$color04,header:$color0D,info:$color0A,pointer:$color0C"\
" --color=marker:$color0C,fg+:$color06,prompt:$color0A,hl+:$color0D"

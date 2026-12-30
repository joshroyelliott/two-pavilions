# Scheme name: Kinkaku
# Scheme system: base16
# Scheme author: Josh Elliott
# Template author: Tinted Theming (https://github.com/tinted-theming)

set -l color00 '#151812'
set -l color01 '#1d2119'
set -l color02 '#2c2f28'
set -l color03 '#8e8e84'
set -l color04 '#a4a096'
set -l color05 '#ddd4c9'
set -l color06 '#e9dfd4'
set -l color07 '#f2e8de'
set -l color08 '#dc7c62'
set -l color09 '#db9671'
set -l color0A '#e5ad3c'
set -l color0B '#aabd94'
set -l color0C '#95b0c3'
set -l color0D '#78a2f1'
set -l color0E '#c28cd5'
set -l color0F '#b4a58b'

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

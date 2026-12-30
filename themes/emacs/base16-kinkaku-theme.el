;; base16-kinkaku-theme.el -- A base16 colorscheme -*- lexical-binding: t; -*-

;;; Commentary:
;; Base16: (https://github.com/tinted-theming/home)

;;; Authors:
;; Scheme: Josh Elliott
;; Template: Kaleb Elwert <belak@coded.io>

;;; Code:

(require 'base16-theme)

(defvar base16-kinkaku-theme-colors
  '(:base00 "#151812"
    :base01 "#1d2119"
    :base02 "#2c2f28"
    :base03 "#8e8e84"
    :base04 "#a4a096"
    :base05 "#ddd4c9"
    :base06 "#e9dfd4"
    :base07 "#f2e8de"
    :base08 "#dc7c62"
    :base09 "#db9671"
    :base0A "#e5ad3c"
    :base0B "#aabd94"
    :base0C "#95b0c3"
    :base0D "#78a2f1"
    :base0E "#c28cd5"
    :base0F "#b4a58b")
  "All colors for Base16 Kinkaku are defined here.")

;; Define the theme
(deftheme base16-kinkaku)

;; Add all the faces to the theme
(base16-theme-define 'base16-kinkaku base16-kinkaku-theme-colors)

;; Mark the theme as provided
(provide-theme 'base16-kinkaku)

(provide 'base16-kinkaku-theme)

;;; base16-kinkaku-theme.el ends here

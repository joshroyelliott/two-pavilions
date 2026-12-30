;; base16-kinkaku-hiru-theme.el -- A base16 colorscheme -*- lexical-binding: t; -*-

;;; Commentary:
;; Base16: (https://github.com/tinted-theming/home)

;;; Authors:
;; Scheme: Josh Elliott
;; Template: Kaleb Elwert <belak@coded.io>

;;; Code:

(require 'base16-theme)

(defvar base16-kinkaku-hiru-theme-colors
  '(:base00 "#f7ebd7"
    :base01 "#ebe0cb"
    :base02 "#dcd1bd"
    :base03 "#9e9684"
    :base04 "#7e7767"
    :base05 "#4d483b"
    :base06 "#3c382b"
    :base07 "#2f2b1e"
    :base08 "#8d3a0c"
    :base09 "#785a4d"
    :base0A "#a86f00"
    :base0B "#70815b"
    :base0C "#4e6c7e"
    :base0D "#5073b2"
    :base0E "#714c99"
    :base0F "#776933")
  "All colors for Base16 Kinkaku Hiru are defined here.")

;; Define the theme
(deftheme base16-kinkaku-hiru)

;; Add all the faces to the theme
(base16-theme-define 'base16-kinkaku-hiru base16-kinkaku-hiru-theme-colors)

;; Mark the theme as provided
(provide-theme 'base16-kinkaku-hiru)

(provide 'base16-kinkaku-hiru-theme)

;;; base16-kinkaku-hiru-theme.el ends here

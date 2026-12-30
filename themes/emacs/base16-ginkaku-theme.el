;; base16-ginkaku-theme.el -- A base16 colorscheme -*- lexical-binding: t; -*-

;;; Commentary:
;; Base16: (https://github.com/tinted-theming/home)

;;; Authors:
;; Scheme: Josh Elliott
;; Template: Kaleb Elwert <belak@coded.io>

;;; Code:

(require 'base16-theme)

(defvar base16-ginkaku-theme-colors
  '(:base00 "#19151c"
    :base01 "#211d24"
    :base02 "#302c33"
    :base03 "#8d8c95"
    :base04 "#9da0aa"
    :base05 "#ced5e1"
    :base06 "#d9e1ed"
    :base07 "#e3eaf6"
    :base08 "#db7d53"
    :base09 "#c99472"
    :base0A "#c9b379"
    :base0B "#a6bd96"
    :base0C "#8bafad"
    :base0D "#8cafd3"
    :base0E "#a199d7"
    :base0F "#a9937e")
  "All colors for Base16 Ginkaku are defined here.")

;; Define the theme
(deftheme base16-ginkaku)

;; Add all the faces to the theme
(base16-theme-define 'base16-ginkaku base16-ginkaku-theme-colors)

;; Mark the theme as provided
(provide-theme 'base16-ginkaku)

(provide 'base16-ginkaku-theme)

;;; base16-ginkaku-theme.el ends here

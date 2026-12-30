;; base16-ginkaku-theme.el -- A base16 colorscheme -*- lexical-binding: t; -*-

;;; Commentary:
;; Base16: (https://github.com/tinted-theming/home)

;;; Authors:
;; Scheme: Josh Elliott
;; Template: Kaleb Elwert <belak@coded.io>

;;; Code:

(require 'base16-theme)

(defvar base16-ginkaku-theme-colors
  '(:base00 "#1c160e"
    :base01 "#251e16"
    :base02 "#342c24"
    :base03 "#938c84"
    :base04 "#a59f99"
    :base05 "#d9d4cf"
    :base06 "#e4e0db"
    :base07 "#eee9e4"
    :base08 "#db7d53"
    :base09 "#c6926f"
    :base0A "#c8b177"
    :base0B "#8fc08c"
    :base0C "#8bb0ad"
    :base0D "#8baed2"
    :base0E "#a29ad8"
    :base0F "#ae9981")
  "All colors for Base16 Ginkaku are defined here.")

;; Define the theme
(deftheme base16-ginkaku)

;; Add all the faces to the theme
(base16-theme-define 'base16-ginkaku base16-ginkaku-theme-colors)

;; Mark the theme as provided
(provide-theme 'base16-ginkaku)

(provide 'base16-ginkaku-theme)

;;; base16-ginkaku-theme.el ends here

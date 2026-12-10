;;; keymap-help.el --- Searchable keybinding menu -*- lexical-binding: t; -*-

(use-package key-assist
  :ensure t
  :demand t)

;; Current buffer's keybindings, searchable, with command launcher.
(global-set-key (kbd "C-c K") #'key-assist)

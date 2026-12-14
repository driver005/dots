;;; modes.el --- Extra file-type associations -*- lexical-binding: t; -*-

;; C++ module interface units share the C++ mode. `major-mode-remap-alist'
;; in Centaur redirects c++-mode to c++-ts-mode when treesit is available.
(add-to-list 'auto-mode-alist '("\\.cppm\\'" . c++-mode))

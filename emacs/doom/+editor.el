;;; +editor.el -*- lexical-binding: t; -*-

;; Standard indentation
(setq-default tab-width 4
              standard-indent 4
              c-basic-offset 4)

;; Live preview for regex replace
(use-package! visual-regexp
  :bind ("C-c q" . vr/query-replace))

(use-package! visual-regexp-steroids
  :after visual-regexp)

;; Save key. Insert state is plain Emacs under Meow, so this works everywhere.
(global-set-key (kbd "C-s") #'save-buffer)

;; Add ChatGPT and Gemini to online search
(add-to-list '+lookup-provider-url-alist '("ChatGPT" "https://chatgpt.com/?q=%s"))
(add-to-list '+lookup-provider-url-alist '("Google Gemini" "https://gemini.google.com/app?prompt=%s&autosubmit=true"))

;; Autoload dirvish-fd for flattening directories
(autoload 'dirvish-fd "dirvish-fd" "Flatten directory using fd" t)

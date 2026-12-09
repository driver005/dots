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

;; Add ChatGPT and Gemini to online search. Defer/guard: `+lookup-provider-url-alist'
;; is defined by the :tools lookup module, so a stale or disabled module leaves
;; it void and `add-to-list' then signals `void-variable'.
(defun +editor--add-lookup-providers ()
  "Add ChatGPT and Gemini to Doom's online lookup providers, if available."
  (when (boundp '+lookup-provider-url-alist)
    (add-to-list '+lookup-provider-url-alist '("ChatGPT" "https://chatgpt.com/?q=%s"))
    (add-to-list '+lookup-provider-url-alist
                 '("Google Gemini" "https://gemini.google.com/app?prompt=%s&autosubmit=true"))))

(if (boundp '+lookup-provider-url-alist)
    (+editor--add-lookup-providers)
  (add-hook 'doom-after-init-hook #'+editor--add-lookup-providers t))

;; Autoload dirvish-fd for flattening directories
(autoload 'dirvish-fd "dirvish-fd" "Flatten directory using fd" t)

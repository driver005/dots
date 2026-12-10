;;; parens.el --- smartparens like Doom's +smartparens -*- lexical-binding: t; -*-

;; Centaur ships `electric-pair-mode' plus `paren'. Doom's config used
;; smartparens instead; enable it in the same modes and turn electric-pair off
;; there so the two do not fight.

(use-package smartparens
  :ensure t
  :hook ((prog-mode . smartparens-mode)
         (org-mode . smartparens-mode)
         (markdown-mode . smartparens-mode)
         (LaTeX-mode . smartparens-mode))
  :config
  (require 'smartparens-config)
  (setq sp-autoskip-closing-pair 'always
        sp-hybrid-kill-excessive-whitespace nil)
  (add-hook 'smartparens-enabled-hook
            (lambda () (electric-pair-mode -1))))

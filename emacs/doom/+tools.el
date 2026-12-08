;;; +tools.el -*- lexical-binding: t; -*-

;; Login-shell PATH is imported asynchronously in +async.el.

;; $HOME is itself a git repo here (there is a ~/.git), so projectile
;; otherwise treats every file under home as part of one giant project and
;; scans the whole home directory. Refuse the home root; real projects under
;; it still resolve normally.
(defun +projectile-root-ignore-home-a (orig-fn &rest args)
  (let ((root (apply orig-fn args)))
    (unless (and root
                 (not (file-remote-p root))
                 (file-equal-p root (expand-file-name "~")))
      root)))

(after! projectile
  (advice-add #'projectile-project-root :around #'+projectile-root-ignore-home-a))

;; Warn when visiting files with no major mode
(defun +warn-unsupported-filetype-h ()
  "Log to *Messages* when the visited file has no major mode."
  (when (and buffer-file-name (eq major-mode 'fundamental-mode))
    (message "No major mode/language support for: %s"
             (file-name-nondirectory buffer-file-name))))

(add-hook 'find-file-hook #'+warn-unsupported-filetype-h)

;; Show TODOs/FIXMEs in git status
(use-package! magit-todos
  :after magit
  :config (magit-todos-mode 1))

;; Generate AI commit messages
(use-package! magit-gptcommit
  :after magit
  :init
  (require 'llm-openai)
  :custom
  (magit-gptcommit-llm-provider
   (make-llm-openrouter :key (lambda () (getenv "OPENROUTER_API_KEY"))
                         :chat-model "cohere/north-mini-code:free"))
  (magit-gptcommit-llm-provider-max-tokens 1024)
  (llm-warn-on-nonfree nil)
  :config
  (magit-gptcommit-mode 1)
  (magit-gptcommit-status-buffer-setup)
  (map! :map git-commit-mode-map "C-c C-g" #'magit-gptcommit-commit-accept)
  (add-hook 'git-commit-setup-hook #'magit-gptcommit-commit-accept))

;; Debug Adapter Protocol for Emacs
(use-package! dape
  :config
  (setq dape-buffer-window-arrangement 'right)
  (add-hook 'kill-emacs-hook #'dape-breakpoint-save)
  (add-hook 'after-init-hook #'dape-breakpoint-load)
  (dape-breakpoint-global-mode 1))

;; Keep Magit's stage/unstage keys from being shadowed by Evil's `s`.
(after! magit
  (evil-define-key 'normal magit-status-mode-map
    (kbd "s") #'magit-stage-files
    (kbd "S") #'magit-stage-modified
    (kbd "u") #'magit-unstage-files
    (kbd "U") #'magit-unstage-all))

(after! evil-snipe
  (add-to-list 'evil-snipe-disabled-modes 'magit-status-mode))

;; Show dotfiles by default in Dired
(after! dired
  (setq dired-listing-switches "-algho --group-directories-first")
  (remove-hook 'dired-mode-hook #'dired-omit-mode)
  (add-hook 'dired-mode-hook (lambda () (dired-omit-mode -1)) t))
(after! dired
  (remove-hook 'dired-mode-hook #'+vc-gutter-enable-maybe-h))

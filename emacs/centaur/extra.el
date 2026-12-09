;;; extra.el --- Forge, PDF, bibliography, org-super-agenda, rest -*- lexical-binding: t; -*-

(use-package forge
  :ensure t
  :after magit)

;; Forge dispatch is not bound by Centaur; put it on the Magit status buffer.
(with-eval-after-load 'magit
  (define-key magit-mode-map (kbd "C-c f") #'forge-dispatch)
  (define-key magit-mode-map (kbd "C-c F") #'forge-pull))

(use-package pdf-tools
  :ensure t
  :config
  (pdf-tools-install :no-query))

(use-package citar
  :ensure t
  :config
  (setq org-cite-insert-processor 'citar
        org-cite-follow-processor 'citar
        org-cite-activate-processor 'citar))

(use-package org-super-agenda
  :ensure t
  :after org
  :config
  (org-super-agenda-mode 1))

(use-package restclient
  :ensure t
  :defer t)

;; `make' support is built in; use M-x compile / M-x project-compile.
;; Do not bind C-c m: Centaur uses it for multiple-cursors/smerge hydras.

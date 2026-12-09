;;; extra.el --- Forge, PDF, bibliography, org-super-agenda, rest -*- lexical-binding: t; -*-

(use-package forge
  :ensure t
  :after magit)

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

;; `make' support is built in; bind a project compile entry.
(global-set-key (kbd "C-c m") #'project-compile)

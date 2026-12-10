;;; grammar.el --- LanguageTool + writegood -*- lexical-binding: t; -*-

(use-package langtool
  :ensure t
  :commands (langtool-check
             langtool-check-done
             langtool-show-message-at-point
             langtool-correct-buffer)
  :init
  (setq langtool-default-language "en-US")
  :config
  (unless (or langtool-bin
              langtool-language-tool-jar
              langtool-java-classpath)
    (cond
     ((executable-find "languagetool-commandline")
      (setq langtool-bin (executable-find "languagetool-commandline")))
     ((executable-find "languagetool")
      (setq langtool-bin (executable-find "languagetool")))
     ((file-directory-p "/usr/share/languagetool")
      (setq langtool-java-classpath "/usr/share/languagetool:/usr/share/java/languagetool/*")))))

(use-package writegood-mode
  :ensure t
  :hook (org-mode markdown-mode rst-mode latex-mode))

;; writegood-mode defines no keymap of its own; bind in the buffer's local map
;; once the mode is active.
(add-hook 'writegood-mode-hook
          (lambda ()
            (local-set-key (kbd "C-c g g") #'writegood-grade-level)
            (local-set-key (kbd "C-c g r") #'writegood-reading-ease)))

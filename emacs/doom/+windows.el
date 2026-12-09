;;; +windows.el -*- lexical-binding: t; -*-

;; Windows-specific fixes for Doom's doctor warnings.

(when (eq system-type 'windows-nt)
  ;; Emacs defaults to cmdproxy.exe, which is not POSIX and trips up
  ;; diff-hl/TRAMP/dired and shell commands. Use Git Bash (installed by
  ;; setup.ps1) as the internal shell; interactive shells use the same.
  (let ((bash (or (executable-find "bash.exe")
                  (executable-find "bash")
                  (let ((git-bash "C:/Program Files/Git/bin/bash.exe"))
                    (and (file-executable-p git-bash) git-bash)))))
    (when bash
      (setq shell-file-name bash
            shell-command-switch "-c"
            explicit-shell-file-name bash)
      (setq-default vterm-shell bash)))
  ;; Visible system caret is a Windows-only redisplay workaround.
  (setq w32-use-visible-system-caret nil))

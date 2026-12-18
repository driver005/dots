;;; format.el --- Format on save with apheleia -*- lexical-binding: t; -*-

;; Centaur only enables apheleia on non-Windows. Enable it everywhere so
;; format-on-save works on native Windows too.
(use-package apheleia
  :ensure t
  :demand t
  :config
  (apheleia-global-mode 1)

  ;; Skip huge generated files on save.
  (defun +format-skip-large-p ()
    (or (and (fboundp '+perf-large-file-p) (+perf-large-file-p))
        (> (buffer-size) (* 512 1024))))
  (add-hook 'apheleia-skip-functions #'+format-skip-large-p)

  ;; Java: prefer google-java-format, fall back to clang-format.
  (when (and (not (executable-find "google-java-format"))
             (executable-find "clang-format"))
    (add-to-list 'apheleia-mode-alist '(java-mode . clang-format))
    (add-to-list 'apheleia-mode-alist '(java-ts-mode . clang-format)))

  ;; Python: black by default, ruff format when black is absent.
  (when (and (not (executable-find "black"))
             (executable-find "ruff"))
    (add-to-list 'apheleia-mode-alist '(python-mode . ruff))
    (add-to-list 'apheleia-mode-alist '(python-ts-mode . ruff))))

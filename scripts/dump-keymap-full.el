;;; dump-keymap-full.el --- Exhaustive per-context keymap dump -*- lexical-binding: t; -*-

;; Uses `describe-bindings' (the same output as `C-h b') in representative
;; buffers, so every active global/local/minor-mode binding is included.

(defconst +kmf-root (file-name-directory (or load-file-name buffer-file-name)))

(defun +kmf-bindings (setup)
  (ignore-errors (require 'help-mode))
  (with-temp-buffer
    (funcall setup)
    (let ((help (get-buffer-create "*Help*")))
      (with-current-buffer help
        (setq buffer-read-only nil)
        (erase-buffer))
      (describe-bindings)
      (with-current-buffer help
        (substring-no-properties (buffer-string))))))

(defconst +kmf-contexts
  `(("Global / fundamental" . (lambda () (fundamental-mode)))
    ("Emacs Lisp" . (lambda () (emacs-lisp-mode)))
    ("Org" . (lambda () (org-mode)))
    ("Dired" . (lambda () (dired-mode)))
    ("Magit status" . (lambda () (ignore-errors (require 'magit)) (magit-status-mode)))
    ("Markdown" . (lambda () (markdown-mode)))
    ("Meow normal" . (lambda () (ignore-errors (require 'meow)) (meow-normal-mode 1)))
    ("Meow motion" . (lambda () (ignore-errors (require 'meow)) (meow-motion-mode 1)))))

(let* ((repo (expand-file-name ".." +kmf-root))
       (file (expand-file-name "KEYMAP.full.md" repo)))
  (with-temp-buffer
    (insert "# Complete Centaur keymap dump\n\n"
            "Generated with `describe-bindings` (`C-h b`) in representative\n"
            "buffers. This includes global, local and active minor-mode keys,\n"
            "including mouse/function keys.\n\n")
    (dolist (entry +kmf-contexts)
      (let ((title (car entry))
            (setup (cdr entry)))
        (insert (format "## %s\n\n```text\n%s\n```\n\n"
                        title
                        (or (+kmf-bindings setup) "(no bindings)")))))
    (insert (format "---\n\nGenerated %s\n" (format-time-string "%Y-%m-%d %H:%M")))
    (let ((coding-system-for-write 'utf-8-unix)
          (write-region-inhibit-fsync t))
      (write-region (point-min) (point-max) file nil 'silent))
    (message "Wrote %s" file)))

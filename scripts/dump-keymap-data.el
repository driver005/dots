;;; dump-keymap-data.el --- Raw keymap dumps for gen-keymap.py -*- lexical-binding: t; -*-

;; Writes the raw maps used by scripts/gen-keymap.py. Run it from the
;; repo root in the running Emacs:
;;
;;   emacsclient --eval '(load "/path/to/dots/scripts/dump-keymap-data.el")'
;;
;; Output goes to $KEYMAP_DUMPDIR (default /tmp/keymap-dumps).

(require 'cl-lib)

(defconst +keymap-dump-dir
  (or (getenv "KEYMAP_DUMPDIR") "/tmp/keymap-dumps"))

(make-directory +keymap-dump-dir t)

(defun +keymap-dump-map (file map &optional max-depth)
  "Write KEY as TAB COMMAND pairs from MAP into FILE."
  (with-temp-file (expand-file-name file +keymap-dump-dir)
    (cl-labels ((walk (m prefix depth)
                  (map-keymap
                   (lambda (event def)
                     (when (integerp event)
                       (let ((keys (concat prefix (key-description (vector event)))))
                         (cond
                          ((and (keymapp def) (< depth (or max-depth 2)))
                           (walk def (concat keys " ") (1+ depth)))
                          ((and (commandp def) (not (eq def 'undefined)))
                           (insert (format "%s\t%s\n" keys def)))))))
                  m)))
      (walk map "" 0))))

;; Global map at depth 4 so C-x p f and C-c v i s are included.
(+keymap-dump-map "g3.tsv" global-map 4)

;; Meow states.
(when (boundp 'meow-normal-state-keymap)
  (+keymap-dump-map "meow-normal.tsv" meow-normal-state-keymap))
(when (boundp 'meow-motion-state-keymap)
  (+keymap-dump-map "meow-motion.tsv" meow-motion-state-keymap))

;; Mode maps. Load them first; skip any that are unavailable.
(dolist (feature '(org org-agenda dired magit markdown-mode git-commit
                   help-mode info comint))
  (ignore-errors (require feature)))

(dolist (spec '((org . org-mode-map)
                (agenda . org-agenda-mode-map)
                (dired . dired-mode-map)
                (magit . magit-mode-map)
                (magit-status . magit-status-mode-map)
                (markdown . markdown-mode-map)
                (elisp . emacs-lisp-mode-map)
                (gitcommit . git-commit-mode-map)
                (help . help-mode-map)
                (info . Info-mode-map)
                (comint . comint-mode-map)))
  (let ((name (car spec))
        (map (cdr spec)))
    (when (and (boundp map) (keymapp (symbol-value map)))
      (+keymap-dump-map (format "m-%s.tsv" name) (symbol-value map) 3))))

(message "Keymap dumps written to %s" +keymap-dump-dir)

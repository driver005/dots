;;; dump-keymap.el --- Generate KEYMAP.md from live keymaps -*- lexical-binding: t; -*-

;; Run against the running Centaur daemon (batch does not run after-init):
;;   emacsclient --eval '(load "/path/to/dots/scripts/dump-keymap.el")' 

(defconst +keymap-docs-root
  (file-name-directory (or load-file-name buffer-file-name)))

(defun +keymap--map (obj)
  "Resolve OBJ to a keymap object when possible."
  (cond
   ((keymapp obj) obj)
   ((and (symbolp obj) (boundp obj) (keymapp (symbol-value obj)))
    (symbol-value obj))
   ((and (symbolp obj) (get obj 'keymap))
    (get obj 'keymap))))

(defun +keymap--doc (cmd)
  "First line of CMD's documentation."
  (when (symbolp cmd)
    (let ((doc (ignore-errors
                 (or (and (fboundp cmd) (documentation cmd t))
                     (documentation-property cmd 'function-documentation)))))
      (when (and doc (stringp doc))
        (car (split-string doc "\n"))))))

(defun +keymap--command-name (cmd)
  (if (not (symbolp cmd))
      "anonymous"
    (let ((remapped (ignore-errors (command-remapping cmd))))
      (symbol-name (if (and remapped (not (eq remapped cmd))) remapped cmd)))))

(defun +keymap--entries (map)
  "Return (KEY . DEF) entries of MAP, skipping noise."
  (let (entries)
    (map-keymap
     (lambda (event def)
       (unless (or (eq event 'remap)
                   (eq def 'undefined)
                   (eq event 'menu-bar)
                   (eq event 'tool-bar)
                   (eq event 'tab-bar))
         (push (cons (key-description (vector event)) def) entries)))
     map)
    (nreverse entries)))

(defun +keymap--table (map)
  "Insert a table for MAP, recursing one level per prefix."
  (insert "| Key | Command | Description |\n| --- | --- | --- |\n")
  (dolist (entry (+keymap--entries map))
    (let ((key (car entry))
          (def (cdr entry)))
      (if-let* ((sub (+keymap--map def)))
          (insert (format "| `%s` | *prefix* | opens `%s…` |\n" key key))
        (insert (format "| `%s` | `%s` | %s |\n"
                        key
                        (+keymap--command-name def)
                        (or (+keymap--doc def) "")))))))

(defun +keymap--section (level title map &optional max-depth)
  "Insert TITLE and MAP contents, recursing prefixes up to MAX-DEPTH."
  (let ((resolved (+keymap--map map)))
    (when resolved
      (insert (format "%s %s\n\n" (make-string level ?#) title))
      (+keymap--table resolved)
      (insert "\n")
      (when (and (or (null max-depth) (> max-depth 0))
                 (not (eq resolved global-map)))
        (+keymap--recurse resolved level
                          (if max-depth (1- max-depth) nil)
                          title)))))

(defun +keymap--recurse (map level max-depth &optional label)
  "Emit subsections for each prefix keymap in MAP, labelled by LABEL."
  (dolist (entry (+keymap--entries map))
    (let ((key (car entry))
          (def (cdr entry)))
      (when-let* ((sub (+keymap--map def)))
        (when (or (null max-depth) (> max-depth 0))
          (let ((child-label (concat (or label "") " " key)))
            (insert (format "%s %s prefix\n\n"
                            (make-string (min (+ level 1) 6) ?#)
                            child-label))
            (+keymap--table sub)
            (insert "\n")
            (+keymap--recurse sub (1+ level)
                              (if max-depth (1- max-depth) nil)
                              child-label)))))))

(defun +keymap--append (file content)
  (with-temp-buffer
    (insert content)
    (write-region (point-min) (point-max) file nil 'silent)))

(defun +keymap--load ()
  (dolist (feature '(magit org dired corfu minibuffer key-assist))
    (ignore-errors (require feature nil t))))

(defun +keymap--build-buffer (sections)
  (with-temp-buffer
    (dolist (section sections)
      (let ((title (nth 0 section))
            (map (nth 1 section))
            (level (or (nth 2 section) 2))
            (depth (nth 3 section)))
        (+keymap--section level title map depth)))
    (buffer-string)))

(let* ((repo (expand-file-name ".." +keymap-docs-root))
       (keymap-file (expand-file-name "KEYMAP.md" repo))
       (full-file (expand-file-name "KEYMAP.full.md" repo)))
  (+keymap--load)
  (let* ((cc (key-binding (kbd "C-c")))
         (cx (key-binding (kbd "C-x")))
         (ch (key-binding (kbd "C-h")))
         (rg (when (boundp 'meow-normal-state-keymap) meow-normal-state-keymap))
         (mg (when (boundp 'meow-motion-state-keymap) meow-motion-state-keymap))
         (ig (when (boundp 'meow-insert-state-keymap) meow-insert-state-keymap))
         (kp (when (boundp 'meow-keypad-state-keymap) meow-keypad-state-keymap))
         (magit (or (and (boundp 'magit-mode-map) magit-mode-map)))
         (org (or (and (boundp 'org-mode-map) org-mode-map)))
         (dired-map (or (and (boundp 'dired-mode-map) dired-mode-map)))
         (corfu-map (or (and (boundp 'corfu-map) corfu-map)))
         (mini (or (and (boundp 'minibuffer-local-map) minibuffer-local-map))))
    (let* ((custom-sections
            (list (list "AI prefix `C-c A`" +ai-map 3 2)
                  (list "Variants `C-c v`" +variants-map 3 2)))
           (centaur-sections
            (list (list "Centaur `C-c`" cc 3 1)
                  (list "`C-x`" cx 3 1)
                  (list "Help `C-h`" ch 3 1)))
           (meow-sections
            (list (list "Meow normal" rg 3 1)
                  (list "Meow motion" mg 3 1)
                  (list "Meow insert" ig 3 1)
                  (list "Meow keypad" kp 3 1)))
           (mode-sections
            (list (list "Magit" magit 3 2)
                  (list "Org" org 3 2)
                  (list "Dired" dired-map 3 2)
                  (list "Corfu" corfu-map 3 1)
                  (list "Minibuffer" mini 3 1)))
           (generated (concat (concat "## Your prefixes\n\n"
                                      (+keymap--build-buffer custom-sections))
                              (concat "\n## Centaur prefixes\n\n"
                                      (+keymap--build-buffer centaur-sections))
                              (concat "\n## Meow states\n\n"
                                      (+keymap--build-buffer meow-sections))
                              (concat "\n## Mode maps\n\n"
                                      (+keymap--build-buffer mode-sections))))
           (intro
            (concat
             "# Centaur Emacs keymap\n\n"
             "Generated from the live keymaps. `SPC` is Meow's keypad.\n\n"
             "## Notation\n\n"
             "| Notation | Meaning |\n| --- | --- |\n"
             "| `C-x` | hold Ctrl and press x |\n"
             "| `M-x` | hold Alt (or Option) and press x; `ESC x` also works |\n"
             "| `S-x` | hold Shift |\n"
             "| `C-M-x` | Ctrl+Alt+x |\n"
             "| `C-x C-f` | press `C-x`, release, then `C-f` |\n"
             "| `SPC` | the space bar (Meow keypad in normal/motion) |\n\n"
             "## Essentials\n\n"
             "| Key | Command | Notes |\n| --- | --- | --- |\n"
             "| `C-x C-f` | `find-file` | open file |\n"
             "| `C-x C-s` | `save-buffer` | save (also `C-s` in this config) |\n"
             "| `C-x b` | `switch-to-buffer` | switch buffer |\n"
             "| `C-x k` | `kill-buffer` | close buffer |\n"
             "| `C-x C-c` | `save-buffers-kill-emacs` | quit |\n"
             "| `C-x 2` / `C-x 3` | split window | horizontal / vertical |\n"
             "| `C-x o` | `other-window` | other window |\n"
             "| `C-g` | `keyboard-quit` | cancel |\n"
             "| `C-h k` | `describe-key` | what does a key do |\n"
             "| `C-h b` | `describe-bindings` | all keys in this buffer |\n"
             "| `C-c K` | `key-assist` | searchable keybinding menu |\n"
             "| `SPC` | Meow keypad | Ctrl chords without modifiers |\n\n"
             "## Space keypad (Meow)\n\n"
             "| Typed | Becomes |\n| --- | --- |\n"
             "| `SPC x f` | `C-x C-f` |\n"
             "| `SPC x s` | `C-x C-s` |\n"
             "| `SPC x SPC b` | `C-x b` |\n"
             "| `SPC c c` | `C-c C-c` |\n"
             "| `SPC h k` | `C-h k` |\n\n"
             "Inside keypad, `SPC` toggles literal mode; undefined Ctrl chords\n"
             "fall back to the unmodified key; `ESC`/`C-g` abort.\n\n"
             "## Flat keys\n\n"
             "| Key | Command |\n| --- | --- |\n"
             "| `C-s` | `save-buffer` |\n"
             "| `C-c q` | `vr/query-replace` |\n"
             "| `M-e` | `+corfu-popupinfo-echo` |\n"
             "| `C-c C-g` | `magit-gptcommit-commit-accept` |\n"
             "| `C-c A` | AI prefix |\n"
             "| `C-c v` | rotate/inflect submenus |\n\n"
             "Mode maps (Magit, Org, Dired, Corfu, minibuffer) are generated\n"
             "below; run `C-c K` for the live list of the current buffer.\n\n")))
      (+keymap--append keymap-file (concat intro generated))
      (message "Wrote %s" keymap-file))))

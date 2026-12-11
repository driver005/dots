;;; dump-keymap.el --- Generate a readable keymap reference -*- lexical-binding: t; -*-

(require 'cl-lib)

;; Run against the running Centaur daemon:
;;   emacsclient --eval '(load "/path/to/dots/scripts/dump-keymap.el")'

(defconst +keymap-docs-root
  (file-name-directory (or load-file-name buffer-file-name)))

(defvar +keymap-descriptions
  '(;; Core files/buffers/windows
    (find-file . "Open a file")
    (save-buffer . "Save the current buffer")
    (write-file . "Save as a new file")
    (switch-to-buffer . "Switch to another buffer")
    (kill-buffer . "Close the current buffer")
    (list-buffers . "List buffers")
    (save-buffers-kill-emacs . "Quit Emacs (asks to save)")
    (save-buffers-kill-terminal . "Quit Emacs (asks to save)")
    (delete-window . "Close current window")
    (delete-other-windows . "Make current window fill the frame")
    (split-window-below . "Split window horizontally")
    (split-window-right . "Split window vertically")
    (other-window . "Move to the other window")
    (keyboard-quit . "Cancel the current command")
    (undo . "Undo")
    (undo-only . "Undo")
    (vundo . "Visual undo tree")
    (isearch-forward . "Search forward as you type")
    (isearch-backward . "Search backward as you type")
    (isearch-forward-regexp . "Regexp search forward")
    (isearch-backward-regexp . "Regexp search backward")
    (occur . "List matching lines in a buffer")
    (query-replace . "Replace text with confirmation")
    (query-replace-regexp . "Regexp replace with confirmation")
    (goto-line . "Jump to a line number")
    (beginning-of-buffer . "Jump to start of buffer")
    (end-of-buffer . "Jump to end of buffer")
    (describe-key . "Ask: what does this key do?")
    (describe-function . "Describe a command")
    (describe-variable . "Describe a variable")
    (describe-bindings . "List every key in this buffer")
    (describe-mode . "Describe the current modes and keys")
    (info . "Open the Emacs manual")
    (apropos . "Search commands by name")
    (helpful-key . "Detailed help for a key")
    (helpful-callable . "Detailed help for a function")
    ;; Meow
    (meow-next . "Select down a line")
    (meow-prev . "Select up a line")
    (meow-left . "Select one char left")
    (meow-right . "Select one char right")
    (meow-mark-word . "Select the current word")
    (meow-mark-symbol . "Select the current symbol")
    (meow-next-word . "Select forward to the next word")
    (meow-back-word . "Select backward to the previous word")
    (meow-next-symbol . "Select forward to the next symbol")
    (meow-back-symbol . "Select backward to the previous symbol")
    (meow-line . "Select the current line")
    (meow-kill . "Cut the selection")
    (meow-delete . "Delete the selection without saving")
    (meow-change . "Delete the selection and start typing")
    (meow-save . "Copy the selection")
    (meow-yank . "Paste")
    (meow-replace . "Replace the selection with the clipboard")
    (meow-insert . "Start typing before point")
    (meow-append . "Start typing after point")
    (meow-open-below . "Open a new line below and type")
    (meow-open-above . "Open a new line above and type")
    (meow-insert-exit . "Leave insert state")
    (meow-cancel-selection . "Drop the selection")
    (meow-reverse . "Reverse the selection direction")
    (meow-visit . "Jump to a match in the buffer")
    (meow-search . "Search and select matches")
    (meow-find . "Move to a character (f)")
    (meow-till . "Move just before a character (t)")
    (meow-undo . "Undo")
    (meow-undo-in-selection . "Undo inside the selection")
    (meow-join . "Join lines")
    (meow-block . "Select a bracket block")
    (meow-to-block . "Select up to the enclosing block")
    (meow-goto-line . "Jump to a line")
    (meow-pop-selection . "Restore the previous selection")
    (meow-grab . "Copy selection to a register")
    (meow-swap-grab . "Swap selection with register")
    (meow-sync-grab . "Sync selection with register")
    (meow-cheatsheet . "Show Meow's cheat sheet")
    (meow-keypad . "Open the Ctrl keypad")
    (meow-keypad-describe-key . "Describe a chord as keypad input")
    (meow-digit-argument . "Start a numeric argument")
    ;; AI
    (tabby-menu . "Tabby completion menu")
    (ellama-chat . "Chat with an LLM in a buffer")
    (ellama-select-model . "Pick the LLM model")
    (ellama-code-improve . "Ask the LLM to improve code")
    (ellama-summarize . "Summarize buffer or region")
    (ellama-ask-about . "Ask about the region or buffer")
    (agent-shell . "Start an ACP agent shell (Claude/Codex/Gemini)")
    (agent-shell-dashboard . "Overview of agent sessions")
    (magit-gptcommit-generate . "Generate an AI commit message")
    (magit-gptcommit-commit-accept . "Accept the AI commit message")
    (+lookup/online-at-point . "Search the symbol at point online")
    (+lookup/online-select-provider . "Pick an online search provider")
    (key-assist . "Searchable keybindings for this buffer")
    ;; Variants
    (rotate-text . "Cycle text: true/false, width/height, ...")
    (rotate-text-backward . "Cycle text backward")
    (string-inflection-cycle . "Cycle identifier style")
    (string-inflection-camelcase . "Convert to CamelCase")
    (string-inflection-lower-camelcase . "Convert to lowerCamelCase")
    (string-inflection-underscore . "Convert to snake_case")
    (string-inflection-kebab-case . "Convert to kebab-case")
    (string-inflection-upcase . "Convert to UPPER_CASE")
    (string-inflection-capitalize . "Convert to Capitalized Words")
    ;; Git
    (magit-status . "Open the Git status buffer")
    (magit-stage-files . "Stage the file or hunk at point")
    (magit-stage-modified . "Stage all modified tracked files")
    (magit-unstage-files . "Unstage the file or hunk at point")
    (magit-unstage-all . "Unstage everything")
    (magit-commit . "Create a commit")
    (magit-push . "Push")
    (magit-pull . "Pull")
    (magit-log-current . "Log for the current branch")
    (magit-blame . "Show blame")
    (forge-dispatch . "Forge: PRs, issues, reviews")
    (forge-pull . "Forge: refresh PR/issue data")
    (magit-todos-mode . "Toggle TODO list for the repo")
    ;; Org
    (org-agenda . "Open the agenda")
    (org-capture . "Capture a note")
    (org-todo . "Cycle TODO state")
    (org-ctrl-c-ctrl-c . "Context action (toggle, update, evaluate)")
    (org-insert-link . "Insert a link")
    (org-store-link . "Store a link to here")
    (org-export-dispatch . "Export the document")
    (org-clock-in . "Start clocking time")
    (org-clock-out . "Stop clocking time")
    (org-super-agenda-mode . "Toggle super-agenda grouping")
    ;; Dired
    (dired . "Open Dired (file manager)")
    (dired-jump . "Open Dired at the current file")
    (dired-do-delete . "Delete marked files")
    (dired-do-copy . "Copy marked files")
    (dired-do-rename . "Rename/move marked files")
    (dired-do-compress . "Compress marked files")
    (dired-do-shell-command . "Run a shell command on marked files")
    (dired-up-directory . "Go to parent directory")
    (dired-toggle-marks . "Invert marks")
    (dired-summary . "Show Dired command summary")
    ;; Project / search
    (project-find-file . "Find a file in the project")
    (project-switch-to-buffer . "Switch to a project buffer")
    (project-compile . "Compile the project")
    (project-query-replace-regexp . "Replace across the project")
    (consult-ripgrep . "Search project text with ripgrep")
    (consult-line . "Search lines in the current buffer")
    (consult-buffer . "Switch buffer, file, bookmark, ...")
    (consult-imenu . "Jump to a symbol in the buffer")
    (consult-flymake . "List diagnostics")
    (flymake-show-buffer-diagnostics . "List diagnostics for this buffer")
    ;; Eval / debug
    (eval-buffer . "Evaluate the whole buffer")
    (eval-last-sexp . "Evaluate the expression before point")
    (esup . "Profile Emacs startup")
    (dape . "Start the debugger")))

(defun +keymap--describe (cmd)
  (or (cdr (assq cmd +keymap-descriptions))
      (let ((doc (ignore-errors
                   (if (symbolp cmd)
                       (or (and (fboundp cmd) (documentation cmd t))
                           (documentation-property cmd 'function-documentation))
                     nil))))
        (if (and doc (stringp doc))
            (let ((line (string-trim (or (car (split-string doc "\n")) ""))))
              (when (string-empty-p line)
                (setq line (string-trim (or (cadr (split-string doc "\n")) ""))))
              (when (string-match "\\(.*?[.!?]\\)\\(\\s-\\|$\\)" line)
                (setq line (match-string 1 line)))
              (if (> (length line) 110)
                  (concat (substring line 0 107) "...")
                line))
          (if (symbolp cmd)
              (capitalize (replace-regexp-in-string "[-_/]" " " (symbol-name cmd)))
            "anonymous")))))

(defun +keymap--skip-key-p (key)
  (or (string-match-p "mouse\\|wheel\\|XF86\\|fringe\\|menu-bar" key)
      (string-prefix-p "<" key)
      (member key '("ESC" "M-"))))

(defvar +keymap--acc nil)

(defun +keymap--walk (map prefix context depth)
  (when (and (keymapp map) (or (null depth) (> depth 0)))
    (map-keymap
     (lambda (event def)
       (unless (or (eq event 'remap) (eq def 'undefined))
         (let ((key (if (string-empty-p prefix)
                        (key-description (vector event))
                      (concat prefix " " (key-description (vector event))))))
           (cond
            ((keymapp def)
             (+keymap--walk def key context (and depth (1- depth))))
            ((and (commandp def) (not (+keymap--skip-key-p key)))
             (push (list key def context) +keymap--acc))))))
     map)))

(defun +keymap--collect (map context &optional depth prefix)
  (let ((+keymap--acc nil))
    (+keymap--walk map (or prefix "") context (or depth 3))
    (nreverse +keymap--acc)))

(defun +keymap--sort (entries)
  (sort entries (lambda (a b) (string< (car a) (car b)))))

(defun +keymap--write-section (title entries)
  (insert (format "### %s\n\n" title))
  (insert "| Keys | What it does |\n| --- | --- |\n")
  (dolist (entry (+keymap--sort entries))
    (insert (format "| `%s` | %s |\n" (nth 0 entry)
                    (+keymap--describe (nth 1 entry)))))
  (insert "\n"))

(let* ((repo (expand-file-name ".." +keymap-docs-root))
       (file (expand-file-name "KEYMAP.md" repo)))
  (dolist (feature '(magit org dired corfu))
    (ignore-errors (require feature nil t)))
  (let* ((ai (when (boundp '+ai-map)
               (+keymap--collect +ai-map "AI" 2 "C-c A")))
         (variants (when (boundp '+variants-map)
                     (+keymap--collect +variants-map "Variants" 2 "C-c v")))
         (cc (when-let* ((m (key-binding (kbd "C-c"))))
               (+keymap--collect m "C-c" 2 "C-c")))
         (cx (when-let* ((m (key-binding (kbd "C-x"))))
               (+keymap--collect m "C-x" 1 "C-x")))
         (ch (when-let* ((m (key-binding (kbd "C-h"))))
               (+keymap--collect m "C-h" 1 "C-h")))
         (meow (append (when (boundp 'meow-normal-state-keymap)
                         (+keymap--collect meow-normal-state-keymap "Meow normal" 1))
                       (when (boundp 'meow-motion-state-keymap)
                         (+keymap--collect meow-motion-state-keymap "Meow motion" 1))
                       (when (boundp 'meow-insert-state-keymap)
                         (+keymap--collect meow-insert-state-keymap "Meow insert" 1))))
         (modes (append (when (boundp 'magit-mode-map)
                          (+keymap--collect magit-mode-map "Magit" 1))
                        (when (boundp 'org-mode-map)
                          (+keymap--collect org-mode-map "Org" 1))
                        (when (boundp 'dired-mode-map)
                          (+keymap--collect dired-mode-map "Dired" 1)))))
    (with-temp-buffer
      (insert
       "# Centaur Emacs keymap\n\n"
       "Every entry is a **flow**: the keys you press and what happens.\n\n"
       "## How to read it\n\n"
       "| Notation | Meaning |\n| --- | --- |\n"
       "| `C-x` | hold Ctrl, press x |\n"
       "| `M-x` | hold Alt/Option, press x (`ESC x` works too) |\n"
       "| `C-x C-f` | press `C-x`, release, then `C-f` |\n"
       "| `C-c A o` | press `C-c`, then `A`, then `o` |\n"
       "| `SPC` | space bar; in Meow normal it starts the keypad |\n\n"
       "A **prefix** is a key that only opens a menu. Example: `C-c` is a\n"
       "menu; `C-c f` shows Flymake diagnostics. The tables below always\n"
       "print the complete flow, not just the last key.\n\n"
       "## Common tasks\n\n"
       "| Want to | Press |\n| --- | --- |\n"
       "| Open a file | `C-x C-f` or `SPC x f` |\n"
       "| Save | `C-s` or `C-x C-s` |\n"
       "| Switch buffer | `C-x b` or `SPC x SPC b` |\n"
       "| Search in project | `C-c r` (consult-ripgrep) |\n"
       "| Git status | `C-x g` |\n"
       "| Stage file/hunk | `C-x g`, then `s` |\n"
       "| Commit | `C-x g`, then `c` |\n"
       "| Org agenda | `C-c a` |\n"
       "| AI chat | `C-c A e` |\n"
       "| AI completion menu | `C-c A t` |\n"
       "| Search this buffer's keys | `C-c K` |\n"
       "| Ask what a key does | `C-h k`, then the key |\n\n"
       "## Meow in practice\n\n"
       "Meow is select-first: a movement key creates a selection, then a\n"
       "command acts on it. Example to delete a word: `w` selects it, `s`\n"
       "cuts it. `i` enters insert state; `ESC` returns to normal.\n\n"
       "`SPC` opens Meow's keypad: plain keys become Ctrl chords.\n\n"
       "| Flow | Result |\n| --- | --- |\n"
       "| `SPC x f` | `C-x C-f` — open file |\n"
       "| `SPC x s` | `C-x C-s` — save |\n"
       "| `SPC x SPC b` | `C-x b` — switch buffer (literal SPC) |\n"
       "| `SPC c c` | `C-c C-c` — mode action |\n"
       "| `SPC h k` | `C-h k` — describe key |\n\n"
       "## Your additions\n\n")
      (+keymap--write-section "AI menu: `C-c A`" ai)
      (+keymap--write-section "Variants: `C-c v`" variants)
      (insert "## Centaur menus\n\n")
      (+keymap--write-section "`C-c` menu" cc)
      (+keymap--write-section "`C-x` menu" cx)
      (+keymap--write-section "`C-h` help menu" ch)
      (insert "## Meow states\n\n")
      (dolist (state '("Meow normal" "Meow motion" "Meow insert"))
        (+keymap--write-section state
                                (cl-remove-if-not (lambda (e) (equal (nth 2 e) state)) meow)))
      (insert "## Mode maps\n\n")
      (dolist (mode '("Magit" "Org" "Dired"))
        (+keymap--write-section mode
                                (cl-remove-if-not (lambda (e) (equal (nth 2 e) mode)) modes)))
      (insert "## Discovery\n\n"
              "- `C-h k` then a key: full documentation for that flow.\n"
              "- `C-h b`: every binding in the current buffer.\n"
              "- `C-c K`: searchable binding list for the current buffer.\n"
              "- `SPC ?`: Meow cheat sheet.\n"
              "- Exhaustive 8-context dump: `KEYMAP.full.md` (792 KB).\n"
              "- Regenerate this file: `emacsclient --eval '(load \"scripts/dump-keymap.el\")'`.\n")
      (write-region (point-min) (point-max) file nil 'silent)
      (message "Wrote %s" file))))

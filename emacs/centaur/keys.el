;;; keys.el --- Meow, flat keys and AI prefix -*- lexical-binding: t; -*-

;;; Meow (full modal editing, replaces Evil)

(use-package meow
  :ensure t
  :demand t
  :config
  (setq meow-cheatsheet-layout meow-cheatsheet-layout-qwerty
        meow-keypad-leader-dispatch "C-c"
        meow-keypad-message t
        meow-use-clipboard t)
  (defun +meow-delete-selection ()
    "Delete the active selection without adding it to the kill ring.
With no selection, delete the character at point like `meow-delete'."
    (interactive)
    (if (region-active-p)
        (progn
          (delete-region (region-beginning) (region-end))
          (meow-cancel-selection))
      (meow-delete)))
  (defun +meow-indent-right (&optional arg)
    "Indent selected lines (or current line) right by `tab-width'."
    (interactive "p")
    (let ((beg (if (region-active-p) (region-beginning) (line-beginning-position)))
          (end (if (region-active-p) (region-end) (line-end-position))))
      (indent-rigidly beg end (* tab-width (or arg 1)))))

  (defun +meow-indent-left (&optional arg)
    "Indent selected lines (or current line) left by `tab-width'."
    (interactive "p")
    (let ((beg (if (region-active-p) (region-beginning) (line-beginning-position)))
          (end (if (region-active-p) (region-end) (line-end-position))))
      (indent-rigidly beg end (- (* tab-width (or arg 1))))))

  (defun +meow-setup ()
    "QWERTY layout from Meow's KEYBINDING_QWERTY plus local extras."
    (meow-motion-define-key
     '("j" . meow-next)
     '("k" . meow-prev)
     '("<escape>" . ignore))
    (meow-leader-define-key
     '("1" . meow-digit-argument)
     '("2" . meow-digit-argument)
     '("3" . meow-digit-argument)
     '("4" . meow-digit-argument)
     '("5" . meow-digit-argument)
     '("6" . meow-digit-argument)
     '("7" . meow-digit-argument)
     '("8" . meow-digit-argument)
     '("9" . meow-digit-argument)
     '("0" . meow-digit-argument)
     '("/" . meow-keypad-describe-key)
     '("?" . meow-cheatsheet))
    (meow-normal-define-key
     '("0" . meow-expand-0)
     '("9" . meow-expand-9)
     '("8" . meow-expand-8)
     '("7" . meow-expand-7)
     '("6" . meow-expand-6)
     '("5" . meow-expand-5)
     '("4" . meow-expand-4)
     '("3" . meow-expand-3)
     '("2" . meow-expand-2)
     '("1" . meow-expand-1)
     '("-" . negative-argument)
     '(";" . meow-reverse)
     '("," . meow-inner-of-thing)
     '("." . meow-bounds-of-thing)
     '("[" . meow-beginning-of-thing)
     '("]" . meow-end-of-thing)
     '("a" . meow-append)
     '("A" . meow-open-below)
     '("b" . meow-back-word)
     '("B" . meow-back-symbol)
     '("c" . meow-change)
     '("d" . meow-delete)
     '("D" . meow-backward-delete)
     '("e" . meow-next-word)
     '("E" . meow-next-symbol)
     '("f" . meow-find)
     '("g" . meow-cancel-selection)
     '("G" . meow-grab)
     '("h" . meow-left)
     '("H" . meow-left-expand)
     '("i" . meow-insert)
     '("I" . meow-open-above)
     '("j" . meow-next)
     '("J" . meow-next-expand)
     '("k" . meow-prev)
     '("K" . meow-prev-expand)
     '("l" . meow-right)
     '("L" . meow-right-expand)
     '("m" . meow-join)
     '("n" . meow-search)
     '("o" . meow-block)
     '("O" . meow-to-block)
     '("p" . meow-yank)
     '("q" . meow-quit)
     '("Q" . meow-goto-line)
     '("r" . meow-replace)
     '("R" . meow-swap-grab)
     '("s" . meow-kill)
     '("S" . +meow-delete-selection)
     '("t" . meow-till)
     '("u" . meow-undo)
     '("U" . meow-undo-in-selection)
     '("v" . meow-visit)
     '("w" . meow-mark-word)
     '("W" . meow-mark-symbol)
     '("x" . meow-line)
     '("X" . meow-goto-line)
     '("y" . meow-save)
     '("Y" . meow-sync-grab)
     '("z" . meow-pop-selection)
     '("'" . repeat)
     '("<escape>" . ignore)
     '("=" . +my/toggle-bool-or-inc)
     '("+" . +my/toggle-bool-or-dec)
     '("<" . +meow-indent-left)
     '(">" . +meow-indent-right)
     '("?" . xref-find-references)
     '("/" . xref-find-definitions)))
  (+meow-setup)
  (meow-global-mode 1))

;;; Flat keys

(global-set-key (kbd "C-s") #'save-buffer)
(global-set-key (kbd "C-c q") #'vr/query-replace)

;; Dired: l enters the folder/file, h keeps Meow's left motion.
(with-eval-after-load 'dired
  (define-key dired-mode-map (kbd "l") #'dired-find-file)
  (define-key dired-mode-map (kbd "h") #'meow-left))

(use-package visual-regexp
  :ensure t
  :commands vr/query-replace)

(use-package visual-regexp-steroids
  :ensure t
  :after visual-regexp)

;; Corfu candidate docs in the echo area instead of a side popup.
(with-eval-after-load 'corfu
  (defun +corfu-popupinfo-echo ()
    "Show the selected candidate's documentation in the echo area."
    (interactive)
    (if (< corfu--index 0)
        (user-error "No candidate selected")
      (let ((cand (nth corfu--index corfu--candidates)))
        (if-let* ((doc (corfu-popupinfo--get-documentation cand)))
            (message "%s" doc)
          (user-error "No documentation available for `%s'"
                      (substring-no-properties cand))))))
  (keymap-set corfu-map "M-e" #'+corfu-popupinfo-echo))

;;; AI prefix (Centaur already uses C-c a for gptel)

(defvar +ai-map (make-sparse-keymap) "AI commands.")
(global-set-key (kbd "C-c A") +ai-map)

(define-key +ai-map (kbd "a") #'agent-shell)
(define-key +ai-map (kbd "A") #'agent-shell-dashboard)
(define-key +ai-map (kbd "e") #'ellama-chat)
(define-key +ai-map (kbd "m") #'ellama-select-model)
(define-key +ai-map (kbd "i") #'ellama-code-improve)
(define-key +ai-map (kbd "s") #'ellama-summarize)
(define-key +ai-map (kbd "k") #'ellama-ask-about)
(define-key +ai-map (kbd "t") #'tabby-menu)
(define-key +ai-map (kbd "g") #'magit-gptcommit-generate)
(define-key +ai-map (kbd "o") #'+lookup/online-at-point)
(define-key +ai-map (kbd "O") #'+lookup/online-select-provider)

;; Accept AI commit message in the commit buffer.
(with-eval-after-load 'git-commit
  (define-key git-commit-mode-map (kbd "C-c C-g") #'magit-gptcommit-commit-accept))

;;; +keys.el -*- lexical-binding: t; -*-

;; Keys that still matter now that SPC is the Meow keypad: Vim insert-state
;; chords, flat non-leader bindings, and the keypad entry point itself.
;; Doom's leader menus are retired; use M-x for the old leader-only commands.

;; Vim/Neovim insert-state Ctrl keys. Doom rebinds C-a and C-e.
(after! evil
  (setq evil-want-C-u-delete t
        evil-want-C-w-delete t)
  (dolist (bind '(("C-w" . evil-delete-backward-word)
                  ("C-u" . evil-delete-back-to-indentation)
                  ("C-a" . evil-paste-last-insertion)
                  ("C-e" . evil-copy-from-below)
                  ("C-y" . evil-copy-from-above)))
    (define-key evil-insert-state-map (kbd (car bind)) (cdr bind))))

;;; Space = Meow keypad --------------------------------------------------------
;;
;; `SPC x f' = `C-x C-f', `SPC x SPC b' = `C-x b', `SPC c c' = `C-c C-c'.
;; Meow's keypad translates keys into Ctrl chords and falls back to the
;; unmodified key when the Ctrl chord is undefined; a second `SPC' inside
;; keypad means literal. Evil still owns normal/visual/motion editing, and
;; insert state still types a space.

(defun +meow-keypad ()
  "Enter Meow's keypad without enabling any Meow editing state."
  (interactive)
  (require 'meow)
  ;; Keypad normally returns to the Meow state it started from; Evil is not a
  ;; Meow state, so pin it to nil and let Evil keep control afterwards.
  (setq-local meow--current-state nil)
  (setq meow-keypad-leader-dispatch "C-c")
  (meow-keypad))

;; Doom binds its leader in `general-override-mode-map''s per-state auxiliary
;; keymaps at startup, after user config, so install afterwards.
(defun +space-keypad-install ()
  "Bind SPC to Meow keypad in Evil normal, visual and motion states."
  (dolist (state '(normal visual motion))
    (define-key (evil-get-auxiliary-keymap general-override-mode-map state t)
                (kbd "SPC") #'+meow-keypad)))

(add-hook 'doom-after-init-hook #'+space-keypad-install t)

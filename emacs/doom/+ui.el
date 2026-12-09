;;; +ui.el -*- lexical-binding: t; -*-

;; Default Doom theme. Guarded: if doom-themes failed to install, Doom
;; errors with "Unable to find theme file for doom-one"; fall back to no theme.
(setq doom-theme (when (locate-library "doom-themes") 'doom-one))

;; Missing glyph fallback is a known redisplay/performance killer (and the
;; reason Doom's doctor complains about Symbola). Use the installed Nerd
;; Font for code/symbols and Noto for emoji instead of falling back.
(defun +ui-first-font (families)
  "Return the first family in FAMILIES that is actually installed."
  (seq-find (lambda (family) (find-font (font-spec :family family))) families))

(let* ((windows (eq system-type 'windows-nt))
       ;; Font enumeration needs a graphical frame: in a daemon/CLI session
       ;; `find-font' returns nil for everything, so validate only when a
       ;; display exists and otherwise trust the platform default.
       (pick (lambda (families fallback)
               (or (and (display-graphic-p) (+ui-first-font families))
                   fallback)))
       (mono (funcall pick
                      (if windows
                          '("JetBrainsMono Nerd Font" "JetBrains Mono Nerd Font"
                            "Cascadia Code NF" "Consolas")
                        '("FiraCode Nerd Font" "Fira Code" "DejaVu Sans Mono"))
                      (if windows "JetBrainsMono Nerd Font" "FiraCode Nerd Font")))
       (sans (funcall pick
                      (if windows '("Segoe UI" "Arial") '("Fira Sans" "DejaVu Sans"))
                      (if windows "Segoe UI" "Fira Sans")))
       (symbols (funcall pick
                         (if windows
                             '("JetBrainsMono Nerd Font" "JetBrains Mono Nerd Font"
                               "Symbols Nerd Font Mono")
                           '("Symbols Nerd Font Mono"))
                         (if windows "JetBrainsMono Nerd Font" "Symbols Nerd Font Mono")))
       (emoji (funcall pick
                       (if windows '("Segoe UI Emoji" "Segoe UI Symbol")
                         '("Noto Color Emoji" "Noto Emoji"))
                       (if windows "Segoe UI Emoji" "Noto Color Emoji"))))
  ;; Doom aborts startup when doom-font is missing; only set installed fonts.
  (when mono
    (setq doom-font (font-spec :family mono :size 13)
          doom-big-font (font-spec :family mono :size 18)))
  (when sans
    (setq doom-variable-pitch-font (font-spec :family sans :size 13)))
  (when symbols
    (setq doom-symbol-font (font-spec :family symbols :size 13)))
  (when emoji
    (setq doom-emoji-font (font-spec :family emoji :size 13))))

;; Nerd icons: on Windows use the patched font itself, because
;; `nerd-icons-install-fonts' has no Windows install branch (it only
;; downloads, and prompts for a directory in batch).
(after! nerd-icons
  (when (eq system-type 'windows-nt)
    (setq nerd-icons-font-family "JetBrainsMono Nerd Font")))

;; Enable line numbers
(setq display-line-numbers-type t)

;; Line-number redisplay cost: a fixed width avoids per-command width
;; recalculation, and width-start nil avoids a full-buffer count-lines scan
;; when the mode turns on.
(setq-default display-line-numbers-width 3
              display-line-numbers-width-start nil
              display-line-numbers-grow-only nil)

;; PGTK input methods are a known source of input/redraw lag (Emacs bug
;; #72960). With a plain US layout there is nothing to lose here; users who
;; need IBus/Rime for CJK should remove this or set GTK_IM_MODULE back.
(defun +pgtk-disable-im-context (&optional frame)
  (when (fboundp 'pgtk-use-im-context)
    (ignore-errors
      (pgtk-use-im-context nil (and frame (frame-terminal frame))))))

(when (display-graphic-p)
  (+pgtk-disable-im-context))
(add-hook 'after-make-frame-functions #'+pgtk-disable-im-context)

;; PGTK/Wayland on some drivers (notably NVIDIA) shows cursor/display
;; artifacts. This is the workaround Doom itself recommends for flicker;
;; it trades a little tearing risk for far fewer full-frame redraws.
(when (or (eq window-system 'pgtk)
          (and (boundp 'system-configuration-features)
               (string-match-p "PGTK" system-configuration-features)))
  (add-to-list 'default-frame-alist '(inhibit-double-buffering . t)))

;; Only draw a cursor/region in the focused window. Doom sets this too, but
;; re-assert it here because it is exactly the "phantom cursor" symptom and
;; some modes set buffer-local cursor variants.
(setq-default cursor-in-non-selected-windows nil)
(setq highlight-nonselected-windows nil)

;; Word-count mode-line updates are a known cursor-lag source.
(when (boundp 'doom-modeline-enable-word-count)
  (setq doom-modeline-enable-word-count nil))

;; Remove window manager decorations and start fullscreen. These are
;; GTK/X11-specific; Windows and macOS ignore or reject them.
(when (eq system-type 'gnu/linux)
  (add-to-list 'default-frame-alist '(undecorated . t))
  (add-to-list 'default-frame-alist '(fullscreen . fullboth)))

(when (memq (window-system) '(pgtk x))
  (add-hook 'server-after-make-frame-hook #'+wayland-focus-frame-h)
  (add-hook 'after-make-frame-functions #'+wayland-focus-frame-h)
  (add-hook 'window-setup-hook #'+wayland-focus-frame-h))

;; Fix frame focus under Wayland
(defun +wayland-focus-frame-h (&optional frame)
  (select-frame-set-input-focus (or frame (selected-frame))))

;; Treemacs: open/focus/close from one key.
(defun +treemacs-toggle-or-select ()
  "Open Treemacs, focus it if visible, or close it if already selected."
  (interactive)
  (let ((win (and (fboundp 'treemacs-get-local-window)
                  (treemacs-get-local-window))))
    (cond
     ((and win (eq (selected-window) win))
      (delete-window win))
     (win
      (treemacs-select-window))
     (t
      (+treemacs/toggle)))))

(after! treemacs
  (setq treemacs-file-follow-delay 0.5)
  (treemacs-follow-mode 1))

;; Opening a file should get the Treemacs sidebar out of the way.
(defun +treemacs-close-on-find-file-h ()
  (when-let* ((win (and (fboundp 'treemacs-get-local-window)
                        (treemacs-get-local-window))))
    (treemacs-quit)))

(add-hook 'find-file-hook #'+treemacs-close-on-find-file-h)

(use-package! rainbow-delimiters :commands rainbow-delimiters-mode)
(use-package! rainbow-mode :commands rainbow-mode)
(use-package! symbol-overlay :commands symbol-overlay-mode)

(after! writeroom-mode
  (remove-hook 'writeroom-local-effects #'focus-mode))

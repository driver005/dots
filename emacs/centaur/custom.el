;;; custom.el --- Dotfiles Centaur settings -*- lexical-binding: t; no-byte-compile: t; -*-

;; Loaded early by Centaur. Put only settings that must exist before packages.

(setq centaur-logo nil
      centaur-full-name "Adrian"
      centaur-mail-address "github@a42n.com"
      centaur-package-archives 'melpa
      centaur-completion-style 'minibuffer
      centaur-dashboard t
      centaur-icon t
      centaur-lsp t
      centaur-tree-sitter t
      centaur-theme 'default
      centaur-chinese-calendar nil
      centaur-player nil
      centaur-prettify-symbols-alist nil
      centaur-use-exec-path-from-shell nil
      centaur-frame-maximized-on-startup t)

;;; Fonts

(defun +centaur-setup-fonts ()
  "Pick the first installed coding font and set symbol/emoji fonts."
  (when (display-graphic-p)
    (let* ((windows (eq system-type 'windows-nt))
           (mono (seq-find (lambda (family) (font-available-p family))
                           (if windows
                               '("JetBrainsMono Nerd Font" "JetBrains Mono Nerd Font"
                                 "Cascadia Code NF" "Consolas")
                             '("FiraCode Nerd Font" "Fira Code" "DejaVu Sans Mono"))))
           (symbols (seq-find (lambda (family) (font-available-p family))
                              (if windows
                                  '("JetBrainsMono Nerd Font" "JetBrains Mono Nerd Font"
                                    "Symbols Nerd Font Mono")
                                '("Symbols Nerd Font Mono"))))
           (emoji (seq-find (lambda (family) (font-available-p family))
                            (if windows '("Segoe UI Emoji" "Segoe UI Symbol")
                              '("Noto Color Emoji" "Noto Emoji")))))
      (when mono
        (set-face-attribute 'default nil :family mono
                            :height (if windows 110 100)))
      (when symbols
        (set-fontset-font t 'symbol (font-spec :family symbols) nil 'prepend))
      (when emoji
        (set-fontset-font t 'emoji (font-spec :family emoji) nil 'prepend)))))

(+centaur-setup-fonts)
(add-hook 'window-setup-hook #'+centaur-setup-fonts)
(add-hook 'server-after-make-frame-hook #'+centaur-setup-fonts)
(add-hook 'after-load-theme-hook #'+centaur-setup-fonts)

;; Wayland/X11: no decorations, start fullscreen. Windows rejects these.
(when (eq system-type 'gnu/linux)
  (add-to-list 'default-frame-alist '(undecorated . t))
  (add-to-list 'default-frame-alist '(fullscreen . fullboth)))

;;; Fonts/icons for Centaur/nerd-icons

(with-eval-after-load 'nerd-icons
  (when (eq system-type 'windows-nt)
    (setq nerd-icons-font-family "JetBrainsMono Nerd Font")))
(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(package-vc-selected-packages
   '((rotate-text :vc-backend Git :url "https://github.com/debug-ito/rotate-text.el")
     (agent-shell-dashboard :vc-backend Git :url
       "https://github.com/wandersoncferreira/agent-shell-dashboard")
     (tabby :vc-backend Git :url "https://github.com/alan-w-255/tabby.el"))))
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 )

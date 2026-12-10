;;; custom-post.el --- Dotfiles Centaur overrides -*- lexical-binding: t; no-byte-compile: t; -*-

;; Loaded after Centaur's init. All repo-managed modules live next to this
;; file; resolve the real path because custom-post.el is symlinked into
;; ~/.emacs.d.

(defconst +centaur-dots-dir
  (let ((dir (file-name-directory
              (or (and load-file-name (file-truename load-file-name))
                  (buffer-file-name)))))
    ;; On Windows custom-post.el is a hardlink, so truename stays in
    ;; ~/.emacs.d; prefer the linked repo directory when present.
    (if (file-directory-p (expand-file-name "centaur" dir))
        (expand-file-name "centaur" dir)
      dir)))

;; GitHub-only packages: let Emacs' package system install them (package-vc,
;; Emacs 29+) instead of shell-cloning into site-lisp.
(require 'package-vc nil t)
(dolist (spec '((tabby . "https://github.com/alan-w-255/tabby.el")
                (agent-shell-dashboard
                 . "https://github.com/wandersoncferreira/agent-shell-dashboard")
                (rotate-text . "https://github.com/debug-ito/rotate-text.el")))
  (unless (package-installed-p (car spec))
    (condition-case err
        (package-vc-install (cdr spec))
      (error (message "Centaur: failed to install %s: %s" (car spec) err)))))

(dolist (file '("performance"
                "toggles"
                "lookup"
                "keys"
                "grammar"
                "text-tools"
                "keymap-help"
                "ai/ellama"
                "ai/agent"
                "ai/agent-dashboard"
                "ai/gptcommit"
                "extra"))
  (let ((path (expand-file-name (concat file ".el") +centaur-dots-dir)))
    (when (file-exists-p path)
      (load path nil 'nomessage))))

;; Tabby is a set: config, balancer, menu.
(load (expand-file-name "ai/tabby-balancer.el" +centaur-dots-dir) nil 'nomessage)
(load (expand-file-name "ai/tabby.el" +centaur-dots-dir) nil 'nomessage)
(load (expand-file-name "ai/tabby-menu.el" +centaur-dots-dir) nil 'nomessage)

;; Keep the Doom look the user is used to.
(with-eval-after-load 'doom-themes
  (load-theme 'doom-one t))

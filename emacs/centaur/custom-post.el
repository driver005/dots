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

(dolist (dir '("site-lisp/tabby" "site-lisp/agent-shell-dashboard"))
  (let ((path (expand-file-name dir user-emacs-directory)))
    (when (file-directory-p path)
      (add-to-list 'load-path path))))

(dolist (file '("toggles"
                "keys"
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

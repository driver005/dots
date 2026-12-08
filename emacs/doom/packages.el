;;; $DOOMDIR/packages.el -*- lexical-binding: t; no-byte-compile: t -*-
;; Non-blocking external processes, dired mutations, package byte-compiling.
(package! async)
(package! gcmh)
(package! visual-regexp)
(package! visual-regexp-steroids)
(package! rainbow-delimiters)
(package! rainbow-mode)
(package! symbol-overlay)
(package! ednc)
(package! org-modern)
(package! org-super-agenda)
(package! org-download)
(package! magit-todos)
(package! magit-gptcommit)
(package! llm)
(package! bazel)
(load! "plugin/ai/agent/packages")
(load! "plugin/ai/agent-shell-dashboard/packages")
(load! "plugin/ai/ellama/packages")
(load! "plugin/ai/tabby/packages")

;; Meow keypad (Ctrl chords without modifiers); Evil stays for editing.
(package! meow)

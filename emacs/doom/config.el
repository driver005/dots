;;; $DOOMDIR/config.el -*- lexical-binding: t; -*-

;; Core extensions
;; Garbage collector and Emacs core speed tuning
(load! "+perf")
;; Non-blocking external processes, PATH import, dired mutations
(load! "+async")
;; Themes, visual tweaks, and window decorations
(load! "+ui")
;; Text manipulation, save key, regexp replace
(load! "+editor")
;; Boolean and number toggling
(load! "+toggle")
;; Corfu autocomplete interface and behavior
(load! "+completion")
;; Org-mode modernizations and agenda setup
(load! "+org")
;; External tools (Git, Debugger, Dired, etc.)
(load! "+tools")

;; Windows shell/redisplay fixes (no-op elsewhere)
(when (eq system-type 'windows-nt)
  (load! "+windows"))

;; Full Meow modal editing
(load! "+meow")

;; Languages
;; Language-specific server configurations
(load! "+langs")

;; Private AI Modules
;; Ellama chat
(load! "plugin/ai/ellama/config")
;; Agent configuration
(load! "plugin/ai/agent/config")
;; Tabby code completion
(load! "plugin/ai/tabby/config")
;; Tabby load balancer
(load! "plugin/ai/tabby/balancer")
;; Tabby UI menu
(load! "plugin/ai/tabby/menu")
;; Tabby NES integration
(load! "plugin/ai/tabby/nes")


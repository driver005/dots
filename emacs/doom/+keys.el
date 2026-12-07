;;; +keys.el -*- lexical-binding: t; -*-

;; Custom bindings layered on top of Doom's stock leader menus. Loaded last
;; so these win over module bindings, but stock menus remain intact.

;; C-s is the only save key.
(map! :leader "f s" nil)

;; AI prefix.
(map! :leader
      (:prefix ("a" . "ai")
       :desc "Agent shell"         "a" #'agent-shell
       :desc "Agent dashboard"     "A" #'agent-shell-dashboard
       :desc "Ellama chat"         "e" #'ellama-chat
       :desc "Ellama model"        "m" #'ellama-select-model
       :desc "Ellama improve code" "i" #'ellama-code-improve
       :desc "Ellama summarize"    "s" #'ellama-summarize))

(map! :leader
      :desc "Ellama ask about region" "?" #'ellama-ask-about
      :desc "Tabby menu"              "T" #'tabby-menu)

;; Toggles live in Doom's existing SPC t menu.
(map! :leader
      (:prefix "t"
       :desc "Rainbow delimiters" "p" #'rainbow-delimiters-mode
       :desc "Rainbow hex colors" "h" #'rainbow-mode
       :desc "Symbol overlay"     "o" #'symbol-overlay-mode
       :desc "Dim blocks"         "z" #'focus-mode))

;; AI commit under Doom's git menu.
(map! :leader
      (:prefix "g"
       :desc "AI commit"        "a" #'magit-gptcommit-generate
       :desc "Accept AI commit" "A" #'magit-gptcommit-commit-accept))

;; Custom Doom-menu additions kept on their original keys.
(map! :leader
      (:prefix "b"
       :desc "Kill all" "K" #'doom/kill-all-buffers)
      (:prefix "i"
       :desc "File path" "F" (cmd!! #'+default/insert-file-path t)
       :desc "Ex path"   "p" (cmd! (evil-ex "r!echo ")))
      (:prefix "q"
       :desc "Clear frame" "F" #'doom/kill-all-buffers)
      (:prefix "s"
       :desc "All buffers" "B" (cmd!! #'consult-line-multi 'all-buffers)))

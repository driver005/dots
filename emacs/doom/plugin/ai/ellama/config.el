;;; plugin/ai/ellama/config.el -*- lexical-binding: t; -*-

;; Ellama: dedicated LLM chat sessions via OpenCode Zen.
;;
;; Keybindings live in +keys.el:
;;   SPC a e   ellama-chat
;;   SPC a m   ellama-select-model
;;   SPC a i   ellama-code-improve
;;   SPC a s   ellama-summarize
;;   SPC ?     ellama-ask-about

(use-package! ellama
  :defer t
  :init
  (setq ellama-language "English"
        ellama-sessions-directory (expand-file-name "~/.ellama-sessions/")
        ellama-chat-display-action-function #'display-buffer-full-frame
        ellama-naming-scheme 'ellama-generate-name-by-llm
        ellama-show-elapsed-time t
        ;; Only the explicit SPC a / SPC ? bindings; no duplicate C-c e map.
        ellama-enable-keymap nil)
  :config
  (require 'llm-openai)

  (defun +ellama--opencode-zen-provider ()
    "Return an llm provider for OpenCode Zen."
    (make-llm-openai-compatible
     :url "opencode.ai/zen/v1/"
     :key (lambda () (getenv "OPENCODE_API_KEY"))
     :chat-model "deepseek-v4.1-flash"))

  (setq ellama-provider (+ellama--opencode-zen-provider)))

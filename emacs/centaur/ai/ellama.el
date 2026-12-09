;;; ai/ellama.el --- LLM chat via OpenCode Zen -*- lexical-binding: t; -*-

(use-package ellama
  :ensure t
  :defer t
  :init
  (setq ellama-language "English"
        ellama-sessions-directory (expand-file-name "~/.ellama-sessions/")
        ellama-chat-display-action-function #'display-buffer-full-frame
        ellama-naming-scheme 'ellama-generate-name-by-llm
        ellama-show-elapsed-time t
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

;;; ai/gptcommit.el --- AI commit messages -*- lexical-binding: t; -*-

(use-package magit-gptcommit
  :ensure t
  :after magit
  :commands (magit-gptcommit-generate
             magit-gptcommit-commit-accept
             magit-gptcommit-mode)
  :init
  (require 'llm-openai nil t)
  :custom
  (magit-gptcommit-llm-provider
   (make-llm-openrouter :key (lambda () (getenv "OPENROUTER_API_KEY"))
                        :chat-model "cohere/north-mini-code:free"))
  (magit-gptcommit-llm-provider-max-tokens 1024)
  (llm-warn-on-nonfree nil)
  :config
  (magit-gptcommit-mode 1)
  (magit-gptcommit-status-buffer-setup)
  (add-hook 'git-commit-setup-hook #'magit-gptcommit-commit-accept))

(use-package llm
  :ensure t
  :defer t)

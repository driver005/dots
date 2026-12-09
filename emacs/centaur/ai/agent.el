;;; ai/agent.el --- ACP agent shell -*- lexical-binding: t; -*-

;; Requires the Claude ACP bridge on PATH:
;;   npm install -g @agentclientprotocol/claude-agent-acp

(use-package agent-shell
  :ensure t
  :defer t
  :commands (agent-shell))

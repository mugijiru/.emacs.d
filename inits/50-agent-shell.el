(el-get-bundle agent-shell)

(setopt agent-shell-openai-codex-environment '("INITIAL_AGENT_MODE=read-only"))
(setopt agent-shell-openai-default-session-mode-id "read-only")

(my/keymap-popup-define kp/agent-shell-mode
  :description "Agent Shell"
  :group "Operation"
  "!" ("Abort" agent-shell-abort)
  "c" ("Clear" agent-shell-clear-buffer)
  "r" ("Restart" agent-shell-restart))

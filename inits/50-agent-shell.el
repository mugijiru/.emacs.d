(el-get-bundle agent-shell)

(setopt agent-shell-openai-codex-environment '("INITIAL_AGENT_MODE=read-only"))
(setopt agent-shell-openai-default-session-mode-id "read-only")

(my/keymap-popup-define kp/agent-shell-mode
  :description "Agent Shell"
  :group "Operation"
  "!" ("Interrrupt" agent-shell-interrupt)
  "c" ("Clear" agent-shell-clear-buffer)
  "r" ("Restart" agent-shell-restart)

  :group "Session"
  "m" ("Model" agent-shell-set-session-model)
  "t" ("Thought" agent-shell-set-session-thought-level))

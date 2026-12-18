(el-get-bundle agent-shell)

(setopt agent-shell-openai-codex-environment '("INITIAL_AGENT_MODE=read-only"))
(setopt agent-shell-openai-default-session-mode-id "read-only")
(setopt agent-shell-session-restore-verbosity 'first-last)

(my/keymap-popup-define kp/agent-shell-mode
  :description "Agent Shell"
  :group "Operation"
  "!" ("Interrrupt" agent-shell-interrupt)
  "c" ("Clear" agent-shell-clear-buffer)
  "r" ("Restart" agent-shell-restart)
  "R" ("Reload" agent-shell-reload)
  "z" ("Resume" agent-shell-resume-session)

  :group "Copy"
  "w" ("Last Output" agent-shell-copy-last-output)
  "s" ("Session ID"  agent-shell-copy-session-id)

  :group "Session"
  "m" ("Model" agent-shell-set-session-model)
  "t" ("Thought" agent-shell-set-session-thought-level)

  :group "Transcript"
  "o" ("Open" agent-shell-open-transcript)
  "S" ("Save" agent-shell-save-transcript))

+++
title = "agent-shell"
draft = false
+++

## 概要 {#概要}

[agent-shell](https://github.com/xenodium/agent-shell) は Emacs の上で様々な AI Agent を動かすためのパッケージ。
自身はひとまず Codex を使うために導入している。


## インストール {#インストール}

el-get のレシピは自前で用意している。

```emacs-lisp
( :name agent-shell
  :website "https://github.com/xenodium/agent-shell"
  :description "Native agentic integrations for Claude Code, Gemini CLI, etc"
  :type github
  :pkgname "xenodium/agent-shell"
  :depends (acp shell-maker)
  :branch "main")
```

[acp.el](https://github.com/xenodium/acp.el) も依存関係に含まれるのでそのレシピも用意している

```emacs-lisp
( :name acp
  :website "https://github.com/xenodium/acp.el"
  :description "An ACP (Agent Client Protocol) implementation"
  :type github
  :pkgname "xenodium/acp.el"
  :branch "main")
```

これを `el-get-bundle` でインストールしている

```emacs-lisp
(el-get-bundle agent-shell)
```


## 設定 {#設定}

Codex でいつも read-only で動かしているので、その設定だけ入れている

```emacs-lisp
(setopt agent-shell-openai-codex-environment '("INITIAL_AGENT_MODE=read-only"))
(setopt agent-shell-openai-default-session-mode-id "read-only")
```


## キーバインド {#キーバインド}

keymap-popup を使って keybind を定義している

```emacs-lisp
(my/keymap-popup-define kp/agent-shell-mode
  :description "Agent Shell"
  :group "Operation"
  "!" ("Interrrupt" agent-shell-interrupt)
  "c" ("Clear" agent-shell-clear-buffer)
  "r" ("Restart" agent-shell-restart)

  :group "Session"
  "m" ("Model" agent-shell-set-session-model)
  "t" ("Thought" agent-shell-set-session-thought-level))
```

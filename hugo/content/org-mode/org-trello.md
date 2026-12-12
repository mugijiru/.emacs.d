+++
title = "org-trello"
draft = false
weight = 11
+++

## 概要 {#概要}

[org-trello](https://org-trello.github.io/) は org-mode を使って Trello のタスクを管理するためのパッケージ。


## インストール {#インストール}

いつも通り el-get でインストールしている

```emacs-lisp
(el-get-bundle org-trello)
```


## 同期するコマンドの用意 {#同期するコマンドの用意}

バッファと Trello との同期する関数はあるのだけど
コマンドにはなっていなかったので同期するためのコマンドを用意している

```emacs-lisp
(defun my/org-trello-fetch-buffer ()
  (interactive)
  (org-trello-sync-buffer t))
```


## キーバインド設定 {#キーバインド設定}

キーバインドは覚えられないので、
keymap-popup の定義を用意している

```emacs-lisp
(my/keymap-popup-define kp/org-trello
  :description "Org Trello"
  :group "Install"
  "i" ("Board metadata" org-trello-install-board-metadata)
  "I" ("Setup" org-trello-install-key-and-token)

  :group "Sync"
  "s" ("← Trello" my/org-trello-fetch-buffer)
  "S" ("→ Trello" org-trello-sync-buffer)

  :group "Other"
  "V" ("Version" org-trello-version))
```

| Key | 効果                  |
|-----|---------------------|
| i   | Board のメタデータをインストールする |
| I   | Key と トークンを設定する |
| s   | Trello の情報を引っ張ってくる |
| S   | Trello の情報を連携する |
| V   | バージョン情報を表示  |


## その他 {#その他}

まだ試していないが
<https://github.com/gizmomogwai/org-kanban>
と組み合わせるとビジュアル的に見れて嬉しいとかあるかもしれない

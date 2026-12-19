+++
title = "Slack"
draft = false
+++

## 概要 {#概要}

[emacs-slack](https://github.com/emacs-slack/emacs-slack) は Emacs で動く Slack クライアント。


## インストール {#インストール}

el-get 用のレシピを自前で用意している

```emacs-lisp
( :name emacs-slack
  :website "https://github.com/emacs-slack/emacs-slack"
  :description "Slack client for Emacs"
  :type github
  :pkgname "emacs-slack/emacs-slack"
  :depends (request websocket oauth2 circe alert emojify dash s ts)
  :branch "master")
```

そして `el-get-bundle` でインストールしている

```emacs-lisp
(el-get-bundle emacs-slack)
```


## チーム登録 {#チーム登録}

とりあえず2つのチームにログインできるように設定している

```emacs-lisp
(slack-register-team
 :name "my-slack"
 :token (auth-source-pick-first-password  :host "my-slack" :user "me")
 :cookie (auth-source-pick-first-password :host "my-slack" :user "me^cookie")
 :full-and-display-names t
 :mark-as-read-immediately nil
 :subscibed-channels '("general" "random" "develop" "emacs-update" "emacs-hugo-build"))

(slack-register-team
 :name "twok"
 :token (auth-source-pick-first-password  :host "twok-slack" :user "me")
 :cookie (auth-source-pick-first-password :host "twok-slack" :user "me^cookie")
 :full-and-display-names t
 :mark-as-read-immediately nil
 :subscibed-channels '("lobby" "tech" "tokyo" "okinawa" "healthcare"))
```


## キーバインド {#キーバインド}

とりあえず一部の有用そうなコマンドを設定して様子見。
というかコマンド何があるかよく分かってないけどね。

```emacs-lisp
(my/keymap-popup-define kp/slack-message-buffer-mode
  :description "Slack Message"
  :group "Select"
  "c" ("Channel" slack-channel-select)
  "m" ("DM" slack-im-select)
  "g" ("Group DM" slack-group-select)
  "r" ("Room" slack-select-rooms)
  "u" ("Unread rooms" slack-select-unread-rooms)

  :group "Edit"
  "e" ("Edit" slack-message-edit)
  "@" ("Reaction" slack-message-add-reaction)
  "t" ("Thread" slack-thread-show-or-create)
  "q" ("quote" slack-quote-and-reply)

  :group "Other"
  "G" ("Update group list" slack-group-list-update))
```

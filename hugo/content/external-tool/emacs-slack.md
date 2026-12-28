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

まずチーム登録用のコマンドを wrap する関数を用意している。
これは auth source に token, cookie が登録されているかチェックして
なければ登録処理を行わなようになっている。

```emacs-lisp
(defun my/slack-register-team (host subscribed-channels)
  (let ((token (auth-source-pick-first-password  :host host :user "me"))
        (cookie (auth-source-pick-first-password :host host :user "me^cookie")))
    (if (and token cookie)
        (slack-register-team
         :name host
         :token token
         :cookie cookie
         :full-and-display-names t
         :mark-as-read-immediately nil
         :subscibed-channels subscribed-channels)
      (message "Slack token or cookie not found for host: %s" host))))
```

そしてとりあえず2つのチームにログインできるように設定している

```emacs-lisp
(my/slack-register-team "my-slack" '("general" "random" "develop" "emacs-update" "emacs-hugo-build"))
(my/slack-register-team "twok-slack" '("lobby" "tech" "tokyo" "okinawa" "healthcare"))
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

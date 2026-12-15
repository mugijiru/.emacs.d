+++
title = "copilot-chat"
draft = false
+++

## 概要 {#概要}

[copilot-chat.el](https://github.com/chep/copilot-chat.el) は Emacs から GitHub Copilot Chat を使えるようにするパッケージ。


## インストール {#インストール}

el-get 本体にはレシピがないので自前で用意している。
なお依存している [shell-maker](https://github.com/xenodium/shell-maker) などのレシピは [chatgpt-shell の設定ページ]({{< relref "chatgpt-shell" >}}) に置いてある

```emacs-lisp
(:name copilot-chat
       :website "https://github.com/chep/copilot-chat.el"
       :description "This plugin allows you to chat with github copilot."
       :type github
       :pkgname "chep/copilot-chat.el"
       :depends (request markdown-mode magit transient org-mode polymode shell-maker mcp web-server))
```

依存関係にある mcp.el, web-server のレシピも追加している

```emacs-lisp
(:name mcp
       :website "https://github.com/lizqwerscott/mcp.el"
       :description "Model Context Protocol for Emacs"
       :type github
       :pkgname "lizqwerscott/mcp.el")
```

```emacs-lisp
( :name web-server
  :website "https://github.com/eschulte/emacs-web-server"
  :description "Emacs Web Server"
  :type github
  :pkgname "eschulte/emacs-web-server"
  :depends (cl-lib)
  :branch "master")
```

そして `el-get-bundle` でインストールしている

```emacs-lisp
(el-get-bundle copilot-chat)
```


## 最初の起動 {#最初の起動}

とりあえず `M-x copilot-chat-display` で起動する。

最初の起動の時は適当なメッセージを `C-c C-c` で送信すると
GitHub Copilot Chat を有効にするための認証コードとメッセージが minibuffer に表示されるので
その認証コードをコピーして Enter を叩いたら Web ブラウザに認証コードを入れる画面が表示されるので
あとは画面に従って動かしましょう


## 設定 {#設定}

色々使っていると frontend は `shell-maker` の方が使いやすいっぽいのでそれを指定している

```emacs-lisp
(setopt gh-copilot-chat-frontend 'org)
```

そしてコミットメッセージの生成モデルも指定している

```emacs-lisp
(setopt gh-copilot-chat-commit-model "claude-haiku-5.5")
```

また出力は日本語の方が日本人には嬉しいので
ひとまず `copilot-chat-org-prompt` 及び `copilot-chat-markdown-prompt` の末尾に日本語を出力するように指定している。
またコミットメッセージの生成もカスタマイズしている。

その際 `copilot-chat-common` の読み込み後に設定しないと変数がないというエラーになるので
`with-eval-after-load` の中に閉じ込めている。
まあこのエラーになる問題は 2025/03 の本体のリファクタで解消しているかもしれないけど。

```emacs-lisp
(with-eval-after-load 'copilot-chat-prompts
  (setq my/gh-copilot-chat-org-prompt-original gh-copilot-chat-org-prompt)
  (setopt gh-copilot-chat-org-prompt (concat my/gh-copilot-chat-org-prompt-original "\n出力には日本語を用います"))

  (setq my/gh-copilot-chat-markdown-prompt-original gh-copilot-chat-markdown-prompt)
  (setopt gh-copilot-chat-markdown-prompt (concat my/gh-copilot-chat-markdown-prompt-original "\n出力には日本語を用います"))

  (setq my/gh-copilot-chat-commit-prompt-original gh-copilot-chat-commit-prompt)
  (setopt gh-copilot-chat-commit-prompt (concat "description には英語 body には日本語を用いる。また1行は66文字以内に収めること。ただし日本語は1文字を2文字換算とする\n" my/gh-copilot-chat-commit-prompt-original)))
```


## キーバインド {#キーバインド}

色々な起動コマンドがあるので `keymap-popup` を使って入力メニューの定義をしてる。
使うのは偏るかもしれないけど、とりあえずこれで行ってみる

```emacs-lisp
(my/keymap-popup-define kp/ai
  :description "AI Tools"
  :group "Copilot Chat"
  "c" ("Chat"             gh-copilot-chat-display)
  "S" ("Switch"           gh-copilot-chat-switch-to-buffer)
  "d" ("Doc"              gh-copilot-chat-doc)
  "r" ("Review"           gh-copilot-chat-review-whole-buffer)
  "f" ("Fix"              gh-copilot-chat-fix)
  "C" ("Insert"           gh-copilot-chat-ask-and-insert)
  "o" ("Optimize"         gh-copilot-chat-optimize)
  "t" ("Write test"       gh-copilot-chat-test)

  :group "Explain(Copilot Chat)"
  "e" ("Selected"         gh-copilot-chat-explain)
  "s" ("Symbol at line"   gh-copilot-chat-explain-symbol-at)
  "F" ("Function"         gh-copilot-chat-explain-defun)

  :group "Other tools"
  "a" ("Agent Shell"      agent-shell)
  "g" ("GPTel"            gptel)

  :group "Commit message"
  "I" ("Insert"           gh-copilot-chat-insert-commit-message))
```

transient も標準で定義されているので
それを各 prompt-mode で `kp/major-mode-popup` 経由で起動できるようにしている。

```emacs-lisp
(my/keymap-popup-define kp/copilot-chat-org-prompt-mode
  :description "Copilot Chat Org Prompt"
  :group "Common"
  "m" ("Menu" gh-copilot-chat-transient))

(my/keymap-popup-define kp/copilot-chat-markdown-prompt-mode
  :description "Copilot Chat Markdown Prompt"
  :group "Common"
  "m" ("Menu" gh-copilot-chat-transient))

(my/keymap-popup-define kp/copilot-chat-shell-mode
  :description "Copilot Chat Shell Prompt"
  :group "Common"
  "m" ("Menu" gh-copilot-chat-transient))
```

まあ keymap-popup で定義されているやつを移植したりしても良さそうだけど
一旦ミニマムに対応。頑張るのも面倒なので。

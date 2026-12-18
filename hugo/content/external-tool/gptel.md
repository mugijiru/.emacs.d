+++
title = "gptel"
draft = false
+++

## 概要 {#概要}

[gptel](https://github.com/karthink/gptel) は Emacs 上で動く LLM クライアント。
自分のマシン上で LLM を動かしてそれを Emacs から触るために導入した。


## インストール {#インストール}

el-get 本体にもレシピはあるけどちょっと古そうなので自前で用意している

```emacs-lisp
( :name gptel
  :website "https://github.com/karthink/gptel"
  :description "A simple ChatGPT client"
  :type github
  :pkgname "karthink/gptel"
  :depends (compat transient)
  :minimum-emacs-version "27.1"
  :branch "master")
```

そして `el-get-bundle` でインストールしている

```emacs-lisp
(el-get-bundle gptel)
```


## 設定 {#設定}

ひとまず Qwen をいくつかと追加のモデルの定義を入れている。

```emacs-lisp
(defconst my/gptel-local-models
  '((qwen3.5-4b
     :description "軽量・定型作業向け"
     :context-window 16.384
     :capabilities (tool-use)
     :input-cost 0
     :output-cost 0)

    (qwen3.5-9b
     :description "日常的な対話・コーディング"
     :context-window 16.384
     :capabilities (tool-use)
     :input-cost 0
     :output-cost 0)

    (qwen3.5-9b-long
     :description "日常的な対話・コーディング(cecli 併用)"
     :context-window 32.768
     :capabilities (tool-use)
     :input-cost 0
     :output-cost 0)

    ;; 今使っている llama.cpp で動かせないのでコメントアウト
    ;; (qwen3.8-27b
    ;;  :description "高度な推論・夜間処理"
    ;;  :context-window 8.192
    ;;  :capabilities (tool-use)
    ;;  :input-cost 0
    ;;  :output-cost 0)

    (gpt-oss-20b
     :description "高度な推論・夜間処理"
     :context-window 8.192
     :capabilities (tool-use)
     :input-cost 0
     :output-cost 0)

    (gemma4-12b
     :description "日常的な対話・コーディング"
     :context-window 8.192
     :capabilities (tool-use)
     :input-cost 0
     :output-cost 0)

    (gemma4-12b-long
     :description "日常的な対話・コーディング"
     :context-window 32.768
     :capabilities (tool-use)
     :input-cost 0
     :output-cost 0)))
```

そしてそれらを使って `gptel-make-openai` で
Thinking 有/無 の両方を backend として登録している

```emacs-lisp
(gptel-make-openai "Local Fast"
  :host "localhost:58080"
  :protocol "http"
  :endpoint "/v1/chat/completions"
  :key nil
  :stream t
  :models my/gptel-local-models
  :request-params '(:chat_template_kwargs
                    (:enable_thinking :json-false)
                    :temperature 0.7
                    :top_p 0.8
                    :top_k 20
                    :min_p 0.0
                    :presence_penalty 1.5
                    :repeat_penalty 1.0))

(gptel-make-openai "Local Thinking"
  :host "127.0.0.1:58080"
  :protocol "http"
  :key nil
  :stream t
  :models my/gptel-local-models
  :request-params '(:chat_template_kwargs
                    (:enable_thinking t)
                    :thinking_budget_token 2048
                    :temperature 0.6
                    :top_p 0.95
                    :top_k 20
                    :min_p 0.0
                    :presence_penalty 0.0
                    :repeat_penalty 1.0))
```

そして Fast の方をデフォルトのバックエンドとして登録している

```emacs-lisp
(setopt gptel-backend (gptel-get-backend "Local Fast"))
```

今は model として `gemma4-12b-long` を指定しています。
というのも llama.cpp で同時に読み込むモデルを1つに制限しているので
普段使いするのはこれに固定しようかなと。

```emacs-lisp
(setopt gptel-model 'gemma4-12b-long)
```

会話時には org-mode 形式になるようにしている

```emacs-lisp
(setopt gptel-default-mode 'org-mode)
```


## 関連パッケージ {#関連パッケージ}


### gptel-magit {#gptel-magit}


#### 概要 {#概要}

[gptel-magit](https://github.com/ragnard/gptel-magit) は gptel と magit を使って
diff を説明させたり commit message を生成させたりするパッケージ。

自分 commit message の生成目的に導入している。

なお類似パッケージに [gptel-commit](https://github.com/lakkiy/gptel-commit) というのもあるが
Claude Code を使う部分のコードが多かったり
カスタマイズ変数があまり定義されていなかったりで
あまり自分には合わなさそうなので gptel-magit を選択した。


#### インストール {#インストール}

el-get のレシピは自前で用意している。

```emacs-lisp
( :name gptel-magit
  :website "https://github.com/ragnard/gptel-magit"
  :description "LLM functionality for magit"
  :type github
  :pkgname "ragnard/gptel-magit"
  :depends (magit gptel)
  :minimum-emacs-version "28.1"
  :branch "main")
```

そしてそれを `el-get-bundle` でインストールしている。

```emacs-lisp
(el-get-bundle gptel-magit)
```


#### 設定 {#設定}

少し生成に時間がかかっても良いので
ちょっとだけ重い `Gemma 4 12B` の長めのコンテキストのものを指定している。

```emacs-lisp
(setopt gptel-magit-model 'gemma4-12b-long)
```

magit が読み込まれた後に読み込まれれば良いので
`with-eval-after-load` を使って magit の読み込みの後に
`gptel-magit-install` を動かしている。

そのタイミングでコミットメッセージ用のプロンプトも設定している。
オリジナルのプロンプトを活かしつつ
本文を日本語にするよう指示を与えている。

```emacs-lisp
(with-eval-after-load 'magit
  (gptel-magit-install)
  (setopt gptel-magit-commit-prompt
          (concat
           "IMPORTANT LANGUAGE REQUIREMENTS:
- The subject line MUST be in English.
- The commit body MUST be in Japanese (日本語).

"
           gptel-magit-prompt-conventional-commits
           "

Example of a valid commit message:

fix: Prevent duplicate user registration

ユーザー登録時の重複チェックを追加した
同一メールアドレスでの登録を防止する

Return only the commit message.
Do not include explanations or Markdown code fences.")))
```


### gptel-forge-prs {#gptel-forge-prs}


#### 概要 {#概要}

[gptel-forge-prs](https://github.com/ArthurHeymans/gptel-forge-prs) は Forge を gptel で強化するやつ。
具体的には PR 作成の際の文書を作ってくれる。


#### インストール {#インストール}

いつものように自前で el-get の recipe を用意している

```emacs-lisp
( :name gptel-forge-prs
  :website "https://github.com/ArthurHeymans/gptel-forge-prs"
  :description "LLM functionality for pull request using forge"
  :type github
  :pkgname "ArthurHeymans/gptel-forge-prs"
  :depends (magit forge gptel)
  :minimum-emacs-version "28.1"
  :branch "master")
```

そしてそれを `el-get-bundle` でインストール

```emacs-lisp
(el-get-bundle gptel-forge-prs)
```


#### 設定 {#設定}

こちらも生成は多少待てるので `Gemma 4 12B` のコンテキストが長いやつを指定している

```emacs-lisp
(setopt gptel-forge-prs-model 'gemma4-12b-long)
```

読み込みは forge が読み込まれてからにしたいので `with-eval-after-load` で読み込んでいる

```emacs-lisp
(with-eval-after-load 'forge
  (gptel-forge-prs-install))
```

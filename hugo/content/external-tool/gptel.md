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

ひとまず Qwen を動かしているのでそれらの定義を入れている。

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

    (qwen3.8-27b
     :description "高度な推論・夜間処理"
     :context-window 8.192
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

あとはとりあえず model として `qwen3.5-9b` を指定したり

```emacs-lisp
(setopt gptel-model 'qwen3.5-9b)
```

会話時に org-mode 形式になるようにしている

```emacs-lisp
(setopt gptel-default-mode 'org-mode)
```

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

    (qwen3.8-27b
     :description "高度な推論・夜間処理"
     :context-window 8.192
     :capabilities (tool-use)
     :input-cost 0
     :output-cost 0)

    (qwen4-35b-a3b
     :description "高度な推論・夜間処理"
     :context-window 8.192
     :capabilities (tool-use)
     :input-cost 0
     :output-cost 0)

    (ling3.0-tiny
     :description "推論・エージェント"
     :context-window 16.384
     :capabilities (tool-use)
     :input-cost 0
     :output-cost 0)

    (lfm2.5-8b-a1b
     :description "エッジ端末・高速推論"
     :context-window 8.192
     :capabilities (tool-use)
     :input-cost 0
     :output-cost 0)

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

今は model として `ling3.0-tiny` を指定しています。
速いので一旦これにしてみて賢さを確認しようかなって

```emacs-lisp
(setopt gptel-model 'ling3.0-tiny)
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

ちょっと前までは少し生成に時間がかかっても良いという考えで
ちょっとだけ重い `Gemma 4 12B` の長めのコンテキストのものを指定している。
他にもいくつか試したが
速度とメモリ使用量、生成テキストの精度的にこいつが一番バランスが良いと判断した。

```emacs-lisp
(setopt gptel-magit-model 'gemma4-12b-long)
```

magit が読み込まれた後に読み込まれれば良いので
`with-eval-after-load` を使って magit の読み込みの後に
`gptel-magit-install` を動かしている。

```emacs-lisp
(with-eval-after-load 'magit
  (gptel-magit-install))
```

またコミットメッセージ用のプロンプトも設定していて
本文は日本語にするよう指示を与えている。

```emacs-lisp
(setopt gptel-magit-commit-prompt
        "You are an expert Git commit message writer.
Write a concise Conventional Commit message based on the provided diff.

SUBJECT:
- Write in English.
- Format: <type>(<optional scope>): <description>
- Allowed types: build, chore, ci, docs, feat, fix, perf, refactor, style, test.
- Use feat for new features and fix for bug fixes.
- Include a scope only when useful.
- Use the imperative mood.
- Capitalize the first word of the description.
- Aim for 60 characters or fewer.
- Do not end with punctuation.

BODY:
- Write in natural, concise Japanese using plain style (常体).
- Separate the subject and body with a blank line.
- Explain the main changes and their purpose.
- Focus on meaningful changes rather than implementation details.
- Use bullet points for multiple distinct changes.
- Keep each bullet on a single line.
- Do not repeat the subject or invent information.
- Omit the body when the subject is sufficient.

EXAMPLES:

fix: Prevent duplicate user registration

同一メールアドレスによる重複登録を防ぐため、登録時の重複チェックを追加した。

feat: Support attachment search

- 添付ファイルを検索対象に追加。
- 検索結果にファイル名とリンクを表示。
- 本文を取得できない添付ファイルを回答生成の対象から除外。

refactor: Simplify user authentication

Return only the commit message without Markdown code fences.")
```

そして `gptel-magit--format-commit-message` の挙動がよろしくないので
`advice` で override している

```emacs-lisp
(with-eval-after-load 'gptel-magit
  (advice-add 'gptel-magit--format-commit-message
              :override #'identity))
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

こちらも `gptel-magit` に合わせて `Gemma 4 12B` を設定している。
コンテキストは長めに確保しているやつを llama.cpp には読み込ませている

```emacs-lisp
(setopt gptel-forge-prs-model 'gemma4-12b-long)
```

読み込みは forge が読み込まれてからにしたいので `with-eval-after-load` で読み込んでいる

```emacs-lisp
(with-eval-after-load 'forge
  (gptel-forge-prs-install))
```

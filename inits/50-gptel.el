(el-get-bundle gptel)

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

(setopt gptel-backend (gptel-get-backend "Local Fast"))

(setopt gptel-model 'ling3.0-tiny)

(setopt gptel-default-mode 'org-mode)

(el-get-bundle gptel-magit)

(setopt gptel-magit-model 'gemma4-12b-long)

(with-eval-after-load 'magit
  (gptel-magit-install))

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

(with-eval-after-load 'gptel-magit
  (advice-add 'gptel-magit--format-commit-message
              :override #'identity))

(el-get-bundle gptel-forge-prs)

(setopt gptel-forge-prs-model 'gemma4-12b-long)

(with-eval-after-load 'forge
  (gptel-forge-prs-install))

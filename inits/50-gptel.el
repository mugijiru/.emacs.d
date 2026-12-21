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

(setopt gptel-model 'gemma4-12b-long)

(setopt gptel-default-mode 'org-mode)

(el-get-bundle gptel-magit)

(setopt gptel-magit-model 'gemma4-12b-long)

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

(el-get-bundle gptel-forge-prs)

(setopt gptel-forge-prs-model 'gemma4-12b-long)

(with-eval-after-load 'forge
  (gptel-forge-prs-install))

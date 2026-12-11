(el-get-bundle copilot)

;; (add-hook 'prog-mode-hook 'copilot-mode)

(with-eval-after-load 'company
  ;; disable inline previews
  (delq 'company-preview-if-just-one-frontend company-frontends))

(with-eval-after-load 'copilot
  (define-key copilot-completion-map (kbd "<tab>") 'copilot-accept-completion)
  (define-key copilot-completion-map (kbd "TAB") 'copilot-accept-completion)
  (define-key copilot-completion-map (kbd "M-f") 'copilot-accept-completion-by-word)
  (define-key copilot-completion-map (kbd "M-n") 'copilot-next-completion)
  (define-key copilot-completion-map (kbd "M-p") 'copilot-previous-completion))

(setopt copilot-max-char-warning-disable t)

(setopt copilot-indent-offset-warning-disable t)

(el-get-bundle copilot-chat)

(setopt gh-copilot-chat-frontend 'org)

(setopt gh-copilot-chat-commit-model "claude-haiku-5.5")

(with-eval-after-load 'copilot-chat-prompts
  (setq my/gh-copilot-chat-org-prompt-original gh-copilot-chat-org-prompt)
  (setopt gh-copilot-chat-org-prompt (concat my/gh-copilot-chat-org-prompt-original "\n出力には日本語を用います"))

  (setq my/gh-copilot-chat-markdown-prompt-original gh-copilot-chat-markdown-prompt)
  (setopt gh-copilot-chat-markdown-prompt (concat my/gh-copilot-chat-markdown-prompt-original "\n出力には日本語を用います"))

  (setq my/gh-copilot-chat-commit-prompt-original gh-copilot-chat-commit-prompt)
  (setopt gh-copilot-chat-commit-prompt (concat "description には英語 body には日本語を用いる。また1行は66文字以内に収めること。ただし日本語は1文字を2文字換算とする\n" my/gh-copilot-chat-commit-prompt-original)))

(my/keymap-popup-define kp/copilot-chat
  :description "Copilot Chat"
  :group "Launch"
  "c" ("Chat"             gh-copilot-chat-display)
  "S" ("Switch"           gh-copilot-chat-switch-to-buffer)
  "d" ("Doc"              gh-copilot-chat-doc)
  "r" ("Review"           gh-copilot-chat-review-whole-buffer)
  "f" ("Fix"              gh-copilot-chat-fix)
  "C" ("Insert"           gh-copilot-chat-ask-and-insert)
  "o" ("Optimize"         gh-copilot-chat-optimize)
  "t" ("Write test"       gh-copilot-chat-test)

  :group "Explain"
  "e" ("Selected"         gh-copilot-chat-explain)
  "s" ("Symbol at line"   gh-copilot-chat-explain-symbol-at)
  "f" ("Function"         gh-copilot-chat-explain-defun)

  :group "Commit message"
  "I" ("Insert"           gh-copilot-chat-insert-commit-message))

(with-eval-after-load 'major-mode-hydra
  (major-mode-hydra-define copilot-chat-org-prompt-mode (:separator "-" :quit-key "q" :title (concat (nerd-icons-mdicon "nf-md-robot") " Copilot Chat Org Prompt"))
    ("Common"
     (("m" gh-copilot-chat-transient "Menu"))))
  (major-mode-hydra-define copilot-chat-markdown-prompt-mode (:separator "-" :quit-key "q" :title (concat (nerd-icons-mdicon "nf-md-robot") " Copilot Chat Markdown Prompt"))
    ("Common"
     (("m" gh-copilot-chat-transient "Menu"))))
  (major-mode-hydra-define copilot-chat-shell-mode (:separator "-" :quit-key "q" :title (concat (nerd-icons-mdicon "nf-md-robot") " Copilot Chat Shell Prompt"))
    ("Common"
     (("m" gh-copilot-chat-transient "Menu")))))

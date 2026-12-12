(el-get-bundle rbenv)

(global-rbenv-mode)

(el-get-bundle bundler)

(el-get-bundle yard-mode)

(el-get-bundle ruby-refactor)

(setopt ruby-refactor-add-parens t)
(setopt ruby-refactor-let-position 'closest)

(el-get-bundle enh-ruby-mode)

(with-eval-after-load 'enh-ruby-mode
  (setq enh-ruby-add-encoding-comment-on-save nil)
  (setq enh-ruby-deep-indent-paren nil)
  (setq enh-ruby-deep-indent-construct nil)
  (setq enh-ruby-bounce-deep-indent nil))

(defun my/ruby-modes-hook ()
  (origami-mode 1)
  (company-mode 1)
  (setq-local company-backends
              '(company-capf (company-keywords company-dabbrev-code) company-yasnippet company-files company-dabbrev))

  (subword-mode 1)
  (copilot-mode 1)
  (ruby-refactor-mode 1)
  (yard-mode 1)
  (eldoc-mode 1)
  (setq-local lsp-enable-indentation nil)
  (turn-on-smartparens-strict-mode)
  (display-line-numbers-mode 1))

(add-hook 'enh-ruby-mode-hook 'my/ruby-modes-hook)

(add-hook 'ruby-ts-mode-hook 'my/ruby-modes-hook)

(add-to-list 'context-skk-programming-mode 'enh-ruby-mode)

(add-to-list 'context-skk-programming-mode 'ruby-ts-mode)

(my/keymap-popup-define kp/ruby-ts-mode
  :description "Ruby"
  :group "Edit"
  "{" ("Toggle block"       enh-ruby-toggle-block)
  "e" ("Insert end"        enh-ruby-insert-end)
  "p" ("Add param"         ruby-refactor-add-parameter)
  "i" ("if/unless block"   ruby-refactor-convert-post-condition)

  :group "Extract to"
  "M" ("method"    ruby-refactor-extract-to-method)
  "V" ("local var" ruby-refactor-extract-local-variable)
  "C" ("constant"  ruby-refactor-extract-constant)

  :group "RSpec"
  "l" ("Extract let"        ruby-refactor-extract-to-let)
  "s" ("Run associated spec" rspec-verify)
  "m" ("Run method spec"     rspec-verify-method)
  "r" ("Rerun last spec"     rspec-rerun)
  "f" ("Run last failed spec" rspec-run-last-failed)

  :group "REPL"
  "I" ("inf-ruby" inf-ruby)

  :group "Other"
  "j" ("Dumb Jump" dumb-jump-go)
  "o" ("Origami menu" kp/origami-popup))

(my/keymap-popup-define kp/enh-ruby-mode
  :description "Ruby"
  :group "Edit"
  "{" ("Toggle block"       enh-ruby-toggle-block)
  "e" ("Insert end"        enh-ruby-insert-end)
  "p" ("Add param"         ruby-refactor-add-parameter)
  "i" ("if/unless block"   ruby-refactor-convert-post-condition)

  :group "Extract to"
  "M" ("method"    ruby-refactor-extract-to-method)
  "V" ("local var" ruby-refactor-extract-local-variable)
  "C" ("constant"  ruby-refactor-extract-constant)

  :group "RSpec"
  "l" ("Extract let"        ruby-refactor-extract-to-let)
  "s" ("Run associated spec" rspec-verify)
  "m" ("Run method spec"     rspec-verify-method)
  "r" ("Rerun last spec"     rspec-rerun)
  "f" ("Run last failed spec" rspec-run-last-failed)

  :group "REPL"
  "I" ("inf-ruby" inf-ruby)

  :group "Other"
  "j" ("Dumb Jump" dumb-jump-go)
  "o" ("Origami menu" kp/origami-popup))

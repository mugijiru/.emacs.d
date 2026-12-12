(el-get-bundle lsp-mode)
(el-get-bundle lsp-ui)
(add-hook 'lsp-mode-hook 'lsp-ui-mode)

(custom-set-variables
 '(lsp-diagnostics-provider :flycheck)
 '(lsp-ui-doc-show-with-cursor t)
 '(lsp-ui-doc-alignment 'window))

;; Patch
;; https://github.com/emacs-lsp/lsp-ui/issues/184#issuecomment-1158057166
(with-eval-after-load 'lsp-ui-sideline
  (defun lsp-ui-sideline--align (&rest lengths)
    "Align sideline string by LENGTHS from the right of the window."
    (cons (+ (apply '+ lengths)
             (if (display-graphic-p) 1 2))
          'width))
  (defun lsp-ui-sideline--compute-height () nil))

(my/keymap-popup-define kp/lsp
  :description "LSP"
  :group "Find"
  "t" ("Type"           lsp-find-type-definition)
  "x" ("Definition"     lsp-find-definition)
  "r" ("References"     lsp-find-references)
  "i" ("Implementation" lsp-find-implementation)
  "d" ("Declaration"    lsp-find-declaration)

  :group "Code"
  "m" ("Rename"        lsp-rename)
  "f" ("Format buffer" lsp-format-buffer)
  "F" ("Format region" lsp-format-region)

  :group "UI"
  "M" ("Imenu"                  lsp-ui-imenu)
  "E" ("Errors list"            lsp-treemacs-errors-list)
  "V" ("Flycheck list"          lsp-ui-flycheck-list)
  "X" ("Peek definitions"       lsp-ui-peek-find-definitions)
  "R" ("Peek references"        lsp-ui-peek-find-references)
  "I" ("Peek implementations"   lsp-ui-peek-find-implementations)
  "S" ("Peek workspace symbols" lsp-ui-peek-find-workspace-symbol)

  :group "Server"
  "W" ("Restart server"    lsp-workspace-restart)
  "Q" ("Shutdown server"   lsp-workspace-shutdown)
  "d" ("Describe session"  lsp-describe-session)
  "D" ("Disconnect server" lsp-disconnect))

(with-eval-after-load 'lsp-mode
  (add-to-list 'lsp--formatting-indent-alist `(web-mode . web-mode-code-indent-offset))
  (add-to-list 'lsp--formatting-indent-alist `(tsx-ts-mode . typescript-ts-mode-indent-offset))
  (add-to-list 'lsp-file-watch-ignored-directories "tmp")
  (add-to-list 'lsp-file-watch-ignored-directories "[/\\\\]vendor\\'")
  (add-to-list 'lsp-file-watch-ignored-directories "hello-friend-ng")
  (add-to-list 'lsp-file-watch-ignored-directories "ox-hugo"))

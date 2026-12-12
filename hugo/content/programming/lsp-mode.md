+++
title = "lsp-mode"
draft = false
+++

## 概要 {#概要}

[lsp-mode](https://github.com/emacs-lsp/lsp-mode) は Emacs で Language server protocol が使えるようにするパッケージ。

より軽そうなやつに [eglot](https://github.com/joaotavora/eglot) というのもあるがこっちは試したことがない。


## インストール {#インストール}

lsp-mode 本体と
UI 周りを担当する lsp-ui-mode の両方をインストールしている。
また lsp-mode が有効になる際に lsp-ui-mode も同時に有効になるようにしている。

```emacs-lisp
(el-get-bundle lsp-mode)
(el-get-bundle lsp-ui)
(add-hook 'lsp-mode-hook 'lsp-ui-mode)
```


## カスタム変数 {#カスタム変数}

lsp-ui-doc はカーソル位置にある変数や関数などの説明を child frame で表示してくれるやつ。

これがデフォルトではフレーム基準で右上に表示するのだが
大きめの画面を分割して使っていると大分遠くに表示されてしまうので
window 基準で表示するように設定を変更している

```emacs-lisp
(custom-set-variables
 '(lsp-diagnostics-provider :flycheck)
 '(lsp-ui-doc-show-with-cursor t)
 '(lsp-ui-doc-alignment 'window))
```


## パッチ {#パッチ}

文字を拡大している時の折り返しがおかしくならないようにするパッチ

```emacs-lisp
;; Patch
;; https://github.com/emacs-lsp/lsp-ui/issues/184#issuecomment-1158057166
(with-eval-after-load 'lsp-ui-sideline
  (defun lsp-ui-sideline--align (&rest lengths)
    "Align sideline string by LENGTHS from the right of the window."
    (cons (+ (apply '+ lengths)
             (if (display-graphic-p) 1 2))
          'width))
  (defun lsp-ui-sideline--compute-height () nil))
```


## keymap-popup の設定 {#keymap-popup-の設定}

```emacs-lisp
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
```


## TSX のインデント調整 {#tsx-のインデント調整}

tab 押下時は web-mode-code-indent-offset 等の設定で動いていたが
indent-region ではそれと違う値(4)でインデントされていて
indent-region を使えずにいた

<https://github.com/emacs-lsp/lsp-mode/issues/2915#issuecomment-855156802>

を参考に
lsp--formatting-indent-aliat に web-mode と tsx-ts-mode の設定を追加することで
良い感じにインデントできるように調整している

```emacs-lisp
(with-eval-after-load 'lsp-mode
  (add-to-list 'lsp--formatting-indent-alist `(web-mode . web-mode-code-indent-offset))
  (add-to-list 'lsp--formatting-indent-alist `(tsx-ts-mode . typescript-ts-mode-indent-offset))
  (add-to-list 'lsp-file-watch-ignored-directories "tmp")
  (add-to-list 'lsp-file-watch-ignored-directories "[/\\\\]vendor\\'")
  (add-to-list 'lsp-file-watch-ignored-directories "hello-friend-ng")
  (add-to-list 'lsp-file-watch-ignored-directories "ox-hugo"))
```

+++
title = "origami"
draft = false
+++

## 概要 {#概要}

[origami](https://github.com/elp-revive/origami.el) はコードの折り畳み機能を提供するやつ。
メジャーな言語は大体サポートしている感じ。
大きいファイルを見る時に便利。


## インストール {#インストール}

el-get 公式にはレシピがないので自前でレシピを用意している。

```emacs-lisp
(:name origami
       :website "https://github.com/elp-revive/origami.el"
       :description "A text folding minor mode for Emacs."
       :type github
       :pkgname "elp-revive/origami.el"
       :depends (s dash))
```

そしてそれを使ってインストール

```emacs-lisp
(el-get-bundle origami)
```


## キーバインド {#キーバインド}

origami-mode-map では以下のように動くように設定している。

| Key               | 効果                                     |
|-------------------|----------------------------------------|
| &lt;backtab&gt;   | 再帰的に折り畳んだり開いたりするやつ。org-mode の fold と似た感じ |
| M-&lt;backtab&gt; | そのノードだけ表示する                   |

```emacs-lisp
(with-eval-after-load 'origami
  (define-key origami-mode-map (kbd "<backtab>") 'origami-recursively-toggle-node)
  (define-key origami-mode-map (kbd "M-<backtab>") 'origami-show-only-node))
```

ただこれだけだと多分足りないので keymap-popup で色々定義している。

```emacs-lisp
(my/keymap-popup-define kp/origami
  :description "Origami"
  :group "Node"
  "o" ("Open"             origami-open-node)
  "c" ("Close"            origami-close-node)
  "s" ("Show"             origami-show-node)
  "t" ("Toggle"           origami-toggle-node)
  "S" ("Foward toggle"    origami-forward-toggle-node)
  "r" ("Recursive toggle" origami-recursively-toggle-node)

  :group "All"
  "O" ("Open"   origami-open-all-nodes)
  "C" ("Close"  origami-close-all-nodes)
  "T" ("Toggle" origami-toggle-all-nodes)

  :group "Move"
  "n" ("Next"     origami-next-fold)
  "p" ("Previous" origami-previous-fold)

  :group "Undo/Redo"
  "/" ("Undo"  origami-undo)
  "z" ("Redo"  origami-redo)
  "X" ("Reset" origami-reset))
```

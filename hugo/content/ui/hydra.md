+++
title = "hydra"
draft = false
+++

## 概要 {#概要}

[Hydra](https://github.com/abo-abo/hydra) は Emacs の貴重なキーバインドを節約できる便利なパッケージ。

自分で定義した各 Hydra コマンドを実行すると
それに紐付くサブコマンドとそれらのキーバインド一覧を表示させることができるというやつ。


## lexical-bindings {#lexical-bindings}

これがある方が良さそうなので

```emacs-lisp
;;; 81-hydra.el --- Hydra Configuration -*- lexical-binding: t; -*-
```


## インストール {#インストール}

Hydra 本体と関連パッケージをここでインスコしている


### Hydra 本体のインストール {#hydra-本体のインストール}

Hydra 本体は el-get で普通に入れている

```emacs-lisp
(el-get-bundle hydra)
```


### hydra-posframe のインストール {#hydra-posframe-のインストール}

Hydra は通常だと minibuffer あたりに表示されるけど
画面の真ん中に表示される方が視線移動が少なくて便利なので
hydra-posframe を使って画面中央に表示されるようにしている。

インストールは el-get でやっているが recipe がないのでまずそれを用意。

```emacs-lisp
(:name hydra-posframe
       :description "a hydra extension which shows hydra hints on posframe."
       :type github
       :pkgname "Ladicle/hydra-posframe")
```

そして `el-get-bundle` でインストール

```emacs-lisp
(el-get-bundle hydra-posframe)
```

そして Emacs の初期化処理が完了したタイミングで
それが使われるように after-init-hook で hydra-posframe を有効化している

```emacs-lisp
(add-hook 'after-init-hook 'hydra-posframe-enable)
```


### major-mode-hydra のインストール {#major-mode-hydra-のインストール}

自分以外で使っている人を見たことはないけど
麦汁さんは [major-mode-hydra](https://github.com/jerrypnz/major-mode-hydra.el) というものを利用している。

これは major mode 用に簡単に Hydra の設定ができるというやつ。
なので emacs-lisp-mode 用の Hydra とか
js2-mode 用の Hydra などを定義できて便利。

どちらの場合も `M-x major-mode-hydra` で起動するので迷わないで済むのも良い。

内部では同じリポジトリにある pretty-hydra というのを利用していて
そいつが UI の定義をせずともそれなりの感じに Hydra のメニューを構築してくれるようになっている。
これもズボラな麦汁さんは気に入っている。
導入していても表示にこだわりたい場合は直接 `defhydra` したらいいだけだしね。

ってことでそれを el-get を使って GitHub からインストールしている。

```emacs-lisp
(el-get-bundle major-mode-hydra.el)
```

また pretty-hydra の表示フォーマットを変えるために
`pretty-hydra-default-title-body-format-spec` を使うようにしている

```emacs-lisp
(setopt pretty-hydra-default-title-body-format-spec "%s\n%s")
```

なおレシピは自前で用意している

```emacs-lisp
(:name major-mode-hydra.el
       :website "https://github.com/jerrypnz/major-mode-hydra.el"
       :description "this package offers an alternative way to manage your major mode specific key bindings."
       :type github
       :pkgname "jerrypnz/major-mode-hydra.el")
```

また major-mode-hydra の定義用に snippet も用意している

```emacs-lisp
# -*- mode: snippet -*-
# name: define-major-mode-hydra
# key: defhydram
# --

(with-eval-after-load 'major-mode-hydra
  (major-mode-hydra-define $1-mode (:separator "-" :quit-key "q" :title $1-mode)
  ("${2:type}"
   (("${3:key}" ${4:command} "${5:name}")))))
```

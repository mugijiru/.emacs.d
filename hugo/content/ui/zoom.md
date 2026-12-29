+++
title = "zoom"
draft = false
+++

## 概要 {#概要}

[zoom](https://github.com/cyrus-and/zoom) はフォーカスが当たっている Window が大きく表示されるようにするやつ。
最近流行りのビデオチャットツールではない。

どこにフォーカスが当たっているかわかりやすくなるし、
狭い画面でも見たい部分を広げて表示できるので便利。


## インストール/設定 {#インストール-設定}

straight.el を使ってインストールしている

```emacs-lisp
(straight-use-package 'zoom)
```

設定は最低限で

起動時は無効
: あまり有効にしないことの方が多いので

比率を黄金比に変更
: この方が使いやすいっぽい。

という設定をしている。

```emacs-lisp
(setopt 'zoom-mode t)
(setopt 'zoom-size '(0.618 . 0.618))
```

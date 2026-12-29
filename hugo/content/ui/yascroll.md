+++
title = "yascroll"
draft = false
+++

## 概要 {#概要}

[yascroll](https://github.com/emacsorphanage/yascroll) は標準のスクロールバーとは異なるスクロールバーを表示するやつ。

デフォルトだと右側の fringe 領域に表示するのであまり邪魔にならないし
表示領域を必要以上に狭めないので気に入っている。

最初に作られたっぽい記事は
[主張しないスクロールバーモード、yascroll.elをリリースしました - Functional Emacser](https://m2ym.hatenadiary.org/entry/20110401/1301617991)
にある。
タイトル通り、あまり主張しない感じで良い。


## インストール {#インストール}

straight.el でインストールしている

```emacs-lisp
(straight-use-package 'yascroll)
```


## 設定 {#設定}

まず標準のスクロールバーを非表示にしている。
どちらも有効だと二重表示になるので

```emacs-lisp
(setopt scroll-bar-mode nil)
```

そして全体で `yascroll-bar-mode` が有効になるよう調整。

```emacs-lisp
(setopt global-yascroll-bar-mode t)
```

またスクロールが発生する時は常に表示されていて欲しいので
delay_to_hide は nil に設定している

```emacs-lisp
(setopt yascroll:delay-to-hide nil)
```

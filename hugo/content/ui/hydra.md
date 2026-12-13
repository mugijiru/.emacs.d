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

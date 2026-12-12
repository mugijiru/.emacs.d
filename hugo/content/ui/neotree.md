+++
title = "Neotree"
tags = ["replacement"]
draft = false
+++

## 概要 {#概要}

[Neotree](https://github.com/jaypei/emacs-neotree) は Emacs でフォルダのツリー表示ができるやつ。
メンテは活発じゃないようなので、その内乗り換えたい。


## レシピ {#レシピ}

Neotree でメンテされているのは dev ブランチだけど
el-get の公式のレシピでは master ブランチを見ているので
自前で recipe を用意してそれを使っている。

```emacs-lisp
(:name emacs-neotree-dev
       :website "https://github.com/jaypei/emacs-neotree"
       :description "An Emacs tree plugin like NerdTree for Vim."
       :type github
       :branch "dev"
       :pkgname "jaypei/emacs-neotree")
```


## インストール {#インストール}

上に書いたレシピを使ってインストールしている。

```emacs-lisp
(el-get-bundle emacs-neotree-dev)
```


## 使わなくなったコード {#使わなくなったコード}

元々設定していたが、
counsel-projectile を使ってると
projectile-switch-project-action を設定していても反映されず
意味がないのに気付いたので使わなくなった

<https://github.com/mugijiru/.emacs.d/pull/183/files#r541843206>

```emacs-lisp
(setq projectile-switch-project-action 'neotree-projectile-action)
```


## テーマの設定 {#テーマの設定}

GUI で起動している時はアイコン表示し
そうでない場合は ▾ とかで表示する

```emacs-lisp
(setq neo-theme (if (display-graphic-p) 'icons 'arrow))
```

のだけど、
実際に今使ってるやつだともっとグラフィカルな表示なので
all-the-icons の設定で上書きしている気がするので要確認


## major-mode-hydra {#major-mode-hydra}

いちいちキーバインドを覚えてられないので
keymap-popup を使って主要なキーバインドを使えるようにしている。

とはいえ、この文書を書く前日ぐらいに設定しているのでまだ使い慣れてないというか、ほとんど使えてない。

```emacs-lisp
(my/keymap-popup-define kp/neotree-mode
  :description "Neotree"
  :group "Navigation"
  "u" ("Up"   neotree-select-up-node)
  "g" ("Refresh" neotree-refresh)
  "Q" ("Hide" neotree-hide)

  :group "File"
  "a" ("Ace"    neo-open-file-ace-window)
  "N" ("Create" neotree-create-node)
  "R" ("Rename" neotree-rename-node)
  "C" ("Copy"   neotree-copy-node)
  "D" ("Delete" neotree-delete-node)
  "SPC" ("Look" neotree-quick-look)
  ;; "d" ("Dired" neo-open-dired
  ;; "O" ("Recursive" neo-open-dir-recursive

  :group "Toggle"
  "z" ((kp/toggle-description
        "Size"
        (lambda ()
          (interactive)
          (not (neo-window--minimize-p))))
       neotree-stretch-toggle)
  "H" ((kp/toggle-description
        "Hidden file"
        (lambda ()
          (interactive)
          neo-buffer--show-hidden-file-p))
       neotree-hidden-file-toggle))
```


### キーバインド {#キーバインド}


#### ナビゲーション {#ナビゲーション}

| Key | 効果        |
|-----|-----------|
| u   | 上のノードに移動 |
| g   | 再描画      |
| Q   | Neotree を隠す |


#### ファイル操作 {#ファイル操作}

| Key | 効果                                     |
|-----|----------------------------------------|
| a   | ファイルを開く。その際に ace-window で開く window を指定する |
| N   | 新しいノードを作る                       |
| R   | ノードの名前を変える                     |
| C   | ノードのコピー                           |
| D   | ノードの削除                             |
| SPC | クイックルック                           |


#### Toggle {#toggle}

| Key | 効果                      |
|-----|-------------------------|
| z   | Neotree のサイズを大きくしたり小さくしたり |
| h   | 隠しファイルを表示したり隠したり |

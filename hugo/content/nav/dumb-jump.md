+++
title = "dumb-jump"
draft = false
+++

## 概要 {#概要}

[dumb-jump](https://github.com/jacktasia/dumb-jump) は関数とかの定義されてる場所にお手軽にジャンプできるようにするパッケージ。
めっちゃ色々な言語をサポートしている。


## インストール {#インストール}

いつも通り el-get でインストールしている。

```emacs-lisp
(el-get-bundle dumb-jump)
```


## 設定 {#設定}


### デフォルトプロジェクトの変更 {#デフォルトプロジェクトの変更}

デフォルトだと `~/` がデフォルトプロジェクトらしいが
そんなに上の階層から調べられてもしょうがない気がするので
ソースコードを置いているフォルダを指定している。

```emacs-lisp
(setq dumb-jump-default-project "~/projects")
```


### 複数マッチした時に使う絞り込み {#複数マッチした時に使う絞り込み}

最近はできるだけ ivy を使うようにしているので
dumb-jump でも ivy を使うように指定している。

```emacs-lisp
(setq dumb-jump-selector 'ivy)
```


## キーバインド {#キーバインド}

README に書いている hydra の設定をほぼパクってるけど
keymap-popup を使ってキーを定義している

```emacs-lisp
(my/keymap-popup-define kp/dumb-jump
  :description "Dumb Jump"
  :group "Go"
  "j" ("Jump"         dumb-jump-go)
  "o" ("Other window" dumb-jump-go-other-window)

  :group "External"
  "e" ("Go external"              dumb-jump-go-prefer-external)
  "x" ("Go external other window" dumb-jump-go-prefer-external-other-window)

  :group "Lock"
  "l" ("Quick look" dumb-jump-quick-look)

  :group "Other"
  "b" ("Back" dumb-jump-back))
```

| Key | 効果                                        |
|-----|-------------------------------------------|
| j   | 定義場所にジャンプ                          |
| o   | 定義場所を別 window で開く                  |
| e   | 定義場所にジャンプ。ただし同じファイルより外部ファイルとのマッチを優先 |
| x   | 定義場所を別 window で開く。ただし同じファイルより外部ファイルとのマッチを優先 |
| l   | クイックルック。定義をツールチップ表示する  |
| b   | 最後にジャンプされた場所に戻る。今は既に obsolute 扱い |

+++
title = "avy"
draft = false
+++

## 概要 {#概要}

[avy](https://github.com/abo-abo/avy) は好きな文字とか単語など、表示されてる場所にさくっとジャンプするためのパッケージ。
Vimium の f とかに似てる。


## インストール {#インストール}

el-get で普通にインストールしている。
そして明示的に require しないとうまく動かなくなったので仕方なく require している。

```emacs-lisp
(el-get-bundle avy)
(require 'avy)
```


## 設定 {#設定}

文字の上に重なると元の文字列がよくわからなくなるので、
移動先の文字の前に表示するようにしている

```emacs-lisp
(setq avy-style 'pre)
```


## キーバインド {#キーバインド}

グローバルなキーバインドを汚染したくなかったので
ひとまず keymap-popup を定義している。

```emacs-lisp
(my/keymap-popup-define kp/avy
  :description "Avy"
  :group "Char"
  "c" ("Char"       avy-goto-char)
  "C" ("Char 2"     avy-goto-char-2)
  "x" ("Char Timer" avy-goto-char-timer)

  :group "Word"
  "w" ("Word"   avy-goto-word-1)
  "W" ("Word 0" avy-goto-word-0)

  :group "Line"
  "l" ("Line" avy-goto-line)

  :group "Other"
  "r" ("Resume" avy-resume))
```

| Key | 効果            |
|-----|---------------|
| c   | 1文字からの絞り込み |
| C   | 2文字から絞り込み |
| x   | 任意の文字列からの絞り込み |
| w   | 1文字絞り込んで単語先頭に移動 |
| W   | 絞り込みなしの単語移動 |
| l   | 列移動          |
| r   | 繰り返し同じコマンドを実行 |

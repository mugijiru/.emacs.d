+++
title = "whisper"
draft = false
+++

## 概要 {#概要}

[whisper.el](https://github.com/natrys/whisper.el) は Emacs から whisper を利用して音声入力するためのツール。
LLMに対しては自然言語で指示するので相性が良い。


## インストール {#インストール}

el-get のレシピは自前で用意している。

```emacs-lisp
( :name whisper
  :website "https://github.com/natrys/whisper.el"
  :description "Speech-to-Text interface for Emacs using OpenAI's Whisper model"
  :type github
  :pkgname "natrys/whisper.el"
  :minimum-emacs-version "27.1"
  :branch "master")
```

そして `el-get-bundle` でインストールしている

```emacs-lisp
(el-get-bundle whisper)
```


## 設定 {#設定}


### 自前の whisper.cpp を利用 {#自前の-whisper-dot-cpp-を利用}

whisper.el はそれ自身で whisper をダウンロードしてくれるが
私は自分で whisper.cpp をインストールしているのでそれを利用するように設定している。

具体的には `whisper-command` という関数を上書きすることで自分でインストールした whisper が利用されるようにした上で、
`whisper-install-whispercpp` を `nil` にすることで、whisper.el が自動で whisper.cpp をインストールしないようにしている。

```emacs-lisp
(defun my/whisper-command (input-file)
  (list "/usr/bin/whisper-cli"
        "--threads" (number-to-string whisper-use-threads)
        "--language" whisper-language
        "--model"
        (expand-file-name
         (format "ggml-%s.bin" whisper-model)
         "~/.local/share/whisper/")
        "--print-progress"
        "--no-timestamps"
        "--file" input-file))

(advice-add 'whisper-command :override #'my/whisper-command)

(setopt whisper-install-whispercpp nil)
```


### その他の設定 {#その他の設定}

他は以下の設定をしている。ここの変数が上の `my/whisper-command` でも利用される。

-   日本語利用
-   モデルは large-v3-turbo を利用
-   スレッド数は 8 に設定
-   入力後のカーソル位置は末尾に移動するように設定

<!--listend-->

```emacs-lisp
(setopt whisper-language "ja")
(setopt whisper-model "large-v3-turbo")
(setopt whisper-use-threads 8)
(setopt whisper-return-cursor 'end)
```

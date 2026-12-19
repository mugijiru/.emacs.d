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

そして `el-get-bundle` でインストールしている。
また、内部で定義されている関数を触ってるのですぐ require もしている。

```emacs-lisp
(el-get-bundle whisper)
(require 'whisper)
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


### 音声入力自動停止 {#音声入力自動停止}

入力が完了した後にそれを停止するコマンドを送信するのが面倒だったので
黙ってから2秒経過したら自動で止まるようにするための関数を用意している

```emacs-lisp
(defun my/whisper-record-command (orig-fun output-file)
  "Use SoX for microphone recording with automatic silence detection."
  (if whisper--ffmpeg-input-file
      (funcall orig-fun output-file)
    (list "env" "AUDIODRIVER=pulseaudio"
          "/usr/bin/rec" "-q"
          "-r" "16000"
          "-c" "1"
          "-b" "16"
          output-file
          "silence" "-l"
          "1" "0.05" "0.3%"
          "1" "2.0" "0.5%")))
```

これを内部関数の `whisper--record-command` の arround advice に設定している。

```emacs-lisp
(advice-add 'whisper--record-command :around #'my/whisper-record-command)
```


### Wake word による起動 {#wake-word-による起動}

"Hey emacs" と呼ぶことで入力待機状態になるように設定している。

まずは今 whisper が作業中かどうかを判定する関数

```emacs-lisp
(defun my/whisper-busy-p ()
  (or (process-live-p whisper--recording-process)
      (process-live-p whisper--transcribing-process)))
```

次にそれを利用して二重起動しないようにする起動関数の用意。
これは外部プロセスから emacsclient 経由で呼び出す想定。

```emacs-lisp
(defun my/whisper-wake ()
  (unless (my/whisper-busy-p)
    (with-current-buffer (window-buffer (selected-window))
      (whisper-run))
    t))
```

そして openWakeWord を使った listener process を格納する変数を用意。

```emacs-lisp
(defvar my/whisper-listener-process nil)
```

そして openWakeWord のプロセスを動かすためのコマンドを定義

```emacs-lisp
(defun my/whisper-listener-start ()
  (interactive)
  (unless (process-live-p my/whisper-listener-process)
    (let ((default-directory
           (expand-file-name "~/.local/share/openwakeword/")))
      (setq my/whisper-listener-process
            (make-process
             :name "whisper-listener"
             :buffer "*whisper-listener*"
             :command (list
                       (expand-file-name ".venv/bin/python")
                       "listener.py")
             :connection-type 'pipe
             :noquery t))
      (message "Whisper listener started."))))
```

Emacs を終了する時はそのプロセスを止めたいので止めるための関数も用意

```emacs-lisp
(defun my/whisper-listener-stop ()
  (interactive)
  (when (process-live-p my/whisper-listener-process)
    (delete-process my/whisper-listener-process))
  (setq my/whisper-listener-process nil)
  (message "Whisper listener stopped."))
```

更に toggle 操作するためのコマンドも用意している。
これは [toggle 用の keymap-popup]({{< relref "keymap-popup#toggle-switches" >}}) から呼び出すように設定している

```emacs-lisp
(defun my/toggle-whisper-listener ()
  (interactive)
  (if (process-live-p my/whisper-listener-process)
      (my/whisper-listener-stop)
    (my/whisper-listener-start)))
```

そして start, stop の両コマンドをそれぞれ startup hook と kill hook に設定している

```emacs-lisp
(add-hook 'emacs-startup-hook #'my/whisper-listener-start)
(add-hook 'kill-emacs-hook #'my/whisper-listener-stop)
```

listener process については今度どこかに書くね……

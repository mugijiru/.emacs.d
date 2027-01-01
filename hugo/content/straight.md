+++
title = "straight.el"
draft = false
+++

## 概要 {#概要}

[straight.el](https://github.com/radian-software/straight.el) は Emacs のパッケージマネージャの1つでロック機構が特徴のやつ、だったはず。
少なくとも僕はそれを目当てに導入しようとしている。


## Bootstrap {#bootstrap}

とりあえず bootstrap のコードを入れている。
unless のコードがちょっとこわいから今度適当に手を入れるか。

```emacs-lisp
;; -*- lexical-binding: t; -*-

(defvar bootstrap-version)
(let ((bootstrap-file
       (expand-file-name
        "straight/repos/straight.el/bootstrap.el"
        (or (bound-and-true-p straight-base-dir)
            user-emacs-directory)))
      (bootstrap-version 7))
  (unless (file-exists-p bootstrap-file)
    (with-current-buffer
        (url-retrieve-synchronously
         "https://raw.githubusercontent.com/radian-software/straight.el/develop/install.el"
         'silent 'inhibit-cookies)
      (goto-char (point-max))
      (eval-print-last-sexp)))
  (load bootstrap-file nil 'nomessage))
```

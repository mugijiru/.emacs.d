+++
title = "keymap-popup"
draft = false
+++

## 概要 {#概要}

[keymap-popup](https://github.com/emacsmirror/keymap-popup/tree/master) は keymap を定義して popup 表示するやつ。
Hydra みたいなもんだね。
ELPA にも登録されている


## インストール {#インストール}

ELPA にもあるけど el-get-lock で扱いやすいので emacsmirror からインストールしている。
そのために recipe も書いた。

```emacs-lisp
( :name keymap-popup
  :website "https://github.com/emacsmirror/keymap-popup"
  :description "A macro that defines a keymap with embedded descriptions and a popup to display them."
  :type github
  :pkgname "emacsmirror/keymap-popup"
  :branch "master")
```

そしてそれを `el-get-bundle` でインストールしている。

```emacs-lisp
(el-get-bundle keymap-popup)
```


## 表示設定 {#表示設定}

pretty-hydra の使い勝手に近付けたかったので色々やってる。

まず description を title 扱いで header に表示するできるようにごにゃっと。

```emacs-lisp
(with-eval-after-load 'keymap-popup
  (setf
   (alist-get 'mode-line-format
              keymap-popup-buffer-parameters)
   nil
   (alist-get 'header-line-format
              keymap-popup-buffer-parameters)
   '(:eval
     (when-let* ((active (plist-get keymap-popup--session :active))
                 (title (plist-get active :resolved-docstring)))
       (concat " " title)))))
```

そして posframe の border-face を定義

```emacs-lisp
(defface my/keymap-popup-posframe-border-face
  '((t (:background "gray50")))
  "The border color of the posframe."
  :group 'keymap-popup)
```

それを使って keymap-popup を posframe 表示するための関数群を用意している。

```emacs-lisp
(defun my/keymap-popup-posframe-show (buffer)
  (let* ((parent (selected-frame))
         (frame
          (posframe-show
           buffer
           :poshandler 'posframe-poshandler-frame-center
           :border-width 1
           :border-color
           (face-background 'my/keymap-popup-posframe-border-face nil t)
           :respect-header-line t
           :min-width
           (with-current-buffer buffer
             (+ 2 (apply #'max
                         (mapcar #'string-width
                                 (split-string (buffer-string) "\n")))))
           :left-fringe 0
           :right-fringe 0
           :accept-focus nil)))
    (when (frame-live-p frame)
      (redirect-frame-focus frame parent)
      (frame-root-window frame))))

(defun my/keymap-popup-posframe-fit (buffer)
  (when-let* ((window (get-buffer-window buffer t))
              (parent (frame-parent (window-frame window))))
    (with-selected-frame parent
      (my/keymap-popup-posframe-show buffer))))

(defun my/keymap-popup-backend ()
  (if (posframe-workable-p)
      (list :show #'my/keymap-popup-posframe-show
            :fit  #'my/keymap-popup-posframe-fit
            :hide #'posframe-delete-frame)
    (keymap-popup-backend-side-window)))
```

そしてそれを `keymap-popup-backend` に設定している

```emacs-lisp
(setopt keymap-popup-backend #'my/keymap-popup-backend)
```


## その他の独自関数 {#その他の独自関数}


### kp/toggle-description {#kp-toggle-description}

mode の toggle に利用するための関数を用意している。

[:switch](https://github.com/emacsmirror/keymap-popup/blob/master/docs/keymap-popup.org#72-toggles-with-switch) というオプションもあるのだけど
これは単に値を反転させるだけなので mode の切り替えにはあまり向いていない。
というわけで独自関数で対応している

```emacs-lisp
(defun kp/toggle-description (label predicate)
  (lambda ()
    (let ((enabled
           (cond
            ((and (symbolp predicate) (boundp predicate))
             (symbol-value predicate))
            ((functionp predicate)
             (funcall predicate)))))
      (concat label " "
              (if enabled
                  (propertize "[on]" 'face 'success)
                (propertize "[off]" 'face 'shadow))))))
```


### kp/major-mode-popup と関連関数 {#kp-major-mode-popup-と関連関数}

[major-mode-hydra](https://github.com/jerrypnz/major-mode-hydra.el) の機能を置き換えるための関数群。

まず `kp/major-mode-name-for` は指定された mode から
`kp/hoge-mode-popup` のような変数を取得するために定義している。

```emacs-lisp
(defun kp/major-mode-name-for (mode)
  (intern (format "kp/%s-popup" mode)))
```

次に `kp/major-mode-dispatch` は
指定された mode から keymap-popup の定義があるか確認して
あればそれを起動する関数。
この中で上記の関数を利用している。

```emacs-lisp
(defun kp/major-mode-dispatch (mode)
  (let ((keymap (kp/major-mode-name-for mode)))
    (if (fboundp keymap)
        (call-interactively keymap)
      (message "No major mode keymap popup defined for %s" mode))))
```

最後に `kp/major-mode-popup` は
これは上記関数をただ呼ぶだけの interactive 関数。

```emacs-lisp
(defun kp/major-mode-popup ()
  "Show the keymap popup for the current major mode."
  (interactive)
  (kp/major-mode-dispatch major-mode))
```

このあたりはもう少し整理とかした方が良さそう。


## キー設定 {#キー設定}

`keymap-popup-default-popup-key` はデフォルトだと `h` だけど
`h` は何かと使いたいのでとりあえず `?` に置き換えている

```emacs-lisp
(setopt keymap-popup-default-popup-key "?")
```

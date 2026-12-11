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


## 設定 {#設定}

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


## キー設定 {#キー設定}

Hydra で設定している中で最も小さい設定だった text-scale の定義を
keymap-popup に移植した。

```emacs-lisp
(keymap-popup-define kp/text-scale
  :description "Text Scale"
  :group "Scale"
  "+" ("Increase" text-scale-increase)
  "-" ("Decrease" text-scale-decrease)
  "0" ("Reset" (text-scale-set 0)))
```

一旦これに置き換えてみている

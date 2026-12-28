+++
title = "keymap-popup"
draft = false
+++

## 概要 {#概要}

[keymap-popup](https://github.com/emacsmirror/keymap-popup/tree/master) は keymap を定義して popup 表示するやつ。
Hydra みたいなもんだね。
ELPA にも登録されている


## lexical-bidings {#lexical-bidings}

これがある方が良さそうなので

```emacs-lisp
;;; 10-keymap-popup.el --- Keymap Popup Configuration -*- lexical-binding: t; -*-
```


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


## その他の独自関数・マクロ {#その他の独自関数-マクロ}


### my/keymap-popup-define {#my-keymap-popup-define}

オリジナルの `keymap-popup-define` は再評価しても追加したコマンドが動かないので
unbound して再定義するマクロを用意した

```emacs-lisp
(defmacro my/keymap-popup-define (name &rest args)
  (declare (indent 1))
  `(progn
     (makunbound ',name)
     (keymap-popup-define ,name ,@args)))
```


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

major-mode-hydra の機能を置き換えるための関数群。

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

そして各機能向けに keymap-popup でキーバインドを設定していて
他の機能に属さないものはここでまとめてキーバインドを定義している。


### lexical-bindings {#lexical-bindings}

これはキーバインドそのものの定義じゃないけどこれがある方が良さそうなので書いておく

```emacs-lisp
;;; 80-keymap-popup-define.el --- Keymap popup define -*- lexical-binding: t; -*-
```


### el-get {#el-get}

他の機能に属さないものは、と書いたな? ありゃ嘘だ。
el-get の keymap-popup はここで定義してしまっている。
その内 el-get 用の設定ファイルにでも移動したい気がする。

```emacs-lisp
(my/keymap-popup-define kp/el-get
  :description "el-get"
  :group "Install"
  "i" ("Install"    el-get-install)
  "I" ("Re-install" el-get-reinstall)
  "D" ("Uninstall"  el-get-remove)

  :group "Update"
  "s" ("Self Update" el-get-self-update)
  "u" ("Update"      el-get-update)
  "A" ("Update All"  el-get-update-all)
  "r" ("Reload"      el-get-reload)

  :group "Recipe"
  "f" ("Find recipe file"        el-get-find-recipe-file)
  "E" ("Build ELPA recipes"      el-get-elpa-build-local-recipes)
  "W" ("Build EmacsWiki recipes" el-get-emacswiki-build-local-recipes)

  :group "Lock"
  "C" ("Checkout lock" el-get-lock-checkout)
  "U" ("Unlock lock"   el-get-lock-unlock))
```

| Key | 効果                                        |
|-----|-------------------------------------------|
| i   | パッケージの新規インストール。正直このキー叩いた記憶がない |
| I   | パッケージの再インストール                  |
| D   | パッケージの削除                            |
| s   | el-get 自身のアップデート                   |
| u   | 指定パッケージのアップデート                |
| A   | 全パッケージのアップデート                  |
| r   | パッケージの読み直し                        |
| f   | パッケージのインストール用レシピファイルを開く |
| C   | 指定したパッケージを el-get-lock でロックされたバージョンをチェックアウト |
| U   | 指定したパッケージの el-get-lock のロックを解除 |


### Toggle Switches {#toggle-switches}

ここでは ON/OFF を切り替えるような機能のコントロールを行っている。

```emacs-lisp
(my/keymap-popup-define kp/toggle
  :description "Toggle Switches"
  :group "View"
  "z" ((kp/toggle-description "zoom-mode" 'zoom-mode) zoom-mode)
  "Z" ((kp/toggle-description "Fullscreen"
                              (lambda () (memq (frame-parameter nil 'fullscreen)
                                               '(fullscreen fullboth))))
       toggle-frame-fullscreen)
  "e" ((kp/toggle-description "Emojify" 'emojify-mode) emojify-mode)
  "B" ((kp/toggle-description "Blamer" 'blamer-mode) blamer-mode)
  "L" ((kp/toggle-description "Line Number" 'display-line-numbers-mode) display-line-numbers-mode)
  "l" ((kp/toggle-description "Fold long line" (lambda () (not truncate-lines))) toggle-truncate-lines)
  "M" ((kp/toggle-description "Minimap" 'minimap-mode) minimap-mode)

  :group "Mode Line"
  "w" ((kp/toggle-description "Which func" 'which-function-mode) which-function-mode)
  "b" ((kp/toggle-description "Battery" 'display-battery-mode) display-battery-mode)

  :group "Behavior"
  ;; "S" ("Notify Slack" :switch my/notify-slack-toggle)
  "v" ((kp/toggle-description "Readonly" 'view-mode) my/toggle-view-mode)
  "f" ((kp/toggle-description "Flycheck" 'flycheck-mode) flycheck-mode)
  ;; "A" ("Auto fix"     :switch auto-fix-mode)
  "C" ((kp/toggle-description "Copilot" 'copilot-mode) copilot-mode)
  "H" ((kp/toggle-description "Handsfree"
                              (lambda () (process-live-p my/whisper-listener-process)))
       my/toggle-whisper-listener)
  "^" ((kp/toggle-description "Subword" 'subword-mode) subword-mode)
  "(" ((kp/toggle-description "strict parens" 'smartparens-strict-mode) smartparens-strict-mode)
  "E" ((kp/toggle-description "Debug on error" 'debug-on-error) toggle-debug-on-error))
```

| Key | 効果                                                                                   |
|-----|--------------------------------------------------------------------------------------|
| z   | [zoom-mode]({{< relref "zoom" >}}) のON/OFF切替。狭いディスプレイの時は ON にするが、大きいディスプレイだと OFF にしている |
| Z   | フルスクリーンの切替。狭いディスプレイの時は ON にするが、大きいディスプレイだと OFF にしている |
| e   | 常に絵文字に変換されると厳しい時があるので toggle できるようにしている                 |
| B   | コード横にそのコードのコミットメッセージを表示するやつを toggle できるようにしている   |
| L   | 行番号表示の切替。邪魔になる時もあるので ON/OFF 切り替えている                         |
| M   | minimap の表示切替。普段使ってないから存在忘れるな〜                                   |
| T   | Treemacs の表示切替。たまには使おうかなって                                            |
| N   | [Neotree]({{< relref "neotree" >}}) の表示切替。普段は邪魔なので OFF にしている        |
| w   | 関数名の表示が邪魔になることもありそうなので toggle できるようにしている               |
| b   | バッテリー表示モードの切替。OFF にしたことないな……                                     |
| S   | Slack 通知の切替。org-clock-in とかのタイミングで Slack に通知を飛ばしているが切る時もある |
| v   | view-mode にしたり戻したり。コードを眺めたい時などに ON にする                         |
| f   | flycheck-mode の切替。たまに何かの原因でとても重くなる時があるので切れるようにしている |
| A   | 保存時の自動補正するモードの切替。なんだけどこれ使ってないから消すかその内に。         |
| C   | copilot-mode の切替。基本は ON だけど邪魔になる時があるので                            |
| ^   | 単語区切の切替。特に切り替えたことはない気がする                                       |
| (   | smartparens-strict-mode の切替。strict-mode だと面倒な時があるので。特に JS/TS で。    |
| E   | エラー時のデバッグモードの切替。設定を弄ってる時はバックトレースある方が嬉しいよね     |


### Sub Tools {#sub-tools}

最初に起動した keymap-popup からは外してるけど、そこそこ使うコマンド群を適当に詰めてるやつ。

```emacs-lisp
(my/keymap-popup-define kp/subtools
  :description "Sub tools"
  :group "Describe"
  "b" ("Keybind"    counsel-descbinds)
  "f" ("Function"   counsel-describe-function)
  "v" ("Variable"   counsel-describe-variable)
  "m" ("Minor mode" describe-minor-mode)

  :group "Other"
  "@" ("List icons" kp/all-the-icons-popup)
  "w" ("Which key"  which-key-show-top-level)
  "P" ("Get path"   my/copy-file-path)
  "d" ("Docker"     docker))
```

| Key | 効果                         |
|-----|----------------------------|
| b   | キーバインドを調べる         |
| f   | Emacs Lisp の関数を調べる    |
| v   | Emacs Lisp の変数を調べる    |
| m   | minor-mode を調べる          |
| @   | All the icons の Hydra を起動 |
| w   | トップレベルのキーバインドを表示する |
| P   | 現在のバッファの path をクリップボードにコピーする |
| d   | docker.el の起動             |


### Text Scale {#text-scale}

文字サイズの切替用。たまに字を大きくしたりしたいので。

```emacs-lisp
(my/keymap-popup-define kp/text-scale
  :description "Text Scale"
  :group "Scale"
  "+" ("Increase" text-scale-increase :stay-open t)
  "-" ("Decrease" text-scale-decrease :stay-open t)
  "0" ("Adjust"   text-scale-adjust   :stay-open t))
```

| Key | 効果        |
|-----|-----------|
| +   | 文字サイズを大きくする |
| -   | 文字サイズを小さくする |
| 0   | 文字サイズを元に戻す |


### tab-bar-mode {#tab-bar-mode}

まだ利用してないけど今後利用するつもりで tab-bar-mode 用にも定義している

```emacs-lisp
(my/keymap-popup-define kp/tab-bar
  :description "Tab Bar"
  :group "Tab"
  "n" ("New Tab" tab-bar-new-tab)
  "r" ("Rename Tab" tab-bar-rename-tab)
  "k" ("Close Tab" tab-bar-close-tab)
  "m" ("Move to New Window" tab-bar-move-tab-to)
  "s" ("Next Tab" tab-bar-switch-to-next-tab)
  "S" ("Prev Tab" tab-bar-switch-to-prev-tab))
```


### Main {#main}

よく使うコマンドをまとめたやつ。
[key-chord]({{< relref "key-chord" >}}) を使って `jk` 同時押しで起動できるようにしている。

```emacs-lisp
(my/keymap-popup-define kp/usefull-commands
  :description "Usefull commands"
  :group "File"
  "p" ("Projectile" kp/projectile-popup)
  "f" ("Find File"  counsel-find-file)
  "d" ("Find Dir"   counsel-find-dir)
  "r" ("Recentf"    counsel-recentf)
  "L" ("Locate"     counsel-locate)

  :group "Edit"
  "a" ("Align Regexp" align-regexp)
  "[" ("Origami"      kp/origami-popup)
  ";" ("Comment"      comment-dwim)
  "h" ("Whisper"      whisper-run)

  :group "Code"
  "G" ("Grep"      counsel-projectile-rg)
  "j" ("Dumb jump" kp/dumb-jump-popup)
  "g" ("Avy"       kp/avy-popup)
  "l" ("LSP"       kp/lsp-popup)
  "i" ("imenu"     counsel-imenu)
  "y" ("Yasnippet" kp/yasnippet-popup)
  "B" ("Browse"    browse-at-remote)
  "C" ("Bramer"    blamer-show-posframe-commit-info)
  "m" ("Magit"     magit-status)

  :group "View"
  "D" ("Only This Win"  delete-other-windows)
  "W" ("Window Control" kp/window-control)
  "+" ("Text Scale"     kp/text-scale-popup)
  "w" ("Swap Window"    ace-swap-window)

  :group "Tool"
  "SPC" ("Hydra(Major)"  kp/major-mode-popup)
  "H" ("Hydra(Project)"  my/project-keymap-popup)
  "s" ("Toggle switches" kp/toggle-popup)
  "c" ("Capture"         counsel-org-capture)
  "A" ("AI"              kp/ai-popup)
  "o" ("Org"             kp/global-org-popup)
  "e" ("el-get"          kp/el-get-popup)
  "k" ("Kibela"          kp/kibela-popup)
  "/" ("Google"          kp/google-popup)
  "t" ("Sub Tools"       kp/subtools-popup))
```

| Key | 効果                                                                       |
|-----|--------------------------------------------------------------------------|
| p   | [projectile]({{< relref "projectile" >}}) 用の keymap-popup 起動           |
| f   | counsel でファイルを開く                                                   |
| d   | counsel でフォルダ開く                                                     |
| r   | counsel で最近使ったファイルを開く                                         |
| l   | counsel で locate する。Mac だと mdfind だけど                             |
| a   | 正規表現に基いて整形                                                       |
| ;   | コメント挿入。 M-; を使ってるから要らないかも                              |
| G   | projectile 内の検索。関係ないのがかかる時もあるので調整必要                |
| j   | [dumb-jump]({{< relref "dumb-jump" >}}) 用の keymap-popup 起動             |
| g   | 画面上の好きな位置にジャンプする [avy]({{< relref "avy" >}}) の起動        |
| i   | counsel-imenu 起動。使ってない気がする                                     |
| y   | [yasnippet]({{< relref "yasnippet" >}}) 用の keymap-popup 起動             |
| B   | [browse-at-remote]({{< relref "browse-at-remote" >}}) で GitHub などのコード位置を開く |
| m   | [magit]({{< relref "magit" >}}) を起動                                     |
| D   | 他の Window を消す                                                         |
| W   | フレームサイズや位置を弄るための keymap-popup を起動。ほぼ使ってない       |
| +   | 文字サイズ変更用の keymap-popup の起動                                     |
| w   | Window の入替                                                              |
| SPC | Major mode 用の keymap-popup の起動                                        |
| h   | プロジェクト固有の keymap-popup があればそれを起動する                     |
| s   | ON/OFF 切り替えの keymap-popup を起動する                                  |
| c   | counsel-org-capture を呼び出す                                             |
| A   | Copilot Chat 用の keymap-popup を起動する                                  |
| o   | org-mode 用の keymap-popup を起動する                                      |
| e   | el-get 用の keymap-popup を起動する                                        |
| t   | それなりに使うコマンドを詰めた keymap-popup を起動する                     |


### selecting {#selecting}

テキストを選択している時に使うための keymap-popup を定義している

今のところ org-mode 専用の物と、それ以外の major-mode で使うための物を用意している。
org-mode 専用のやつは後者のやつに decoration 用のコマンドを追加しているだけである

```emacs-lisp
(my/keymap-popup-define kp/selecting
  :description "Selecting"
  :group "Operation"
  "x" ("Cut"          kill-region)
  "w" ("Copy"         kill-ring-save)
  "a" ("Align Regexp" align-regexp)
  "s" ("Google"       google-this-region)
  "t" ("EN => JP"     google-translate-at-point)
  "T" ("JP => EN"     google-translate-at-point-reverse)

  :group "Other"
  ";"   ("Usefull commands" kp/usefull-commands-popup)
  "SPC" ("Major mode"       kp/major-mode-popup)
  "P"   ("Projectile"       kp/projectile-popup)

  :group ("Decoration" :if (lambda () (or (eq major-mode 'org-mode)
                                          (eq major-mode 'org-journal-mode))))
  "*" ("Bold"           (lambda () (org-emphasize ?*)))
  "/" ("Italic"         (lambda () (org-emphasize ?/)))
  "~" ("Code"           (lambda () (org-emphasize ?~)))
  "_" ("Underline"      (lambda () (org-emphasize ?_)))
  "=" ("Highlight"      (lambda () (org-emphasize ?=)))
  "+" ("Strike-through" (lambda () (org-emphasize ?+)))
  "z" ("Remove"         (lambda () (org-emphasize ?\s))))
```

そして選択範囲があるかないかでこれを起動するかどうかを判断して切り替えるコマンドを用意している

```emacs-lisp
(defun my/context-keymap-popup ()
  (interactive)
  (if (use-region-p)
      (kp/selecting-popup)
    (kp/usefull-commands-popup)))
```

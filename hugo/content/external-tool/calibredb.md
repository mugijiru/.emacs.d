+++
title = "calibredb"
draft = false
+++

## 概要 {#概要}

[calibredb.el](https://github.com/chenyanming/calibredb.el) は電子書籍管理ツール [Calibre](https://calibre-ebook.com/) のデータを Emacs から弄ったりするためのパッケージ。
同じことは Calibre からもできるんだけど
やっぱり Emacs のインターフェースがある方が便利だよねってことで導入した。
[org-ref もサポートしているみたい](https://github.com/chenyanming/calibredb.el#configure-to-support-org-ref) だしね


## インストール {#インストール}

el-get 本体にはレシピがないので自前で用意。

```emacs-lisp
(:name calibredb
       :website "Yet another calibre client for emacs."
       :description "Fix current buffer automatically"
       :type github
       :branch "master"
       :depends (esxml)
       :pkgname "chenyanming/calibredb.el")
```

そしてそれを `el-get-bundle` で入れている。

```emacs-lisp
(el-get-bundle calibredb)
```


## 設定 {#設定}

まず Calibre のライブラリのパスを指定している。

```emacs-lisp
(custom-set-variables
 '(calibredb-root-dir "~/calibre-library"))
```

また nerd-icons 対応になったのでその設定も加えている

```emacs-lisp
(setopt calibredb-format-nerd-icons t)
```


## キーバインド {#キーバインド}

デフォルトで transient を用いたキーバインドが定義されているけど
自分は keymap-popup が好きなのでそれを使って
少しだけ calibredb のコマンドを叩けるようにしている

```emacs-lisp
(my/keymap-popup-define kp/calibredb-filter
  :description "CalibreDB Filter"
  :group "by"
  "t" ("Tag"             calibredb-filter-by-tag)
  "a" ("Author"          calibredb-filter-by-author-sort)
  "f" ("Format"          calibredb-filter-by-book-format)
  "d" ("Updated at"      calibredb-filter-by-last_modified)
  "v" ("Virtual Library" calibredb-virtual-library-list)
  "l" ("Library"         calibredb-library-list)

  :group "Other"
  "R" ("Reset"         calibredb-search-clear-filter))

(my/keymap-popup-define kp/calibredb-sort
  :description "CalibreDB Sort"
  :group "by"
  "i" ("Id"        calibredb-sort-by-id)
  "t" ("Title"     calibredb-sort-by-title)
  "f" ("Format"    calibredb-sort-by-format)
  "a" ("Author"    calibredb-sort-by-author)
  "d" ("Created at" calibredb-sort-by-date)
  "p" ("Published at" calibredb-sort-by-pubdate)
  "T" ("Tag"       calibredb-sort-by-tag)
  "s" ("Size"      calibredb-sort-by-size)
  "l" ("Language"  calibredb-sort-by-language)
  ;; 関数を定義したりしたら恐らく以下でも検索可能
  ;; author_sort, cover, isbn, last_modified, publisher, rating, series, seried_index, template, uuid)
  )

(my/keymap-popup-define kp/calibredb-metadata
  :description "CalibreDB Metadata"
  :group "Set"
  "t" ("Title"       calibredb-set-metadata--title)
  "g" ("Tags"        calibredb-set-metadata--tags)
  "a" ("Author sort" calibredb-set-metadata--author_sort)
  "A" ("Authors"     calibredb-set-metadata--authors)
  "c" ("Comments"    calibredb-set-metadata--comments)

  :group "Fetch"
  "A" ("Author/Title" calibredb-fetch-and-set-metadata-by-author-and-title)
  "I" ("ISBN"         calibredb-fetch-and-set-metadata-by-isbn)
  "D" ("ID"           calibredb-fetch-and-set-metadata-by-id)

  :group "Other"
  "." ("Dispatch"     calibredb-set-metadata-dispatch))

(my/keymap-popup-define kp/calibredb-search-mode
  :description "CalibreDB Search Mode"
  :group "File/Dir"
  "a" ("Add"     calibredb-add)
  "A" ("Add Dir" calibredb-add-dir)
  "c" ("Clone"   calibredb-clone)
  "r" ("Remove"  calibre-remove)

  :group "Nav"
  "RET" ("Show" calibredb-view)
  "o"   ("Open" calibredb-open-file-with-default-tool)

  :group "Index"
  "f" ("Filter" kp/calibredb-filter-popup)
  "s" ("Sort"   kp/calibredb-sort-popup)
  "/" ("Live"   calibredb-search-live-filter)

  :group "Virtual Library"
  "l" ("List" calibredb-virtual-library-list)
  "N" ("Next" calibredb-virtual-library-next)
  "P" ("Prev" calibredb-virtual-library-previous)

  :group "Other"
  "M" ("Metadata" kp/calibredb-metadata-popup))
```

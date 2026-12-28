+++
title = "ox-hugo"
draft = false
weight = 12
+++

## 概要 {#概要}

[ox-hugo](https://ox-hugo.scripter.co/) は org-mode から Hugo 用に md ファイルを出力できる便利なやつ。

設定にもよるけど、1つのorgファイルに全部の記事を書いておいて
ツリー毎に md ファイルが生成される、というのがデフォルトの動きなので
1ファイルに詰めておくとファイルが分散しないで済んで良い。

なお、この [麦汁's Emacs Config]({{< relref "init.md#top" >}}) も親サイトである [麦汁三昧](https://mugijiru.github.io/.emacs.d/) も
ox-hugo を用いて構築している


## インストール・読み込み {#インストール-読み込み}

レシピは自前で用意している

```emacs-lisp
(:name ox-hugo
       :description "A carefully crafted Org exporter back-end for Hugo https://ox-hugo.scripter.co"
       :type github
       :pkgname "kaushalmodi/ox-hugo"
       :branch "main"
       :depends (org-mode tomelr))
```

依存している tomelr のレシピも自前で用意している

```emacs-lisp
(:name tomelr
       :description "Emacs-Lisp Library for converting S-expressions to TOML"
       :type github
       :pkgname "kaushalmodi/tomelr"
       :branch "main")
```

そしていつも通り el-get でインスコしている。

```emacs-lisp
(el-get-bundle ox-hugo)
```

そして org-mode の ox が先に読まれてないといけないので
with-eval-after-load を使って、ox が読まれてから require するようにしている。

```emacs-lisp
(with-eval-after-load 'ox
  (require 'ox-hugo))
```


## リンク処理の上書き {#リンク処理の上書き}

うまくリンクを処理できず md ファイルを出力できないので
`org-hugo-link--heading-anchor-maybe` を上書きする形で対応している

```emacs-lisp
(defun my/org-hugo-fix-id-link (orig-fn link info)
  (let ((anchor (funcall orig-fn link info)))
    (if (and (stringp anchor)
             (string-prefix-p "#" anchor))
        (let ((marker
               (org-id-find
                (org-element-property :path link) t)))
          (or
           (when marker
             (org-with-point-at marker
               (org-with-wide-buffer
                (let* ((subtree
                        (org-hugo--get-valid-subtree))
                       (file-name
                        (when subtree
                          (org-element-property
                           :EXPORT_FILE_NAME subtree))))
                  (when file-name
                    (concat file-name anchor))))))
           anchor))
      anchor)))

(with-eval-after-load 'ox-hugo
  (advice-add 'org-hugo-link--heading-anchor-maybe
              :around #'my/org-hugo-fix-id-link))
```

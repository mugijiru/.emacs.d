+++
title = "Google 連携"
draft = false
+++

## 概要 {#概要}

Google と連携するパッケージとして [google-this]({{< relref "google-this" >}}) と [google-translate]({{< relref "google-translate" >}}) を入れているが、
どっちも Google を使うので1つの Hydra にまとめていた方が扱いやすいと思って統合している。

それと本来 Google とは関係ないけど [engine-mode]({{< relref "engine-mode" >}}) の検索もとりあえずここに放り込んでいる。
どこに置くか考えるのが面倒だったので。


## キーバインド {#キーバインド}

```emacs-lisp
(my/keymap-popup-define kp/google
  :description "Google"
  :group "Current"
  "SPC" ("No Confirm" google-this-noconfirm)
  "RET" ("Auto"       google-this)
  "w"   ("Word"       google-this-word)
  "l"   ("Line"       google-this-line)
  "s"   ("Symbol"     google-this-symbol)
  "r"   ("Region"     google-this-region)
  "e"   ("Error"      google-this-error)

  :group "Feeling Lucky"
  "L" ("Lucky"      google-this-lucky-search)
  "i" ("Insert URL" google-this-lucky-and-insert-url)

  :group "Translate"
  "t" ("EN => JP" google-translate-at-point)
  "T" ("JP => EN" google-translate-at-point-reverse)

  :group "Other"
  "1" ("Rurema 3.1 Search"  engine/search-rurema-3.1)
  "2" ("Rurema 3.2 Search"  engine/search-rurema-3.2)
  "3" ("Rurema 3.3 Search"  engine/search-rurema-3.3)
  "0" ("Rails Search"       engine/search-rails)
  "S" ("RSpec Search"       engine/search-rspec)
  "g" ("GitHub Code Search" engine/search-github-code)

  :group "Tool"
  "W" ("Weather Forecasting" google-this-forecast))
```

| Key | 効果                                  |
|-----|-------------------------------------|
| SPC | 確認なしで検索                        |
| RET | どの範囲の情報で検索するか自動判定して検索 |
| w   | 近くの単語で検索                      |
| l   | その行の内容で検索。エラーの検索とかに良いかも |
| s   | シンボルで検索。使うのは Emacs Lisp の関数調べる時ぐらいか? |
| r   | リージョンで検索。まあリージョン選択してたら RET とかでいいんだけども |
| e   | コンパイルバッファのエラーで検索するっぽい |
| L   | 1件目を開く                           |
| i   | 1件目の URL を挿入する                |
| t   | 英語→日本語翻訳                       |
| T   | 日本語→英語翻訳                       |
| 1   | るりまサーチ(Ruby 3.1)                |
| 2   | るりまサーチ(Ruby 3.2)                |
| 3   | るりまサーチ(Ruby 3.3)                |
| 0   | APIDock(Rails)                        |
| S   | APIDock(RSpec)                        |
| g   | GitHub code search                    |
| w   | 天気を調べる                          |

+++
title = "org-mode 関係の keybinds"
draft = false
weight = 14
+++

## 概要 {#概要}

ここでは org-mode 関係のキーバインド設定を書いている。
キーバインドというか Hydra の設定になっているが。

Hydra を定義しておくことで様々なキーバインドを忘れることができるし
左手小指を酷使しなくて済むので便利ということで Hydra で設定している。


## keymap-popup {#keymap-popup}

keymap-popup で、org-mode のファイルを開いている時によく使いそうなコマンドのキーバインドを定義している。

```emacs-lisp
(my/keymap-popup-define kp/org-mode
  :description "Org Mode"
  :group "Navigation"
  "H" ("Outline"        counsel-outline)
  "B" ("Back link"      org-mark-ring-goto)
  "," ("Agenda Cycle"   org-cycle-agenda-files)

  :group "Insert"
  "l" ("Link"           org-insert-link)
  "T" ("Todo"           org-insert-todo-heading)
  "h" ("Heading"        org-insert-heading-respect-content)
  "P" ("Property"       org-set-property)
  "." ("Timestamp"      org-time-stamp)
  "!" ("Timestamp(inactive)" org-time-stamp-inactive)
  "S" ("Snippet"        org-insert-structure-template)

  :group "Edit"
  "a" ("Archive"        org-archive-subtree)
  "r" ("Refile"         org-refile)
  "'" ("Edit"           org-edit-special)
  "Q" ("Tag"            org-set-tags-command)

  :group "View"
  "N" ("Toggle Subtree" org-toggle-narrow-to-subtree)
  "C" ("Columns"        org-columns)
  "o" ("Toggle open"    org-global-cycle)
  "D" ("Toggle Display" my/org-clock-toggle-display)

  :group "Task"
  "s" ("Schedule"       org-schedule)
  "d" ("Deadline"       org-deadline)
  "t" ("TODO state"     my/org-todo)
  "c" ("Toggle checkbox" org-toggle-checkbox)
  "I" ("Clock In"       org-clock-in)
  "O" ("Clock Out"      org-clock-out)
  "E" ("Effort"         org-set-effort)
  "R" ("Report"         org-clock-report)
  "p" ("Pomodoro"       org-pomodoro)

  :group "Babel"
  "e" ("Eval"           org-babel-confirm-evaluate)
  "x" ("Export SRC"     org-babel-tangle)

  ;; FIXME: org-trello の設定はエラーになるのと、最近使ってないので後回し
  ;; :group "Trello"
  ;; "K" ((kp/toggle-description
  ;;       "Org Trello"
  ;;       'org-trello-mode)
  ;;      org-trello-mode)
  ;; "k" ("Menu" (if org-trello-mode
  ;;                 (kp/org-trello-popup)
  ;;               (message "org-trello-mode is not enabled")))
  )

(my/keymap-popup-define kp/org-journal-mode
  :description "Org Mode"
  :group "Navigation"
  "H" ("Outline"        counsel-outline)
  "B" ("Back link"      org-mark-ring-goto)
  "," ("Agenda Cycle"   org-cycle-agenda-files)

  :group "Insert"
  "l" ("Link"           org-insert-link)
  "T" ("Todo"           org-insert-todo-heading)
  "h" ("Heading"        org-insert-heading-respect-content)
  "P" ("Property"       org-set-property)
  "." ("Timestamp"      org-time-stamp)
  "!" ("Timestamp(inactive)" org-time-stamp-inactive)
  "S" ("Snippet"        org-insert-structure-template)

  :group "Edit"
  "a" ("Archive"        org-archive-subtree)
  "r" ("Refile"         org-refile)
  "'" ("Edit"           org-edit-special)
  "Q" ("Tag"            org-set-tags-command)

  :group "View"
  "N" ("Toggle Subtree" org-toggle-narrow-to-subtree)
  "C" ("Columns"        org-columns)
  "o" ("Toggle open"    org-global-cycle)
  "D" ("Toggle Display" my/org-clock-toggle-display)

  :group "Task"
  "s" ("Schedule"       org-schedule)
  "d" ("Deadline"       org-deadline)
  "t" ("TODO state"     my/org-todo)
  "c" ("Toggle checkbox" org-toggle-checkbox)
  "I" ("Clock In"       org-clock-in)
  "O" ("Clock Out"      org-clock-out)
  "E" ("Effort"         org-set-effort)
  "R" ("Report"         org-clock-report)
  "p" ("Pomodoro"       org-pomodoro)

  :group "Babel"
  "e" ("Eval"           org-babel-confirm-evaluate)
  "x" ("Export SRC"     org-babel-tangle)

  ;; FIXME: org-trello の設定はエラーになるのと、最近使ってないので後回し
  ;; :group "Trello"
  ;; "K" ((kp/toggle-description
  ;;       "Org Trello"
  ;;       'org-trello-mode)
  ;;      org-trello-mode)
  ;; "k" ("Menu" (if org-trello-mode
  ;;                 (kp/org-trello-popup)
  ;;               (message "org-trello-mode is not enabled")))
  )

(my/keymap-popup-define kp/org-agenda-mode
  :description "Org Agenda"
  :group "Edit"
  "a" ("Archive"  org-agenda-archive)
  "r" ("Refile"   org-agenda-refile)
  "t" ("TODO"     org-agenda-todo)
  "Q" ("Tag"      org-agenda-set-tags)
  "s" ("Schedule" org-agenda-schedule)
  "d" ("Deadline" org-agenda-deadline)

  :group "Filter"
  "C" ("Category"     org-agenda-filter-by-category)
  "T" ("Tag"          org-agenda-filter-by-tag)
  "H" ("Headline"     org-agenda-filter-by-top-headline)
  "E" ("Effort"       org-agenda-filter-by-effort)
  "R" ("Regex"        org-agenda-filter-by-regex)
  "z" ("Clear"        org-agenda-filter-remove-all)

  :group "Priority"
  ">" ("Up"   org-agenda-priority-up)
  "<" ("Down" org-agenda-priority-down)
  "," ("Set"  org-agenda-priority)

  :group "Clock"
  "i" ("In"         org-agenda-clock-in)
  "o" ("Out"        org-agenda-clock-out)
  "p" ("Pomodoro"   org-pomodoro)
  "e" ("Set Effort" org-agenda-set-effort)
  "g" ("Go to"      org-agenda-clock-goto)
  "x" ("Cancel"     org-agenda-clock-cancel))
```

合わせて agenda 用の keymap-popup も定義しているが、
こちらは情報をまだまとめていない……。


## 検索用 Hydra {#検索用-hydra}

keymap-popup を使って org のドキュメントを検索するための各コマンドを叩けるようにしている。
これは後述の `kp/global-org` から呼び出す想定である

```emacs-lisp
(my/keymap-popup-define kp/org-search
  :description "Org Search"
  :group "Heading"
  "h" ("Heading" org-search-view)
  "o" ("Outline" counsel-org-goto-all)

  :group "RipGrep"
  "j" ("Journal"  my/org-search-string-in-journals)
  "/" ("All"      my/org-search-string)
  "P" ("Pointers" my/org-search-in-pointers))
```


## Global な keymap-popup {#global-な-keymap-popup}

keymap-popup を使って Global に使える org-mode のコマンドを叩けるようにしている

```emacs-lisp
(my/keymap-popup-define kp/global-org
  :description "Global Org"
  :group "Main"
  "a" ("Agenda" org-agenda)
  "c" ("Capture" counsel-org-capture)
  "l" ("Store link" org-store-link)
  "J" ("Journal" org-journal-new-entry)
  "R" ("Review" my/org-reviews-execute)
  "t" ("Tagged Todo" my/org-tags-view-only-todo)
  "/" ("Search" kp/org-search-popup)

  :group "Calendar"
  "F" ("Fetch Calendar" org-gcal-fetch)
  "C" ("Calendar" my/open-calendar)
  "A" ("Refresh Appt" my/org-refresh-appt)

  :group "Clock"
  "i" ("Clock In" org-clock-in)
  "o" ("Clock Out" org-clock-out)
  "r" ("Restart" org-clock-in-last)
  "x" ("Cancel" org-clock-cancel)
  "j" ("Goto" org-clock-goto)

  :group "Roam"
  ";" ("Menu" kp/org-roam-popup)

  :group "Pomodoro"
  "p" ("Pomodoro" org-pomodoro))
```


## その他 {#その他}

org-agenda 用の Hydra も用意しておいた方が良さそうだなというのが最近の実感。
同じコマンド体系で操作できるようにしておいたら考えることが減って楽。

(el-get-bundle calibredb)

(custom-set-variables
 '(calibredb-root-dir "~/calibre-library"))

(setopt calibredb-format-nerd-icons t)

(with-eval-after-load 'pretty-hydra
  (pretty-hydra-define calibredb-filter-hydra (:separator "-" :exit t :quit-key "q" :title (concat (all-the-icons-material "filter_list") " calibredb filter"))
    ("by"
     (("t" calibredb-filter-by-tag           "Tag")
      ("a" calibredb-filter-by-author-sort   "Author")
      ("f" calibredb-filter-by-book-format   "Format")
      ("d" calibredb-filter-by-last_modified "Updated at")
      ("v" calibredb-virtual-library-list    "Virtual Library")
      ("l" calibredb-library-list            "Library"))

    "Other"
    (("R" calibredb-search-clear-filter "Reset"))))

  (pretty-hydra-define calibredb-sort-hydra (:separator "-" :exit t :quit-key "q" :title (concat (all-the-icons-material "book") " calibredb sort"))
    ("by"
     (("i" calibredb-sort-by-id       "Id")
      ("t" calibredb-sort-by-title    "Title")
      ("f" calibredb-sort-by-format   "Format")
      ("a" calibredb-sort-by-author   "Author")
      ("d" calibredb-sort-by-date     "Created at")
      ("p" calibredb-sort-by-pubdate  "Published at")
      ("T" calibredb-sort-by-tag      "Tag")
      ("s" calibredb-sort-by-size     "Size")
      ("l" calibredb-sort-by-language "Language")
      ;; 関数を定義したりしたら恐らく以下でも検索可能
      ;; author_sort, cover, isbn, last_modified, publisher, rating, series, seried_index, template, uuid)
     )

    "ASC/DESC"
    (("z" calibredb-toggle-order "Toggle"))))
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
  "f" ("Filter" calibredb-filter-hydra/body)
  "s" ("Sort"   calibredb-sort-hydra/body)
  "/" ("Live"   calibredb-search-live-filter)

  :group "Virtual Library"
  "l" ("List" calibredb-virtual-library-list)
  "N" ("Next" calibredb-virtual-library-next)
  "P" ("Prev" calibredb-virtual-library-previous)

  :group "Other"
  "M" ("Metadata" kp/calibredb-metadata-popup))

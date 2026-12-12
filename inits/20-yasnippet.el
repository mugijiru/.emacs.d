(el-get-bundle yasnippet)

(yas-global-mode 1)

(my/keymap-popup-define kp/yasnippet
  :description "Yasnippet"
  :group "Edit"
  "n" ("New"   yas-new-snippet)
  "v" ("Visit" yas-visit-snippet-file)

  :group "Other"
  "i" ("Insert"     yas-insert-snippet)
  "l" ("List"       yas-describe-tables)
  "r" ("Reload all" yas-reload-all))

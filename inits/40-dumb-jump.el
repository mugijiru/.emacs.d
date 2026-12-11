(el-get-bundle dumb-jump)

(setq dumb-jump-default-project "~/projects")

(setq dumb-jump-selector 'ivy)

(my/keymap-popup-define kp/dumb-jump
  :description "Dumb Jump"
  :group "Go"
  "j" ("Jump"         dumb-jump-go)
  "o" ("Other window" dumb-jump-go-other-window)

  :group "External"
  "e" ("Go external"              dumb-jump-go-prefer-external)
  "x" ("Go external other window" dumb-jump-go-prefer-external-other-window)

  :group "Lock"
  "l" ("Quick look" dumb-jump-quick-look)

  :group "Other"
  "b" ("Back" dumb-jump-back))

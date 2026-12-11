(el-get-bundle all-the-icons)
(require 'all-the-icons)

(my/keymap-popup-define kp/all-the-icons
  :description "All the icons"
  :group "Insert"
  "a" ("All the icons" all-the-icons-insert-alltheicon)
  "f" ("File icons"    all-the-icons-insert-fileicon)
  "F" ("FontAwesome"   all-the-icons-insert-faicons)
  "m" ("Material"      all-the-icons-insert-material)
  "o" ("Octicon"       all-the-icons-insert-octicon)
  "w" ("Weather"       all-the-icons-insert-wicon)
  "*" ("All"           all-the-icons-insert))

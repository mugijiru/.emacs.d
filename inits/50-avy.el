(el-get-bundle avy)
(require 'avy)

(setq avy-style 'pre)

(my/keymap-popup-define kp/avy
  :description "Avy"
  :group "Char"
  "c" ("Char"       avy-goto-char)
  "C" ("Char 2"     avy-goto-char-2)
  "x" ("Char Timer" avy-goto-char-timer)

  :group "Word"
  "w" ("Word"   avy-goto-word-1)
  "W" ("Word 0" avy-goto-word-0)

  :group "Line"
  "l" ("Line" avy-goto-line)

  :group "Other"
  "r" ("Resume" avy-resume))

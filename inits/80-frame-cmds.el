(el-get-bundle frame-cmds)

(my/keymap-popup-define kp/window-control
  :description "Window Control"
  :group "Move"
  "h" ("Left"  move-frame-left)
  "j" ("Down"  move-frame-down)
  "k" ("Up"    move-frame-up)
  "l" ("Right" move-frame-right)

  :group "Resize"
  "H" ("H-" shrink-frame-horizontally)
  "J" ("V+" enlarge-frame)
  "K" ("V-" shrink-frame)
  "L" ("H+" enlarge-frame-horizontally))

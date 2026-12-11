(el-get-bundle origami)

(with-eval-after-load 'origami
  (define-key origami-mode-map (kbd "<backtab>") 'origami-recursively-toggle-node)
  (define-key origami-mode-map (kbd "M-<backtab>") 'origami-show-only-node))

(my/keymap-popup-define kp/origami
  :description "Origami"
  :group "Node"
  "o" ("Open"             origami-open-node)
  "c" ("Close"            origami-close-node)
  "s" ("Show"             origami-show-node)
  "t" ("Toggle"           origami-toggle-node)
  "S" ("Foward toggle"    origami-forward-toggle-node)
  "r" ("Recursive toggle" origami-recursively-toggle-node)

  :group "All"
  "O" ("Open"   origami-open-all-nodes)
  "C" ("Close"  origami-close-all-nodes)
  "T" ("Toggle" origami-toggle-all-nodes)

  :group "Move"
  "n" ("Next"     origami-next-fold)
  "p" ("Previous" origami-previous-fold)

  :group "Undo/Redo"
  "/" ("Undo"  origami-undo)
  "z" ("Redo"  origami-redo)
  "X" ("Reset" origami-reset))

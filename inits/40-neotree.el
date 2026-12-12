(el-get-bundle emacs-neotree-dev)

(setq neo-theme (if (display-graphic-p) 'icons 'arrow))

(my/keymap-popup-define kp/neotree-mode
  :description "Neotree"
  :group "Navigation"
  "u" ("Up"   neotree-select-up-node)
  "g" ("Refresh" neotree-refresh)
  "Q" ("Hide" neotree-hide)

  :group "File"
  "a" ("Ace"    neo-open-file-ace-window)
  "N" ("Create" neotree-create-node)
  "R" ("Rename" neotree-rename-node)
  "C" ("Copy"   neotree-copy-node)
  "D" ("Delete" neotree-delete-node)
  "SPC" ("Look" neotree-quick-look)
  ;; "d" ("Dired" neo-open-dired
  ;; "O" ("Recursive" neo-open-dir-recursive

  :group "Toggle"
  "z" ((kp/toggle-description
        "Size"
        (lambda ()
          (interactive)
          (not (neo-window--minimize-p))))
       neotree-stretch-toggle)
  "H" ((kp/toggle-description
        "Hidden file"
        (lambda ()
          (interactive)
          neo-buffer--show-hidden-file-p))
       neotree-hidden-file-toggle))

(el-get-bundle org-roam)

(setopt org-roam-directory (file-truename (concat org-directory "roam/")))
(setopt org-roam-node-display-template "${file}/${title} ${tags}")

(org-roam-db-autosync-mode 1)

(my/keymap-popup-define kp/org-roam
  :description "Org Roam"
  :group "Node"
  "f" ("Find"   org-roam-node-find)
  "r" ("Random" org-roam-node-random)

  :group "DB"
  "S" ("Sync"  org-roam-db-sync)
  "C" ("Clear" org-roam-db-clear-all))

(el-get-bundle org-trello)

(defun my/org-trello-fetch-buffer ()
  (interactive)
  (org-trello-sync-buffer t))

(my/keymap-popup-define kp/org-trello
  :description "Org Trello"
  :group "Install"
  "i" ("Board metadata" org-trello-install-board-metadata)
  "I" ("Setup" org-trello-install-key-and-token)

  :group "Sync"
  "s" ("← Trello" my/org-trello-fetch-buffer)
  "S" ("→ Trello" org-trello-sync-buffer)

  :group "Other"
  "V" ("Version" org-trello-version))

(with-eval-after-load 'major-mode-hydra
  (major-mode-hydra-define org-mode (:separator "-" :quit-key "q" :title (concat (all-the-icons-fileicon "org") " Org commands"))
    ("Navigation"
     (("H" counsel-outline        "Outline")
      ("B" org-mark-ring-goto     "Back link")
      ("," org-cycle-agenda-files "Agenda Cycle"))

     "Insert"
     (("l" org-insert-link                     "Link")
      ("T" org-insert-todo-heading             "Todo")
      ("h" org-insert-heading-respect-content  "Heading")
      ("P" org-set-property                    "Property")
      ("." org-time-stamp                      "Timestamp")
      ("!" org-time-stamp-inactive             "Timestamp(inactive)")
      ("S" org-insert-structure-template       "Snippet"))

     "Edit"
     (("a" org-archive-subtree  "Archive")
      ("r" org-refile           "Refile")
      ("'" org-edit-special     "Edit")
      ("Q" org-set-tags-command "Tag"))

     "View"
     (("N" org-toggle-narrow-to-subtree "Toggle Subtree")
      ("C" org-columns                  "Columns")
      ("O" org-global-cycle             "Toggle open")
      ("D" my/org-clock-toggle-display  "Toggle Display"))

     "Task"
     (("s" org-schedule         "Schedule")
      ("d" org-deadline         "Deadline")
      ("t" my/org-todo          "TODO state")
      ("c" org-toggle-checkbox  "Toggle checkbox")
      ("I" org-clock-in         "Clock In")
      ("O" org-clock-out        "Clock Out")
      ("E" org-set-effort       "Effort")
      ("R" org-clock-report     "Report")
      ("p" org-pomodoro         "Pomodoro"))

     "Babel"
     (("e" org-babel-confirm-evaluate "Eval")
      ("x" org-babel-tangle "Export SRC"))

     "Trello"
     (("K" org-trello-mode "On/Off" :toggle org-trello-mode)
      ("k" (if org-trello-mode
               (org-trello-hydra/body)
             (message "org-trello-mode is not enabled")) "Menu"))))
  )

(my/keymap-popup-define kp/org-agenda-mode
  :description "Org Agenda"
  :group "Edit"
  "a" ("Archive"  org-agenda-archive)
  "r" ("Refile"   org-agenda-refile)
  "t" ("TODO"     org-agenda-todo)
  "Q" ("Tag"      org-agenda-set-tags)
  "s" ("Schedule" org-agenda-schedule)
  "d" ("Deadline" org-agenda-deadline)

  :group "Filter"
  "C" ("Category"     org-agenda-filter-by-category)
  "T" ("Tag"          org-agenda-filter-by-tag)
  "H" ("Headline"     org-agenda-filter-by-top-headline)
  "E" ("Effort"       org-agenda-filter-by-effort)
  "R" ("Regex"        org-agenda-filter-by-regex)
  "z" ("Clear"        org-agenda-filter-remove-all)

  :group "Priority"
  ">" ("Up"   org-agenda-priority-up)
  "<" ("Down" org-agenda-priority-down)
  "," ("Set"  org-agenda-priority)

  :group "Clock"
  "i" ("In"         org-agenda-clock-in)
  "o" ("Out"        org-agenda-clock-out)
  "p" ("Pomodoro"   org-pomodoro)
  "e" ("Set Effort" org-agenda-set-effort)
  "g" ("Go to"      org-agenda-clock-goto)
  "x" ("Cancel"     org-agenda-clock-cancel))

(my/keymap-popup-define kp/org-search
  :description "Org Search"
  :group "Heading"
  "h" ("Heading" org-search-view)
  "o" ("Outline" counsel-org-goto-all)

  :group "RipGrep"
  "j" ("Journal"  my/org-search-string-in-journals)
  "/" ("All"      my/org-search-string)
  "P" ("Pointers" my/org-search-in-pointers))

(my/keymap-popup-define kp/global-org
  :description "Global Org"
  :group "Main"
  "a" ("Agenda" org-agenda)
  "c" ("Capture" counsel-org-capture)
  "l" ("Store link" org-store-link)
  "J" ("Journal" org-journal-new-entry)
  "R" ("Review" my/org-reviews-execute)
  "t" ("Tagged Todo" my/org-tags-view-only-todo)
  "/" ("Search" kp/org-search-popup)

  :group "Calendar"
  "F" ("Fetch Calendar" org-gcal-fetch)
  "C" ("Calendar" my/open-calendar)
  "A" ("Refresh Appt" my/org-refresh-appt)

  :group "Clock"
  "i" ("Clock In" org-clock-in)
  "o" ("Clock Out" org-clock-out)
  "r" ("Restart" org-clock-in-last)
  "x" ("Cancel" org-clock-cancel)
  "j" ("Goto" org-clock-goto)

  :group "Roam"
  ";" ("Menu" kp/org-roam-popup)

  :group "Pomodoro"
  "p" ("Pomodoro" org-pomodoro))

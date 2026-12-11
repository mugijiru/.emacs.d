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

(with-eval-after-load 'pretty-hydra
  (pretty-hydra-define
    global-org-hydra
    (:separator "-"
                :color teal
                :foreign-key warn
                :title (concat (all-the-icons-fileicon "org") " Global Org commands")
                :quit-key "q")
    ("Main"
     (("a" org-agenda                 "Agenda")
      ("c" counsel-org-capture        "Capture")
      ("l" org-store-link             "Store link")
      ("J" org-journal-new-entry      "Journal")
      ("R" my/org-reviews-execute     "Review")
      ("t" my/org-tags-view-only-todo "Tagged Todo")
      ("/" kp/org-search-popup        "Search"))

     "Calendar"
     (("F" org-gcal-fetch "Fetch Calendar")
      ("C" my/open-calendar "Calendar")
      ("A" my/org-refresh-appt "Appt"))

     "Clock"
     (("i" org-clock-in       "In")
      ("o" org-clock-out      "Out")
      ("r" org-clock-in-last  "Restart")
      ("x" org-clock-cancel   "Cancel")
      ("j" org-clock-goto     "Goto"))

     "Roam"
     ((";" org-roam-hydra/body "Menu"))

     "Pomodoro"
     (("p" org-pomodoro "Pomodoro")))))

;;; 80-keymap-popup-define.el --- Keymap popup define -*- lexical-binding: t; -*-

(my/keymap-popup-define kp/el-get
  :description "el-get"
  :group "Install"
  "i" ("Install"    el-get-install)
  "I" ("Re-install" el-get-reinstall)
  "D" ("Uninstall"  el-get-remove)

  :group "Update"
  "s" ("Self Update" el-get-self-update)
  "u" ("Update"      el-get-update)
  "A" ("Update All"  el-get-update-all)
  "r" ("Reload"      el-get-reload)

  :group "Recipe"
  "f" ("Find recipe file"        el-get-find-recipe-file)
  "E" ("Build ELPA recipes"      el-get-elpa-build-local-recipes)
  "W" ("Build EmacsWiki recipes" el-get-emacswiki-build-local-recipes)

  :group "Lock"
  "C" ("Checkout lock" el-get-lock-checkout)
  "U" ("Unlock lock"   el-get-lock-unlock))

(my/keymap-popup-define kp/toggle
  :description "Toggle Switches"
  :group "View"
  "z" ((kp/toggle-description "zoom-mode" 'zoom-mode) zoom-mode)
  "Z" ((kp/toggle-description "Fullscreen"
                              (lambda () (memq (frame-parameter nil 'fullscreen)
                                               '(fullscreen fullboth))))
       toggle-frame-fullscreen)
  "e" ((kp/toggle-description "Emojify" 'emojify-mode) emojify-mode)
  "B" ((kp/toggle-description "Blamer" 'blamer-mode) blamer-mode)
  "L" ((kp/toggle-description "Line Number" 'display-line-numbers-mode) display-line-numbers-mode)
  "l" ((kp/toggle-description "Fold long line" (lambda () (not truncate-lines))) toggle-truncate-lines)
  "M" ((kp/toggle-description "Minimap" 'minimap-mode) minimap-mode)

  :group "Mode Line"
  "w" ((kp/toggle-description "Which func" 'which-function-mode) which-function-mode)
  "b" ((kp/toggle-description "Battery" 'display-battery-mode) display-battery-mode)

  :group "Behavior"
  ;; "S" ("Notify Slack" :switch my/notify-slack-toggle)
  "v" ((kp/toggle-description "Readonly" 'view-mode) my/toggle-view-mode)
  "f" ((kp/toggle-description "Flycheck" 'flycheck-mode) flycheck-mode)
  ;; "A" ("Auto fix"     :switch auto-fix-mode)
  "C" ((kp/toggle-description "Copilot" 'copilot-mode) copilot-mode)
  "H" ((kp/toggle-description "Handsfree"
                              (lambda () (process-live-p my/whisper-listener-process)))
       my/toggle-whisper-listener)
  "^" ((kp/toggle-description "Subword" 'subword-mode) subword-mode)
  "(" ((kp/toggle-description "strict parens" 'smartparens-strict-mode) smartparens-strict-mode)
  "E" ((kp/toggle-description "Debug on error" 'debug-on-error) toggle-debug-on-error))

(my/keymap-popup-define kp/subtools
  :description "Sub tools"
  :group "Describe"
  "b" ("Keybind"    counsel-descbinds)
  "f" ("Function"   counsel-describe-function)
  "v" ("Variable"   counsel-describe-variable)
  "m" ("Minor mode" describe-minor-mode)

  :group "Other"
  "@" ("List icons" kp/all-the-icons-popup)
  "w" ("Which key"  which-key-show-top-level)
  "P" ("Get path"   my/copy-file-path)
  "d" ("Docker"     docker))

(my/keymap-popup-define kp/text-scale
  :description "Text Scale"
  :group "Scale"
  "+" ("Increase" text-scale-increase :stay-open t)
  "-" ("Decrease" text-scale-decrease :stay-open t)
  "0" ("Adjust"   text-scale-adjust   :stay-open t))

(my/keymap-popup-define kp/tab-bar
  :description "Tab Bar"
  :group "Tab"
  "n" ("New Tab" tab-bar-new-tab)
  "r" ("Rename Tab" tab-bar-rename-tab)
  "k" ("Close Tab" tab-bar-close-tab)
  "m" ("Move to New Window" tab-bar-move-tab-to)
  "s" ("Next Tab" tab-bar-switch-to-next-tab)
  "S" ("Prev Tab" tab-bar-switch-to-prev-tab))

(my/keymap-popup-define kp/usefull-commands
  :description "Usefull commands"
  :group "File"
  "p" ("Projectile" kp/projectile-popup)
  "f" ("Find File"  counsel-find-file)
  "d" ("Find Dir"   counsel-find-dir)
  "r" ("Recentf"    counsel-recentf)
  "L" ("Locate"     counsel-locate)

  :group "Edit"
  "a" ("Align Regexp" align-regexp)
  "[" ("Origami"      kp/origami-popup)
  ";" ("Comment"      comment-dwim)
  "h" ("Whisper"      whisper-run)

  :group "Code"
  "G" ("Grep"      counsel-projectile-rg)
  "j" ("Dumb jump" kp/dumb-jump-popup)
  "g" ("Avy"       kp/avy-popup)
  "l" ("LSP"       kp/lsp-popup)
  "i" ("imenu"     counsel-imenu)
  "y" ("Yasnippet" kp/yasnippet-popup)
  "B" ("Browse"    browse-at-remote)
  "C" ("Bramer"    blamer-show-posframe-commit-info)
  "m" ("Magit"     magit-status)

  :group "View"
  "D" ("Only This Win"  delete-other-windows)
  "W" ("Window Control" kp/window-control)
  "+" ("Text Scale"     kp/text-scale-popup)
  "w" ("Swap Window"    ace-swap-window)

  :group "Tool"
  "SPC" ("Hydra(Major)"  kp/major-mode-popup)
  "H" ("Hydra(Project)"  my/project-keymap-popup)
  "s" ("Toggle switches" kp/toggle-popup)
  "c" ("Capture"         counsel-org-capture)
  "A" ("AI"              kp/ai-popup)
  "o" ("Org"             kp/global-org-popup)
  "e" ("el-get"          kp/el-get-popup)
  "k" ("Kibela"          kp/kibela-popup)
  "/" ("Google"          kp/google-popup)
  "t" ("Sub Tools"       kp/subtools-popup))

(my/keymap-popup-define kp/selecting
  :description "Selecting"
  :group "Operation"
  "x" ("Cut"          kill-region)
  "w" ("Copy"         kill-ring-save)
  "a" ("Align Regexp" align-regexp)
  "s" ("Google"       google-this-region)
  "t" ("EN => JP"     google-translate-at-point)
  "T" ("JP => EN"     google-translate-at-point-reverse)

  :group "Other"
  ";"   ("Usefull commands" kp/usefull-commands-popup)
  "SPC" ("Major mode"       kp/major-mode-popup)
  "P"   ("Projectile"       kp/projectile-popup)

  :group ("Decoration" :if (lambda () (or (eq major-mode 'org-mode)
                                          (eq major-mode 'org-journal-mode))))
  "*" ("Bold"           (lambda () (org-emphasize ?*)))
  "/" ("Italic"         (lambda () (org-emphasize ?/)))
  "~" ("Code"           (lambda () (org-emphasize ?~)))
  "_" ("Underline"      (lambda () (org-emphasize ?_)))
  "=" ("Highlight"      (lambda () (org-emphasize ?=)))
  "+" ("Strike-through" (lambda () (org-emphasize ?+)))
  "z" ("Remove"         (lambda () (org-emphasize ?\s))))

(defun my/context-keymap-popup ()
  (interactive)
  (if (use-region-p)
      (kp/selecting-popup)
    (kp/usefull-commands-popup)))

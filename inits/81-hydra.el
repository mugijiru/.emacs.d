;;; 81-hydra.el --- Hydra Configuration -*- lexical-binding: t; -*-

(el-get-bundle hydra)

(el-get-bundle hydra-posframe)

(add-hook 'after-init-hook 'hydra-posframe-enable)

(el-get-bundle major-mode-hydra.el)

(setopt pretty-hydra-default-title-body-format-spec "%s\n%s")

(my/keymap-popup-define kp/el-get
  :description "el-get"
  :group "Install"
  "i" ("Install"    el-get-hydra/body)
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
  "M" ((kp/toggle-description "Minimap" 'minimap-mode) minimap-mode)

  :group "Mode Line"
  "w" ((kp/toggle-description "Which func" 'which-function-mode) which-function-mode)
  "b" ((kp/toggle-description "Battery" 'display-battery-mode) display-battery-mode)

  :group "Behavior"
  ;; "S" ("Notify Slack" :switch my/notify-slack-toggle)
  "v" ((kp/toggle-description "Readonly" 'my/toggle-view-mode) my/toggle-view-mode)
  "f" ((kp/toggle-description "Flycheck" 'flycheck-mode) flycheck-mode)
  ;; "A" ("Auto fix"     :switch auto-fix-mode)
  "C" ((kp/toggle-description "Copilot" 'copilot-mode) copilot-mode)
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
  "@" ("List icons" all-the-icons-hydra/body)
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
  "p" ("Projectile" projectile-hydra/body)
  "f" ("Find File"  counsel-find-file)
  "d" ("Find Dir"   counsel-find-dir)
  "r" ("Recentf"    counsel-recentf)
  "L" ("Locate"     counsel-locate)

  :group "Edit"
  "a" ("Align Regexp" align-regexp)
  "[" ("Origami"      origami-hydra/body)
  ";" ("Comment"      comment-dwim)

  :group "Code"
  "G" ("Grep"      counsel-projectile-rg)
  "j" ("Dumb jump" dumb-jump-pretty-hydra/body)
  "g" ("Avy"       avy-hydra/body)
  "l" ("LSP"       pretty-hydra-lsp/body)
  "i" ("imenu"     counsel-imenu)
  "y" ("Yasnippet" yasnippet-hydra/body)
  "B" ("Browse"    browse-at-remote)
  "C" ("Bramer"    blamer-show-posframe-commit-info)
  "m" ("Magit"     magit-status)

  :group "View"
  "D" ("Only This Win"  delete-other-windows)
  "W" ("Window Control" window-control-hydra/body)
  "+" ("Text Scale"     kp/text-scale-popup)
  "w" ("Swap Window"    ace-swap-window)

  :group "Tool"
  "SPC" ("Hydra(Major)"  major-mode-hydra)
  "H" ("Hydra(Project)"  my/project-hydra)
  "s" ("Toggle switches" kp/toggle-popup)
  "c" ("Capture"         counsel-org-capture)
  "A" ("Copilot Chat"    copilot-chat-hydra/body)
  "o" ("Org"             global-org-hydra/body)
  "e" ("el-get"          kp/el-get-popup)
  "k" ("Kibela"          kibela-hydra/body)
  "/" ("Google"          google-pretty-hydra/body)
  "t" ("Sub Tools"       kp/subtools-popup))

(let ((common-heads '("Operation"
                      (("x" kill-region                       "Cut")
                       ("w" kill-ring-save                    "Copy")
                       ("a" align-regexp                      "Align Regexp")
                       ("/" google-this-region                "Google")
                       ("t" google-translate-at-point         "EN => JP")
                       ("T" google-translate-at-point-reverse "JP => EN"))
                      "Other"
                      ((";" pretty-hydra-usefull-commands/body "Usefull commands")
                       ("M" major-mode-hydra "Major mode")
                       ("P" projectile-hydra/body "Projectile")))))
  (eval
   `(pretty-hydra-define selecting-hydra (:separator "-" :title "Selecting" :quit-key "q" :exit t)
      (,@common-heads)))
  (eval `(pretty-hydra-define org-selecting-hydra (:separator "-" :title "Selecting" :quit-key "q" :exit t)
           (,@(append '("Decoration"
                        (("*" (org-emphasize ?*)  "Bold")
                         ("/" (org-emphasize ?/)  "Italic")
                         ("~" (org-emphasize ?~)  "Code")
                         ("_" (org-emphasize ?_)  "Underline")
                         ("=" (org-emphasize ?=)  "Highlight")
                         ("+" (org-emphasize ?+)  "Strike-through")
                         ("z" (org-emphasize ?\s) "Remove")))
                      common-heads)))))

(defun my/dynamic-selecting-hydra ()
  (interactive)
  (cl-case major-mode
    ('org-mode (org-selecting-hydra/body))
    ('org-journal-mode (org-selecting-hydra/body))
    (t (selecting-hydra/body))))

(defun my/context-hydra ()
  (interactive)
  (if (use-region-p)
      (my/dynamic-selecting-hydra)
    (kp/usefull-commands-popup)))

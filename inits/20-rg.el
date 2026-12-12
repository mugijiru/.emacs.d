(el-get-bundle rg)

(with-eval-after-load 'wgrep
  (autoload 'wgrep-rg-setup "wgrep-rg"))

(defun my/rg-mode-hook ()
  (wgrep-rg-setup))

(add-hook 'rg-mode-hook 'my/rg-mode-hook)

(my/keymap-popup-define kp/rg-mode
  :description "rg-mode"
  :group "general"
  "m" ("Transient Menu" rg-menu)
  "w" ("Wgrep" wgrep-change-to-wgrep-mode))

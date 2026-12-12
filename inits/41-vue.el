(define-auto-insert "\\.vue$" "template.vue")

(el-get-bundle vue-mode)

(el-get-bundle hlissner/emacs-pug-mode)

(defun my/css-mode-hook ()
  (setq-local flycheck-checker 'css-stylelint)
  (rainbow-mode 1))

(add-hook 'css-mode-hook 'my/css-mode-hook)

(defun my/vue-mode-hook ()
  (display-line-numbers-mode t)
  (lsp)
  (flycheck-mode 1))

(add-hook 'vue-mode-hook 'my/vue-mode-hook)

(my/keymap-popup-define kp/css-mode
  :description "CSS"
  :group "Edit"
  "v" ("replace-var" my/replace-var))

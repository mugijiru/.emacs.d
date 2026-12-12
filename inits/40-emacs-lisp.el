(defun my/emacs-lisp-mode-hook ()
  (display-line-numbers-mode 1)
  (origami-mode 1)
  (company-mode 1)
  (company-posframe-mode 1)
  (copilot-mode 1)
  (smartparens-mode 1)
  (turn-on-smartparens-strict-mode))

(add-hook 'emacs-lisp-mode-hook 'my/emacs-lisp-mode-hook)

(defun my/insert-all-the-icons-code (family)
  (interactive)
  (let* ((candidates (all-the-icons--read-candidates-for-family family))
         (prompt     (format "%s Icon: " (funcall (all-the-icons--family-name family))))
         (selection  (completing-read prompt candidates nil t)))
    (insert "(all-the-icons-" (symbol-name family) " \"" selection "\")")))

(my/keymap-popup-define kp/emacs-lisp-insert-icon
  :description "Insert Icon Code"
  :group "Insert"
  "a" ("All the icons code" (lambda () (interactive) (my/insert-all-the-icons-code 'alltheicon)))
  "f" ("File icons code" (lambda () (interactive) (my/insert-all-the-icons-code 'fileicon)))
  "F" ("FontAwesome code" (lambda () (interactive) (my/insert-all-the-icons-code 'faicon)))
  "m" ("Material code" (lambda () (interactive) (my/insert-all-the-icons-code 'material)))
  "o" ("Octicon code" (lambda () (interactive) (my/insert-all-the-icons-code 'octicon)))
  "w" ("Weather code" (lambda () (interactive) (my/insert-all-the-icons-code 'wicon))))

(my/keymap-popup-define kp/emacs-lisp-mode
  :description "Emacs Lisp"
  :group "Describe"
  "F" ("Function" counsel-describe-function)
  "V" ("Variable" counsel-describe-variable)

  :group "Other"
  "@" ("Insert Icon Code" :keymap kp/emacs-lisp-insert-icon))

(el-get-bundle eask-mode)
(el-get-bundle flycheck-eask)

(with-eval-after-load 'flycheck
  (add-hook 'flycheck-mode-hook 'flycheck-eask-setup))

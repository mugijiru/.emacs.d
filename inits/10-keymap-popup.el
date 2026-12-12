;;; 10-keymap-popup.el --- Keymap Popup Configuration -*- lexical-binding: t; -*-

(el-get-bundle keymap-popup)

(with-eval-after-load 'keymap-popup
  (setf
   (alist-get 'mode-line-format
              keymap-popup-buffer-parameters)
   nil
   (alist-get 'header-line-format
              keymap-popup-buffer-parameters)
   '(:eval
     (when-let* ((active (plist-get keymap-popup--session :active))
                 (title (plist-get active :resolved-docstring)))
       (concat " " title)))))

(defface my/keymap-popup-posframe-border-face
  '((t (:background "gray50")))
  "The border color of the posframe."
  :group 'keymap-popup)

(defun my/keymap-popup-posframe-show (buffer)
  (let* ((parent (selected-frame))
         (frame
          (posframe-show
           buffer
           :poshandler 'posframe-poshandler-frame-center
           :border-width 1
           :border-color
           (face-background 'my/keymap-popup-posframe-border-face nil t)
           :respect-header-line t
           :min-width
           (with-current-buffer buffer
             (+ 2 (apply #'max
                         (mapcar #'string-width
                                 (split-string (buffer-string) "\n")))))
           :left-fringe 0
           :right-fringe 0
           :accept-focus nil)))
    (when (frame-live-p frame)
      (redirect-frame-focus frame parent)
      (frame-root-window frame))))

(defun my/keymap-popup-posframe-fit (buffer)
  (when-let* ((window (get-buffer-window buffer t))
              (parent (frame-parent (window-frame window))))
    (with-selected-frame parent
      (my/keymap-popup-posframe-show buffer))))

(defun my/keymap-popup-backend ()
  (if (posframe-workable-p)
      (list :show #'my/keymap-popup-posframe-show
            :fit  #'my/keymap-popup-posframe-fit
            :hide #'posframe-delete-frame)
    (keymap-popup-backend-side-window)))

(setopt keymap-popup-backend #'my/keymap-popup-backend)

(defmacro my/keymap-popup-define (name &rest args)
  (declare (indent 1))
  `(progn
     (makunbound ',name)
     (keymap-popup-define ,name ,@args)))

(defun kp/toggle-description (label predicate)
  (lambda ()
    (let ((enabled
           (cond
            ((and (symbolp predicate) (boundp predicate))
             (symbol-value predicate))
            ((functionp predicate)
             (funcall predicate)))))
      (concat label " "
              (if enabled
                  (propertize "[on]" 'face 'success)
                (propertize "[off]" 'face 'shadow))))))

(defun kp/major-mode-name-for (mode)
  (intern (format "kp/%s-popup" mode)))

(defun kp/major-mode-dispatch (mode)
  (let ((keymap (kp/major-mode-name-for mode)))
    (if (fboundp keymap)
        (call-interactively keymap)
      (message "No major mode keymap popup defined for %s" mode))))

(defun kp/major-mode-popup ()
  "Show the keymap popup for the current major mode."
  (interactive)
  (kp/major-mode-dispatch major-mode))

(setopt keymap-popup-default-popup-key "?")

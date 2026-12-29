(defvar my/straight-verbose nil
  "If non-nil, print verbose messages during straight.el operations.")

(defun my/straight-verbose-print (message)
  (if my/straight-verbose
      (princ message)))

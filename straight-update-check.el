(defvar my/straight-verbose nil
  "If non-nil, print verbose messages during straight.el operations.")

(defun my/straight-verbose-print (message)
  (if my/straight-verbose
      (princ message)))

(defun my/straight-get-recipe (package)
  "Get the recipe for PACKAGE from straight.el."
  (let ((recipe (straight-recipes-retrieve package)))
    (if recipe
        (cdr recipe)
      (my/straight-verbose-print (format "No recipe found for package: %s\n" package))
      nil)))

;; -*- lexical-binding: t; -*-

(defconst my/straight-filter-package-list
  '(el-get melpa gnu-elpa-mirror emacsmirror-mirror nongnu-elpa straight.el)
  "List of packages to filter for updates.")

(defconst my/straight-package-convert-alist
  '((emacs-google-this . google-this))
  "Alist for converting package names to their corresponding recipe names.")

(defvar my/straight-verbose nil
  "If non-nil, print verbose messages during straight.el operations.")

(defun my/straight-verbose-print (message)
  (if my/straight-verbose
      (princ message)))

(defun my/straight-get-recipe (package)
  "Get the recipe for PACKAGE from straight.el."
  (if (memq package my/straight-filter-package-list)
      (my/straight-verbose-print (format "Skipping package: %s\n" package))
    (if-let* ((recipe (gethash (symbol-name package) straight--repo-cache)))
        recipe
      (my/straight-verbose-print (format "No recipe found for package: %s\n" package))
      nil)))

(defun my/straight-get-recipe-web-url (package)
  "Get the web URL for PACKAGE from its recipe."
  (let* ((recipe (my/straight-get-recipe package))
         (type (plist-get recipe :type))
         (host (plist-get recipe :host))
         (repo (plist-get recipe :repo)))
    (cond
     ((eq type 'git)
      (cond
       ((eq host 'github)
        (format "https://github.com/%s" repo))
       (t
        (my/straight-verbose-print (format "Unsupported host: %s for package: %s\n" host package)))))
     (t
      (my/straight-verbose-print (format "Unsupported recipe type: %s for package: %s\n" type package))
      (my/straight-verbose-print (format "Recipe: %s\n" recipe))))))

(defun my/straight-get-recipe-clone-url (package)
  "Get the clone URL for PACKAGE from its recipe."
  (let* ((recipe (my/straight-get-recipe package))
         (host (plist-get recipe :host))
         (type (plist-get recipe :type)))
    (cond
     ((eq type 'git)
      (cond
       ((eq host 'github)
        (if-let* ((clone-url (my/straight-get-recipe-web-url package)))
            (concat clone-url ".git")))
       (t
        (my/straight-verbose-print (format "Unsupported host: %s for package: %s\n" host package)))))
     (t
      (my/straight-verbose-print (format "Unsupported recipe type: %s for package: %s\n" type package))
      (my/straight-verbose-print (format "Recipe: %s\n" recipe))))))

(defun my/straight-package-branch (package)
  "Get the branch for PACKAGE from its recipe."
  (if-let* ((recipe (my/straight-get-recipe package))
            (branch (plist-get recipe :branch)))
      branch
    (when-let* ((url (my/straight-get-recipe-clone-url package)))
      (let* ((grep-regexp-prefix "refs/")
             (grep-options (list "-e" (concat grep-regexp-prefix "heads/main")))
             (command-list (append (list "git" "ls-remote" url "|" "grep") grep-options))
             (command (mapconcat #'shell-quote-argument command-list " "))
             (result (shell-command-to-string command)))
        (if (> (string-width result) 0)
            "main"
          "master")))))

(defun my/straight-get-package-latest-hash (package)
  "Get the latest commit hash for PACKAGE from its repository."
  (when-let* ((url (my/straight-get-recipe-clone-url package)))
    (let* ((branch (my/straight-package-branch package))
           (grep-regexp-prefix "refs/")
           (grep-options (list "-e" (concat grep-regexp-prefix "heads/" branch)))
           (command-list (append (list "git" "ls-remote" url "|" "grep") grep-options))
           (command (mapconcat #'shell-quote-argument command-list " "))
           (result (shell-command-to-string command)))
      (if (and (> (string-width result) 0) (not (string-prefix-p "hostname contains invalid characters" result)))
          (substring result 0 40)
        nil))))

(defun my/straight-get-package-installed-hash (package)
  "Get the installed commit hash for PACKAGE."
  (if-let* ((lockfile (my/straight-read-lockfile))
         (package-entry (assoc (symbol-name package) lockfile))
         (hash (cdr package-entry)))
      hash
    (my/straight-verbose-print (format "Package %s not found in lockfile.\n" package))
    nil))

(defun my/straight-package-has-updates-p (package)
  "Check if PACKAGE has updates available."
  (let* ((installed-hash (my/straight-get-package-installed-hash package))
         (latest-hash (my/straight-get-package-latest-hash package)))
    (if (and installed-hash latest-hash)
        (not (string-equal installed-hash latest-hash))
      (my/straight-verbose-print (format "Could not determine update status for package: %s\n" package))
      nil)))

(defun my/straight-read-lockfile ()
  "Read the straight.el lockfile and return a list of packages with their checksums."
  (straight--lockfile-read (concat (straight--versions-file) "/default.el")))

(defun my/straight-update-list ()
  "List all packages in the lockfile that have updates available."
  (let ((lockfile (my/straight-read-lockfile))
        (updates '()))
    (dolist (entry lockfile)
      (my/straight-verbose-print (format "Checking package: %s\n" (car entry)))
      (let* ((package (intern (car entry)))
             (installed-hash (cdr entry))
             (latest-hash (my/straight-get-package-latest-hash package)))
        (my/straight-verbose-print (format "Checking package: %s, installed hash: %s, latest hash: %s\n" package installed-hash latest-hash))
        (when (and installed-hash latest-hash
                   (not (string-equal installed-hash latest-hash)))
          (push package updates))))
    updates))

(defun my/straight-installed-list ()
  "List installed packages in the lockfile"
  (let* ((lockfile (my/straight-read-lockfile))
         (packages (mapcar (lambda (entry)
                             (intern (car entry)))
                           lockfile))
         (installed-packages (seq-filter (lambda (pkg)
                                           (not (memq pkg my/straight-filter-package-list)))
                                         packages))
         (restricted-packages (mapcar (lambda (pkg)
                                        (if-let* ((converted (assoc pkg my/straight-package-convert-alist)))
                                            (cdr converted)
                                          pkg))
                                      installed-packages)))
    (my/straight-verbose-print (format "Installed packages: %s\n" restricted-packages))
    restricted-packages))

(defun my/straight-register-installed-packages ()
  "Register installed packages in the lockfile."
  (let ((installed-packages (my/straight-installed-list)))
    (dolist (package installed-packages)
      (my/straight-verbose-print (format "Registering package: %s\n" package))
      (straight-use-package package nil nil))))

(defun my/straight-print-updates ()
  "Print a list of packages that have updates available."
  (if-let* ((updates (my/straight-update-list)))
    (dolist (pkg updates)
      (princ (format "%s\n" pkg)))))

(defun my/straight-update-package (package)
  "Update PACKAGE to the latest version."
  (when-let* ((obsolute-hash (my/straight-get-package-installed-hash package))
              (latest-hash (my/straight-get-package-latest-hash package)))
    (my/straight-register-installed-packages)
    (straight-pull-package (symbol-name package) t)
    (straight-rebuild-package (symbol-name package))
    (straight-freeze-versions)
    (let ((installed-hash (my/straight-get-package-installed-hash package)))
      (when (string-equal installed-hash latest-hash)
        (list :old-hash obsolute-hash :new-hash latest-hash)))))

(defun my/straight-compare-url (package old-hash new-hash)
  "Generate a comparison URL for PACKAGE between OLD-HASH and NEW-HASH."
  (when-let* ((web-url (my/straight-get-recipe-web-url package)))
    (concat web-url "/compare/" old-hash "..." new-hash)))

(defun my/straight-auto-update-by-github-actions (package)
  "Automatically update PACKAGE and generate a comparison URL for GitHub Actions."
  (when-let* ((update-info (my/straight-update-package package)))
    (let* ((old-hash (plist-get update-info :old-hash))
           (new-hash (plist-get update-info :new-hash))
           (compare-url (my/straight-compare-url package old-hash new-hash)))
      (when compare-url
        (write-region compare-url nil "/tmp/compare-url.txt")))))

(el-get-bundle projectile)

(projectile-mode)

(add-to-list 'projectile-globally-ignored-directories "tmp")
(add-to-list 'projectile-globally-ignored-directories ".tmp")
(add-to-list 'projectile-globally-ignored-directories "vendor")
(add-to-list 'projectile-globally-ignored-directories ".sass-cache")
(add-to-list 'projectile-globally-ignored-directories "coverage")
(add-to-list 'projectile-globally-ignored-directories "cache")
(add-to-list 'projectile-globally-ignored-directories "log")

(add-to-list 'projectile-globally-ignored-files "gems.tags")
(add-to-list 'projectile-globally-ignored-files "project.tags")
(add-to-list 'projectile-globally-ignored-files "manifest.json")

(setq projectile-completion-system 'ivy)
(el-get-bundle counsel-projectile)

(my/keymap-popup-define kp/projectile
  :description "Projectile"
  :group "Find"
  "f" ("Find File" counsel-projectile-find-file)
  "d" ("Find Dir" counsel-projectile-find-dir)
  "r" ("Recentf" projectile-recentf)

  :group "Edit"
  "R" ("Replace" projectile-replace)

  :group "Jump"
  "l" ("dir-locals" projectile-edit-dir-locals)
  "D" ("Dockerfile" my/projectile-goto-dockerfile)
  "C" ("CircleCI Config" my/projectile-goto-circleci-config)
  "c" (".rubocop.yml" my/projectile-goto-rubocop-config)

  :group "Search"
  "g" ("RipGrep(Counsel)" counsel-projectile-rg)
  "G" ("RipGrep" projectile-ripgrep)

  :group "Other"
  "p" ("Switch Project" (lambda () (interactive) (counsel-projectile-switch-project 'counsel-projectile-switch-project-action-vc)))
  "o" ("Capture" counsel-projectile-org-capture)
  "SPC" ("Hydra" my/project-hydra))

(defun my/project-hydra ()
  "Call the project specific hydra."
  (interactive)
  (let* ((project-path (directory-file-name (projectile-acquire-root)))
         (project-dir-name (file-name-base project-path))
         (hydra-body (intern (concat project-dir-name "-hydra/body"))))
    (cond
     ((fboundp hydra-body)
      (funcall hydra-body))
     (t
      (user-error "project hydra is not defined on %s." project-dir-name)))))

(defun my/projectile-goto-file (file-path)
  "Go to the file path"
  (let ((path (concat (projectile-acquire-root) file-path)))
    (cond
     ((file-exists-p path)
      (find-file path))
     (t
      (user-error "%s is not found." file-path)))))

(defun my/projectile-find-file-in-dir (dir-path)
  "Find the file path"
  (interactive)
  (let ((path (concat (projectile-acquire-root) dir-path)))
    (cond
     ((and (file-exists-p path) (file-directory-p path))
      (projectile-find-file-in-directory path))
     (t
      (user-error "%s is not directory." dir-path)))))

(defun my/projectile-goto-dockerfile ()
  "Find the Dockerfile"
  (interactive)
  (my/projectile-goto-file "Dockerfile"))

(defun my/projectile-goto-circleci-config ()
  "Find the CircleCI config.yml"
  (interactive)
  (my/projectile-goto-file ".circleci/config.yml"))

(defun my/projectile-goto-gemfile ()
  "Find the Gemfile"
  (interactive)
  (my/projectile-goto-file "Gemfile"))

(defun my/projectile-goto-rubocop-config ()
  "Find the .rubocop.yml"
  (interactive)
  (my/projectile-goto-file ".rubocop.yml"))

(setopt counsel-projectile-org-capture-templates
        '(("t" "[${name}] Task" entry (file+headline "${root}/notes.org" "Tasks") "* TODO %?\n%u\n%a")))

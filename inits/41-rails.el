(el-get-bundle rails-i18n)
(el-get-bundle haml-mode)
(el-get-bundle projectile-rails)
(projectile-rails-global-mode 1)

(defun my/projectile-rails-find-service ()
  "Find a Service class file."
  (interactive)
  (projectile-rails-find-resource
   "Service: "
   '(("app/services/" "\\(.+\\.rb\\)$"))
   "app/services/${filename}"))

(defun my/projectile-rails-find-decorator ()
  "Find a Decorator file."
  (interactive)
  (projectile-rails-find-resource
   "Decorator: "
   '(("app/decorators/" "\\(.+\\.rb\\)$"))
   "app/decorators/${filename}"))

(defun my/projectile-rails-find-factory ()
  "Find a FactoryBot file."
  (interactive)
  (projectile-rails-find-resource
   "Factory: "
   '(("spec/factories/" "\\(.+\\)\\.rb$"))
   "spec/factories/${filename}.rb"))

(my/load-config "projectile-finders")

(my/keymap-popup-define kp/projectile-rails
  :description "Rails"
  :group "Current"
  "M" ("Current model"      projectile-rails-find-current-model)
  "V" ("Current view"       projectile-rails-find-current-view)
  "C" ("Current controller" projectile-rails-find-current-controller)
  "H" ("Current helper"     projectile-rails-find-current-helper)
  "P" ("Current spec"       projectile-rails-find-current-spec)
  "J" ("Current Job"        projectile-rails-find-current-job)
  "Z" ("Current serializer" projectile-rails-find-current-serializer)
  ;; TODO: implement my/projectile-rails-find-current-decorator

  :group "App"
  "m" ("Model"        projectile-rails-find-model)
  "v" ("View"         projectile-rails-find-view)
  "c" ("Controller"   projectile-rails-find-controller)
  "h" ("Helper"       projectile-rails-find-helper)
  "@" ("Mailer"       projectile-rails-find-mailer)
  "j" ("Job"          projectile-rails-find-job)
  "d" ("Decorator"    my/projectile-rails-find-decorator)
  "!" ("Validator"    projectile-rails-find-validator)
  "a" ("GraphQL"      my/projectile-rails-find-gql)
  "y" ("Layout"       projectile-rails-find-layout)
  "z" ("Serializer"   projectile-rails-find-serializer)

  :group "Assets"
  "x" ("TS/TSX"      my/projectile-rails-find-typescript)
  "X" ("TS/TSX spec" my/projectile-rails-find-typescript-spec)
  "s" ("CSS"         projectile-rails-find-stylesheet)

  :group "Other"
  "n" ("Migration"   projectile-rails-find-migration)
  "r" ("Rake task"   projectile-rails-find-rake-task)
  "i" ("Initializer" projectile-rails-find-initializer)
  "l" ("Lib"         projectile-rails-find-lib)
  "p" ("Spec"        projectile-rails-find-spec)
  "F" ("Factory"     my/projectile-rails-find-factory)
  "t" ("Translation" projectile-rails-find-locale)

  :group "Single Files"
  "R" ("Routes"      projectile-rails-goto-routes)
  "G" ("Gemfile"     projectile-rails-goto-gemfile)
  "T" ("Schema"      projectile-rails-goto-schema)
  "f" ("rubocop.yml" my/projectile-goto-rubocop-config)

  :group "Commands"
  "1" ("Console"   projectile-rails-console)
  "2" ("DB"        projectile-rails-dbconsole)
  "3" ("Generate"  projectile-rails-generate)
  "4" ("Rake"      projectile-rails-rake))

(with-eval-after-load 'projectile-rails
  (define-key projectile-rails-mode-map (kbd "C-c r") 'kp/projectile-rails-popup))

(with-eval-after-load 'lsp-mode
  (add-to-list 'lsp-language-id-configuration '(".*\\.html\\.erb$" . "html")))

(add-to-list 'auto-mode-alist '(".*\\.html\\.erb$" . web-mode))

(defun my/web-mode-hook ()
  (origami-mode 1)
  (subword-mode 1)
  (copilot-mode 1)
  (display-line-numbers-mode 1)
  (turn-on-smartparens-strict-mode)
  (lsp))

(add-hook 'web-mode-hook 'my/web-mode-hook)

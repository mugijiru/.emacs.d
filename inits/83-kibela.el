(straight-use-package
 '(emacs-kibela
   :type git
   :host github
   :repo "mugijiru/emacs-kibela"))

(setopt kibela-auth-list `(("Work"
                            ,(plist-get (nth 0 (auth-source-search :host "emacs-kibela-work")) :team)
                            ,(funcall (plist-get (nth 0 (auth-source-search :host "emacs-kibela-work" :max 1)) :secret)))
                           ("Private"
                            ,(plist-get (nth 0 (auth-source-search :host "emacs-kibela-private")) :team)
                            ,(funcall (plist-get (nth 0 (auth-source-search :host "emacs-kibela-private" :max 1)) :secret)))))

(defun my/kibela-show-recent-note ()
  "最近投稿された記事を見るためのコマンド
ivy-kibela-recent で最近投稿された記事を拾って
kibela-note-show でバッファを開く"
  (interactive)
  (ivy-kibela-recent (lambda (title)
                       (let ((id (get-text-property 0 'id title)))
                         (if id
                             (kibela-note-show id))))))

(my/keymap-popup-define kp/kibela
  :description "Kibela"
  :group "Ivy"
  "r" ("Recent" ivy-kibela-recent)
  "R" ("Recent brwosing notes" ivy-kibela-recent-browsing)
  "S" ("Search" ivy-kibela-search)

  :group "Group"
  "g" ("Group notes" kibela-group-notes)

  :group "Note"
  "n" ("New" kibela-note-new)
  "s" ("Show" my/kibela-show-recent-note)
  "t" ("From template" kibela-note-new-from-template)

  :group "Team"
  "x" ("Swtich" kibela-switch-team))

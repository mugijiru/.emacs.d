(el-get-bundle emacs-slack)

(defun my/slack-register-team (host subscribed-channels)
  (let ((token (auth-source-pick-first-password  :host host :user "me"))
        (cookie (auth-source-pick-first-password :host host :user "me^cookie")))
    (if (and token cookie)
        (slack-register-team
         :name host
         :token token
         :cookie cookie
         :full-and-display-names t
         :mark-as-read-immediately nil
         :subscibed-channels subscribed-channels)
      (message "Slack token or cookie not found for host: %s" host))))

(my/slack-register-team "my-slack" '("general" "random" "develop" "emacs-update" "emacs-hugo-build"))
(my/slack-register-team "twok-slack" '("lobby" "tech" "tokyo" "okinawa" "healthcare"))

(my/keymap-popup-define kp/slack-message-buffer-mode
  :description "Slack Message"
  :group "Select"
  "c" ("Channel" slack-channel-select)
  "m" ("DM" slack-im-select)
  "g" ("Group DM" slack-group-select)
  "r" ("Room" slack-select-rooms)
  "u" ("Unread rooms" slack-select-unread-rooms)

  :group "Edit"
  "e" ("Edit" slack-message-edit)
  "@" ("Reaction" slack-message-add-reaction)
  "t" ("Thread" slack-thread-show-or-create)
  "q" ("quote" slack-quote-and-reply)

  :group "Other"
  "G" ("Update group list" slack-group-list-update))

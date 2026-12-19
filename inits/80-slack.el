(el-get-bundle emacs-slack)

(slack-register-team
 :name "my-slack"
 :token (auth-source-pick-first-password  :host "my-slack" :user "me")
 :cookie (auth-source-pick-first-password :host "my-slack" :user "me^cookie")
 :full-and-display-names t
 :mark-as-read-immediately nil
 :subscibed-channels '("general" "random" "develop" "emacs-update" "emacs-hugo-build"))

(slack-register-team
 :name "twok"
 :token (auth-source-pick-first-password  :host "twok-slack" :user "me")
 :cookie (auth-source-pick-first-password :host "twok-slack" :user "me^cookie")
 :full-and-display-names t
 :mark-as-read-immediately nil
 :subscibed-channels '("lobby" "tech" "tokyo" "okinawa" "healthcare"))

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

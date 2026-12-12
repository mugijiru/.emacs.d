(my/keymap-popup-define kp/google
  :description "Google"
  :group "Current"
  "SPC" ("No Confirm" google-this-noconfirm)
  "RET" ("Auto"       google-this)
  "w"   ("Word"       google-this-word)
  "l"   ("Line"       google-this-line)
  "s"   ("Symbol"     google-this-symbol)
  "r"   ("Region"     google-this-region)
  "e"   ("Error"      google-this-error)

  :group "Feeling Lucky"
  "L" ("Lucky"      google-this-lucky-search)
  "i" ("Insert URL" google-this-lucky-and-insert-url)

  :group "Translate"
  "t" ("EN => JP" google-translate-at-point)
  "T" ("JP => EN" google-translate-at-point-reverse)

  :group "Other"
  "1" ("Rurema 3.1 Search"  engine/search-rurema-3.1)
  "2" ("Rurema 3.2 Search"  engine/search-rurema-3.2)
  "3" ("Rurema 3.3 Search"  engine/search-rurema-3.3)
  "0" ("Rails Search"       engine/search-rails)
  "S" ("RSpec Search"       engine/search-rspec)
  "g" ("GitHub Code Search" engine/search-github-code)

  :group "Tool"
  "W" ("Weather Forecasting" google-this-forecast))

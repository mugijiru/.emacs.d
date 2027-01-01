#!/bin/bash

set -euo pipefail

file="/tmp/straight-outdated-packages.txt"
current=$(date +%s)
script_dir=$(cd -- "$(dirname -- "$0")" && pwd)

if [ ! -e "$file" ] || [ $((current - $(stat -c "%Y" "$file"))) -gt 3600 ]; then
    emacs --batch -Q --eval "(setq user-emacs-directory \"${script_dir}/\")" \
          -l "${script_dir}/init-straight.el" \
          -l "${script_dir}/straight-update-check.el" \
          --eval "(my/straight-print-updates)" > "$file"
fi

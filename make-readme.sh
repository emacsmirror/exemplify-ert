#!/usr/bin/env bash

# SPDX-FileCopyrightText:  © flandrew
# SPDX-License-Identifier: GPL-3.0-or-later

code=$(cat <<EOF

  (require 'lisp-mnt)
  (require 'orgreadme-fy)
  (require 'ox)
  (message "Current directory is: %s" default-directory)
  (ormfy-make-new-readme "readme-template.org")

EOF
)

# I'm making it load init.el because, although slower, it otherwise might not
# find the paths for the requires. Change its path or adjust to your configs.

"${EMACS:-emacs}"                    \
    --batch                          \
    --load "$HOME/.emacs.d/init.el"  \
    --eval "(progn $code)" 2>&1

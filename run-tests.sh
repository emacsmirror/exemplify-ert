#!/usr/bin/env bash

# SPDX-FileCopyrightText:  © flandrew
# SPDX-License-Identifier: GPL-3.0-or-later

cd dev || { echo "Cannot cd to dev directory" >&2
            exit 1 ;}

"${EMACS:-emacs}"                        \
    --batch                              \
    --load "$HOME/.emacs.d/init.el"      \
    --load "../exemplify-ert.el"         \
    --load "examples.el"                 \
    --funcall ert-run-tests-batch-and-exit

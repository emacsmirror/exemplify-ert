;;; examples.el --- Examples/tests for Exemplify-ERT  -*- lexical-binding: t -*-

;; SPDX-FileCopyrightText:  © flandrew <https://keyoxide.org/191F5B3E212EF1E515C19918AF32B9A5C1CCCB2D>
;; SPDX-License-Identifier: GPL-3.0-or-later

;; This file is part of Exemplify-ERT, which is NOT part of GNU Emacs.

;; This program is free software: you can redistribute it and/or modify it
;; under the terms of the GNU General Public License as published by the Free
;; Software Foundation, either version 3 of the License, or (at your option)
;; any later version.
;;
;; This program is distributed in the hope that it will be useful, but WITHOUT
;; ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or
;; FITNESS FOR A PARTICULAR PURPOSE. For more details, see the full license at
;; either LICENSES/GPL-3.0-or-later.txt or <https://www.gnu.org/licenses/>.

;;; Commentary:
;;
;; Examples-slash-regression-tests for exemplify-ert functions.

;;;; Running the tests
;;
;;;;; From here
;;
;; To interactively run all examples as tests:
;;
;; 1. (eval-buffer)             ;<--C-x C-e
;;
;; 2. (ert "^exemplify-ert.*")  ;<--C-x C-e
;;    (See variable ‘ert-select-tests’ for other selectors, such as :new,
;;    :failed, etc.) Or: call it interactively:
;;     M-x ert and add:  "^exemplify-ert.*"
;;
;;;;; From the command line
;;
;; At the root of exemplify-ert, execute:
;;
;;   ./run-tests.sh
;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;



;;; Code:
;;;; Libraries

(require 'dash)
(require 'ert)
(require 'f)
(require 'exemplify-ert
         (->> (f-this-file)  f-parent  f-parent
              (f-expand "exemplify-ert")))


;;;; Examples

(exemplify-ert exemplify-ert-example->test
  (exemplify-ert-example->test  '((-uniq '(1 1 1 1 1 1)) => '(1)))
  => '(should (equal (-uniq '(1 1 1 1 1 1)) '(1)))

  (exemplify-ert-example->test  '((-reduce #'+ '(1 2 3 4 5 6)) => 21))
  => '(should (equal (-reduce #'+ '(1 2 3 4 5 6)) 21)))

(exemplify-ert exemplify-ert-approx=
  (exemplify-ert-approx= 3 3) => t)


;;;; Wrapping up

;; Local Variables:
;; coding:                        utf-8
;; mode:                          emacs-lisp
;; indent-tabs-mode:              nil
;; sentence-end-double-space:     nil
;; outline-regexp:                ";;;;* "
;; End:

;;; examples.el ends here

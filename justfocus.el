;;; justfocus.el --- Description -*- lexical-binding: t; -*-
;;
;; Copyright (C) 2025 jiale.liu
;;
;; Author: jiale.liu <im@liujiale.me>
;; Maintainer: jiale.liu <im@liujiale.me>
;; Created: September 07, 2025
;; Modified: September 07, 2025
;; Version: 0.0.1
;; Keywords: productivity, pomodoro, timer
;; Homepage: https://github.com/nailuoGG/justfocus
;; Package-Requires: ((emacs "24.3"))
;;
;; This file is not part of GNU Emacs.
;;
;;; Commentary:
;;
;; This package provides Emacs integration for the JustFocus macOS application.
;; It allows you to control JustFocus timers directly from Emacs.
;;
;;  Description
;;
;;; Code:

(defgroup justfocus nil
  "Emacs integration for JustFocus app."
  :group 'productivity
  :prefix "justfocus-")

(defcustom justfocus-app-name "JustFocus"
  "Name of the JustFocus application."
  :type 'string
  :group 'justfocus)

(defun justfocus-command (command)
  "Send COMMAND to JustFocus application.
COMMAND should be one of: 'pomodoro, 'short-break, 'long-break, or 'stop."
  (interactive
   (list (completing-read "JustFocus command: "
                          '("pomodoro" "short-break" "long-break" "stop")
                          nil t)))
  (let ((script (format "tell application \"JustFocus\"\nlaunch\n%s\nend tell"
                        (pcase command
                          ("pomodoro" "start pomodoro")
                          ("short-break" "short break")
                          ("long-break" "long break")
                          ("stop" "stop")))))
    (do-applescript script)))

;; Optional: Individual wrapper functions for convenience
(defun justfocus-pomodoro ()
  "Start JustFocus pomodoro timer."
  (interactive)
  (justfocus-command "pomodoro"))

(defun justfocus-short-break ()
  "Start JustFocus short break."
  (interactive)
  (justfocus-command "short-break"))

(defun justfocus-long-break ()
  "Start JustFocus long break."
  (interactive)
  (justfocus-command "long-break"))

(defun justfocus-stop ()
  "Stop JustFocus timer."
  (interactive)
  (justfocus-command "stop"))

(provide 'justfocus)
;;; justfocus.el ends here

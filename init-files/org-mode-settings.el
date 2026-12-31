;;; ...  -*- lexical-binding: t -*-

;;;###autoload
(defun my-org-reload (&optional uncompiled)
  (interactive)
  (org-reload t)
  (load "/home/earl/.config/emacs/init-files/org-mode-settings.el"))

(setopt custom-structure-templates
	'(("C" . "comment")
	  ("e" . "src elisp :results code")
	  ("E" . "src elisp :tangle yes")
	  ("j" . "src js")
	  ("h" . "src haskell")
	  ("s" . "src")
	  ("o" . "src org")
	  ("t" . "src typescript")))

(defun org-x-maybe-make-all-parent-headings-todos ()
  (org-get-entry))


(use-package org
  :mode ("\\.org\\'" . org-mode)
  :hook ((org-trigger . save-buffer)
	 (org-mode . flyspell-mode)
	 (org-mode . org-auto-tangle-mode)
	 (org-after-todo-statistics . org-x-summary-todo)
	 (org-after-todo-state-change-hook . org-x-maybe-make-all-parent-headings-todos))
  :bind (:map org-mode-map
	      ("C-c C-x `" . org-do-demote)
	      ("C-c C-x h" . org-insert-subheading)
	      ("C-c C-x j" . org-insert-todo-subheading)
	      ("C-c C-x t" . org-x-insert-test-function-todo-headlines)
	      ("C-c C-x T" . org-x-insert-update-test-function-todo-headlines)
	      ("C-c C-x '" . org-x-yank-last-javascript-list-as-subtodos))
  :config  (load "~/.config/emacs/init-files/org-tags")
  :custom (org-todo-keywords
	   '((sequence "TODO" "|" "DONE")
	     (sequence "WAITING" "TODO" "|" "DONE" "CANCELED")
	     (sequence "DO" "|" "DONE")
	     (sequence "LISTEN" "LISTENING" "|" "LISTENED")))
  (org-todo-keyword-faces
   '(("CANCELED" . "firebrick")
     ("DO" . "darkorange")
     ("WAITING" . "darkviolet")
     ("LISTEN" . "green")
     ("LISTENING" . "red")
     ("LISTENED" . "darkviolet")))
  (org-use-extra-keys t)
  (org-treat-insert-todo-heading-as-state-change t "log TODO creation")
  (org-log-into-drawer "LOGBOOK" "log into LOGBOOK drawer")
  (org-log-done 'time)
  (org-startup-align-all-tables nil)
  (org-startup-folded 'show2levels)
  (org-use-property-inheritance t)
  (org-display-custom-times nil)
  (org-structure-template-alist custom-structure-templates)
  (org-use-fast-todo-selection nil)
  (org-insert-heading-respect-content nil)
  (org-agenda-inhibit-startup t)
  (org-blank-before-new-entry '((heading . nil) (plain-list-item . nil))))

(defun maybe-reinitialize-folding ()
  (when-let* ((ext (file-name-extension (buffer-name)))
	      (_orgfile-p (equal ext "org")))
    (progn
      (message "Reverting and refolding %s"
	       (buffer-name))
      (org-mode))))

(add-hook 'after-revert-hook #'maybe-reinitialize-folding)

(use-package org-auto-tangle
  :after (org)
  :hook (org-mode . org-auto-tangle-mode))

(use-package org-table
  :after (org)
  :bind (:map org-mode-map
	      ("M-n" . org-table-copy-down))
  :custom ((org-table-duration-custom-format 'hh:mm
					     "format for the output of calc computations")
           (org-table-header-line-p nil)))

(use-package org-attach
  :after (org)
  :custom (org-attach-method 'l "set symbolic link as a default attachment method"))

(defun my-maybe-set-todo-state (state)
  (and state (not (equal state "TODO")) "TODO"))

(use-package org-clock
  :after (org)
  :config (plist-put org-clocktable-defaults :wstart 0)
  :custom ((org-clock-clocked-in-display 'both  "display clock in both mode-line and frame-title")
	   (org-clock-persist t "save the running clock when emacs is closed")
	   (org-clock-history-length 15)
	   (org-clock-in-switch-to-state #'my-maybe-set-todo-state)))

(use-package org-duration
  :after (org)
  :custom (org-duration-format (quote h:mm) "Duration format will always be hours:minutes"))

(use-package org-habit
  :after (org)
  :custom (add-to-list 'org-modules "org-habit" "add habits to org-modules")
  (org-habit-show-all-today t))

(setopt NO-EVAL-LANGS (list "elisp" "emacs-lisp"
			    "zsh" "sh"
			    "shell" "gnuplot"
			    "sqlite" "sqlite3"
			    "js"
			    "python"
			    "typescript"
			    "makefile" "Makefile"
			    "scheme" "Scheme"
			    "haskell" "Haskell"))

(defun my-org-confirm-babel-evaluate (lang _)
  "Custom function for org-confirm-babel.
If LANG is a member of `NO-EVAL-LANGS',
don't confirm before evaluation."
  (not (member lang NO-EVAL-LANGS)))

(use-package ob-core
  :after (org)
  :config (org-babel-do-load-languages
	   'org-babel-load-languages
	   '((emacs-lisp . t)
	     (sqlite . t)
	     (shell . t)
	     (js . t)
	     (typescript . t)
	     (org . t)
	     (scheme . t)
	     (haskell . t)
	     (makefile . t)))
  :custom ((org-confirm-babel-evaluate #'my-org-confirm-babel-evaluate)
	   (org-babel-temporary-directory "Documents/tmp/babel-DfPF9L")))

(use-package ob-emacs-lisp
  :after (org)
  :custom ((org-babel-default-header-args:emacs-lisp
	    '((:lexical . "t")))))

(use-package ob-js
  :after (org)
  :custom ((org-babel-js-cmd "node")
	   (org-babel-js-function-wrapper
	    "require('process').stdout.write(require('util').inspect(function(){%s\n}()));")))

(use-package ob-typescript
  :after (org)
  :custom ((org-babel-default-header-args:typescript '((:cmdline . "--noImplicitAny")))))

(setopt org-babel-tangle-lang-exts
	'(("emacs-lisp" . "el")
	  ("elisp" . "el")
	  ("typescript" . "ts")))

(add-hook 'org-babel-post-tangle-hook
	  (lambda ()
	    (delete-trailing-whitespace (point-min) (point-max))))

(use-package ox-org
  :after (org)
  :custom ((org-export-allow-bind-keywords t)
	   (org-export-with-tasks 'done)
	   (org-export-with-title nil)
	   (org-export-with-author nil)
	   (org-export-with-todo-keywords nil)
	   (org-export-with-timestamps nil)
	   (org-export-timestamp-file nil)
	   (org-export-with-statistics-cookies nil)))

(use-package org-capture
  :after (org)
  :bind (("C-c c" . org-capture))
  :config (load "~/.config/emacs/init-files/org-capture-templates.el"))

;; need to just start doing symlinking for all org-files
(setopt org-directories '("~/org"
			  "~/.config/emacs/not-ready-for-primetime"
			  "~/.config/emacs/init-files"
			  "~/.config/emacs/lib/generate"
			  "~/.config/emacs/lib/ox-org-readme"
			  "~/.config/emacs/lib/org-time-tracker-mode"
			  "~/.config/emacs/lib/orgtbl-major-mode"
			  "~/.config/emacs/lib/org-x"
			  "~/.config/emacs/lib/quickcheck.el"
			  "~/.config/emacs/lib/fun-find"
			  "~/.config/emacs/lib/seq-extras"
			  "~/.config/emacs/lib/org-pomodoro"
			  "~/.config/emacs/lib/org-eldoc"))
(setopt agenda-file "~/.config/emacs/init-files/org-agenda-files.org")

(use-package org-agenda
  :after (org)
  :bind (("C-c a" . org-agenda))
  :custom ((org-agenda-files agenda-file)
	   (org-agenda-start-with-log-mode t)
	   (org-agenda-start-on-weekday 0)
	   (org-agenda-skip-unavailable-files t)))

(use-package ol
  :after (org)
  :bind (("C-c o" . 'org-store-link))
  :custom ((org-link-file-path-type 'absolute)
	   (org-link-default-file-link-description 'filename)))

(use-package org-id
  :after (org)
  :custom
  (org-id-link-to-org-use-id t))

(use-package org-src
  :after (org)
  :custom ((org-edit-src-content-indentation 0)
	   (org-src-ask-before-returning-to-edit-buffer nil))
  :init (add-to-list 'org-src-lang-modes
		     '("typescript" . typescript-ts)))

(load "~/.config/emacs/lib/org/testing/org-test.el")

(defun save-buffer-if-file ()
  (when (buffer-file-name)
    (save-buffer)))

(use-package org-pomodoro
  :after (org)
  :commands (org-pomodoro)
  :bind ("M-C-o" . org-pomodoro)
  :hook ((org-pomodoro-finished . save-buffer-if-file)
	 (org-pomodoro-started . save-buffer-if-file)
	 (org-pomodoro-break-finished . save-buffer-if-file))
  :custom
  (org-pomodoro-length 20)
  (org-pomodoro-short-break-length 5)
  (org-pomodoro-clock-break nil)
  (org-pomodoro-long-break-length 20)
  (org-pomodoro-manual-break nil)
  (org-pomodoro-alert-style 'libnotify)
  (org-pomodoro-keep-killed-pomodoro-time t)
  (org-pomodoro-long-break-frequency 4))

(use-package orgtbl-major-mode
  :after (org)
  :mode ("\\.orgtbl\\'" . orgtbl-major-mode)
  :custom (orgtbl-major-mode-save-on-edit-special-finish t))

(use-package org-time-tracker-mode
  :after (org)
  :hook (orgtbl-major-mode . org-time-tracker-mode))

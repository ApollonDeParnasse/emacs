(setopt custom-structure-templates
	'(("a" . "export ascii")
	  ("C" . "comment")
	  ("c" . "src c")
	  ("e" . "src elisp :results code")
	  ("E" . "src elisp :tangle yes")
	  ("j" . "src js")
	  ("h" . "src haskell")
	  ("s" . "src")
	  ("t" . "src typescript")))  	  

(defun org-summary-todo (n-done n-not-done)
  (message "done: %s not done: %s" n-done n-not-done)
  (when (= n-not-done 0)
    (org-todo "DONE")))


(use-package org
  :mode ("\\.org\\'" . org-mode)
  :hook ((org-trigger . save-buffer)
	 (org-mode . flyspell-mode)
	 (org-mode . org-auto-tangle-mode)
	 (org-after-todo-statistics . org-summary-todo))
  :config  (load "~/.config/emacs/init-files/org-tags")
  :custom (org-todo-keywords
	    '((sequence "TODO" "|" "DONE")
	      (sequence "WAITING" "TODO" "|" "DONE" "CANCELED")
	      (sequence "DO" "|" "DONE")))
	   (org-todo-keyword-faces
	    '(("CANCELED" . "firebrick")
	      ("DO" . "darkorange")
	      ("WAITING" . "darkviolet")))
	   (org-use-extra-keys t)
	   (org-treat-insert-todo-heading-as-state-change t "log TODO creation")    
	   (org-log-into-drawer "LOGBOOK" "log into LOGBOOK drawer")
	   (org-log-done 'time)    
	   (org-startup-align-all-tables t)
	   (org-startup-folded 'show2levels)
	   (org-use-property-inheritance t)
	   (org-structure-template-alist custom-structure-templates)
	   (org-use-fast-todo-selection nil))

(use-package org-auto-tangle
  :after (org)
  :hook (org-mode . org-auto-tangle-mode))

(use-package org-table
  :after (org)
  :bind (:map org-mode-map
	      ("M-n" . org-table-copy-down))
  :custom ((org-table-duration-custom-format 'hh:mm "format for the output of calc computations")
      (org-table-header-line-p 'nil)))

(use-package org-attach
  :after (org)
  :custom (org-attach-method 'l "set symbolic link as a default attachment method"))

(use-package org-clock
  :after (org)
  :config (plist-put org-clocktable-defaults :wstart 0)
  :custom (org-clock-clocked-in-display 'both  "display clock in both mode-line and frame-title")
  (org-clock-persist t "save the running clock when emacs is closed"))

(use-package org-duration
  :after (org)
  :custom (org-duration-format (quote h:mm) "Duration format will always be hours:minutes"))

(use-package org-habit
  :after (org)
  :custom (add-to-list 'org-modules "org-habit" "add habits to org-modules")
  (org-habit-show-all-today t))

(defun my-org-confirm-babel-evaluate (lang body)
  "Custom function for org-confirm-babel. Contains of
     a set of functions that don't need confirmation
     for evaluation"
  (let ((langs (list "elisp" "emacs-lisp"
  		     "zsh" "sh"
  		     "shell" "gnuplot"
  		     "sqlite" "sqlite3"
  		     "js" 
		   "typescript"
  		     "makefile" "Makefile"
  		     "scheme" "Scheme"
  		     "haskell" "Haskell")))
    (not (member lang langs))))

(use-package ob-core
  :after (org)
  :config (org-babel-do-load-languages
  	   'org-babel-load-languages (quote ((emacs-lisp . t)
  					     (sqlite . t)
  					     (shell . t)
  					     (js . t)
					     (typescript . t)
  					     (org . t)
  					     (scheme . t)
  					     (haskell . t)  						
  					     (makefile . t))))
  :custom ((org-confirm-babel-evaluate #'my-org-confirm-babel-evaluate)
	   (org-babel-temporary-directory "Documents/tmp/babel-DfPF9L")))

(use-package ob-emacs-lisp
  :after (org)
  :custom ((org-babel-default-header-args:emacs-lisp '((:lexical . "t")))))

(use-package ob-js
  :after (org)
  :custom ((org-babel-js-cmd "node")
	   (org-babel-js-function-wrapper
	    "require('process').stdout.write(require('util').inspect(function(){%s\n}()));")))

(use-package ob-typescript
  :after (org)
  :custom ((org-babel-default-header-args:typescript '((:cmdline . "--noImplicitAny")))))

(use-package org-capture
  :after (org)
  :bind (("C-c c" . org-capture))
  :config (load "~/.emacs.d/init-files/org-capture-templates"))

(setopt org-directories '("~/org"
			  "~/.config/emacs/not-ready-for-primetime"  			  
			  "~/.config/emacs/init-files"
			  "~/.config/emacs/lib/quickcheck.el"
			  "~/.config/emacs/lib/org-time-tracker"
			  "~/.config/emacs/lib/org-pomodoro"))

(setopt org-files (flatten-list (mapcar (lambda (directory) (directory-files-recursively directory "\.org$"))
					org-directories)))
(use-package org-agenda
  :after (org)
  :bind (("C-c a" . org-agenda))
  :custom (org-agenda-files org-files)
  (org-agenda-start-with-log-mode t)
  (org-agenda-start-on-weekday 0))

(defun save-on-finish ()
  (when (buffer-file-name)
    (save-buffer)))

(use-package org-pomodoro
  :after (org)
  :commands (org-pomodoro)
  :bind ("M-C-o" . org-pomodoro)
  :hook ((org-pomodoro-finished . save-on-finish)
	 (org-pomodoro-started . save-on-finish)
	 (org-pomodoro-break-finished . save-on-finish))
  :custom
  (org-pomodoro-length 20)
  (org-pomodoro-short-break-length 5)
  (org-pomodoro-clock-break nil)
  (org-pomodoro-long-break-length 20)
  (org-pomodoro-manual-break t)
  (org-pomodoro-keep-killed-pomodoro-time t))

(use-package org-ml
  :after (org))

(defun insert-file-link-description (file _)
  (print "Inserting file link")
  (file-name-with-extension (cadr (string-split file ":"))))

(use-package ol
  :after (org)
  :bind (("C-c o" . 'org-store-link))
  :custom ((org-link-file-path-type 'absolute))
  :config (org-link-set-parameters "file" :insert-description #'insert-file-link-description))

(use-package org-id
  :after (org)    
  :custom
  (org-id-link-to-org-use-id t))

(setq auto-mode-alist (add-to-list 'auto-mode-alist (cons "\\.orgtbl\\'" #'orgtbl-major-mode)))

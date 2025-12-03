(menu-bar-mode -1)
(tool-bar-mode -1)
(scroll-bar-mode -1)
(show-paren-mode 1)
(line-number-mode 1)
(column-number-mode 1)  
(setopt warning-minimum-level :emergency
	gc-cons-threshold 1000000
	  inhibit-startup-message t
	  create-lockfiles nil
	  ;; don't ask for confirmation when opening symlinked file
	  vc-follow-symlinks t
	  ;; for tramp
	  vc-handled-backends '(SVN Git)
	  remote-file-name-inhibit-locks t
	  use-short-answers t
	  lexical-binding t
	  explicit-shell-file-name "/usr/bin/zsh"
	  delete-by-moving-to-trash t
	  ring-bell-function 'ignore)

(put 'upcase-region 'disabled nil)
(put 'downcase-region 'disabled nil)

(use-package ibuffer
  :bind (("C-x C-b" . 'ibuffer))
  :custom ((ibuffer-use-other-window 't)))

(use-package cus-edit
  :custom
  (custom-file null-device "Don't store customizations"))

(use-package frame
  :custom
  (initial-frame-alist
	 '((top . 1) (left . 1) (width . 200) (height . 60))))

(use-package dired
  :bind (:map dired-mode-map
	      ("C-c C-x a" . 'org-attach-dired-to-subtree))
  :custom ((dired-recursive-deletes t)
	     (dired-vc-rename-file t)
	     (dired-create-destination-dirs 'ask)))

(use-package project
  :custom ((project-buffers-viewer 'project-list-buffers-ibuffer)
	   (project-mode-line t)))

(use-package info
  :bind (("C-h i" . 'info-other-window)))

(use-package multiple-cursors
  :bind (("C-S-c C-S-c" . 'mc/edit-lines)
	 ("C-S->" . 'mc/mark-next-like-this)
	 ("C-S-<" . 'mc/mark-previous-like-this)
	 ("C-c C-<" . 'mc/mark-all-like-this)))

;;; ...  -*- lexical-binding: t -*-

(menu-bar-mode -1)
(tool-bar-mode -1)
(scroll-bar-mode -1)
(line-number-mode 1)
(column-number-mode 1)
(setopt warning-minimum-level :emergency
	gc-cons-threshold 1000000
	inhibit-startup-message t
	create-lockfiles nil
	vc-follow-symlinks t
	vc-handled-backends '(SVN Git)
	remote-file-name-inhibit-locks t
	use-short-answers t
	lexical-binding t
	case-fold-search nil
	explicit-shell-file-name "/home/earl/.guix-profile/bin/zsh"
	delete-by-moving-to-trash t
	ring-bell-function 'ignore
	native-comp-jit-compilation t
	enable-local-variables :all
	save-interprogram-paste-before-kill t
	initial-buffer-choice "~/org/la-mentale.org"
	completion-auto-select nil
	completions-format 'vertical
	current-time-list nil)

(global-auto-revert-mode)
(electric-indent-mode)
(put 'upcase-region 'disabled nil)
(put 'downcase-region 'disabled nil)

(load-theme 'manoj-dark t)

(defconst FILES-TO-IGNORE
  (list "test-org.el"))

(cl-defun maybe-delete-trailing-whitespace (&optional (files-to-ignore FILES-TO-IGNORE))
  (let ((current-file (file-name-nondirectory buffer-file-name)))
    (unless (member current-file FILES-TO-IGNORE)
      (delete-trailing-whitespace))))

(add-hook 'before-save-hook #'maybe-delete-trailing-whitespace)

(use-package emacs
  :bind (("C-c C-x C-j" . #'org-clock-goto)))

(repeat-mode)

(use-package minibuffer
  :custom ((minibuffer-visible-completions 't)))

(use-package text-mode
  :hook visual-line-mode)

(use-package avoid
  :custom (mouse-avoidance-mode 'banish))

(use-package paren
  :custom ((show-paren-context-when-offscreen nil)
	   (show-paren-style 'parenthesis))
  :init (show-paren-mode 1))

(use-package ibuffer
  :bind (("C-x C-b" . 'ibuffer))
  :init (add-hook 'ibuffer-hook #'ibuffer-auto-mode)
  :custom ((ibuffer-use-other-window 't)))

(use-package cus-edit
  :custom
  (custom-file null-device "Don't store customizations"))

(use-package frame
  :custom
  (initial-frame-alist
   '((top . 1) (left . 1) (width . 200) (height . 60))))

(defun dired-add-filename-to-kill-ring ()
  (interactive)
  (kill-new (dired-get-filename)))

(use-package dired
  :bind (:map dired-mode-map
	      ("C-c l" . dired-add-filename-to-kill-ring)
	      ("C-c C-x a" . 'org-attach-dired-to-subtree))
  :custom ((dired-recursive-deletes t)
	   (dired-vc-rename-file t)
	   (dired-create-destination-dirs 'ask)
	   (dired-auto-revert-buffer t)))

(use-package project
  :custom ((project-buffers-viewer 'project-list-buffers-ibuffer)
	   (project-mode-line nil)
	   (project-vc-merge-submodules nil)))

(defun maybe-start-guix-container ())
(add-hook 'shell-mode-hook #'maybe-start-guix-container)

(use-package info
  :bind (("C-h i" . 'info-other-window)))

(use-package multiple-cursors
  :demand t
  :bind (("C-S-c C-S-c" . 'mc/edit-lines)
	 ("C-S->" . 'mc/mark-next-like-this)
	 ("C-S-<" . 'mc/mark-previous-like-this)
	 ("C-c C-<" . 'mc/mark-all-like-this)))

(use-package flyspell
  :custom ((flyspell-delay-use-timer t)
	   (flyspell-large-region 500)))

;;; init.el --- user-init-file                    -*- lexical-binding: t -*-
;;; Early birds
(progn ;     startup
  (defvar before-user-init-time (current-time)
    "Value of `current-time' when Emacs begins loading `user-init-file'.")
  (message "Loading Emacs...done (%.3fs)"
           (float-time (time-subtract before-user-init-time
                                      before-init-time)))
  (setq user-init-file (or load-file-name buffer-file-name)
	user-emacs-directory (file-name-directory user-init-file))
  (message "Loading %s..." user-init-file)
  (setq inhibit-startup-buffer-menu t
	inhibit-startup-screen t
	inhibit-startup-echo-area-message "locutus"
	initial-buffer-choice t
	initial-scratch-message "")
  (when (fboundp 'scroll-bar-mode)
    (scroll-bar-mode 0))
  (when (fboundp 'tool-bar-mode)
    (tool-bar-mode 0))
  (menu-bar-mode 0))


(eval-and-compile ; `exec-path-from-shell'
  (add-to-list 'load-path (expand-file-name "lib/exec-path-from-shell" user-emacs-directory))
  (require 'exec-path-from-shell)
  (exec-path-from-shell-initialize))

(eval-and-compile ; `borg'
  (add-to-list 'load-path (expand-file-name "lib/borg" user-emacs-directory))
  (require 'borg)
  (borg-initialize))

(eval-and-compile ; `use-package'
  (setopt use-package-enable-imenu-support t)
  (setopt use-package-verbose t)
  (require 'use-package))

(use-package compat)

(use-package eieio)

(use-package auto-compile
  :custom
  ((auto-compile-display-buffer               nil)
   (auto-compile-mode-line-counter            t)
   (auto-compile-source-recreate-deletes-dest t)
   (auto-compile-toggle-deletes-nonlib-dest   t)
   (auto-compile-update-autoloads             t)))

(use-package epkg
  :defer t
  :custom
  ((epkg-repository
    (expand-file-name "var/epkgs/" user-emacs-directory))
   (epkg-database-connector 'sqlite-builtin)))

(use-package custom
  :no-require t)

(use-package server
  :functions (server-running-p)
  :config (or (server-running-p) (server-mode)))

(progn ;     startup
  (message "Loading early birds...done (%.3fs)"
           (float-time (time-subtract (current-time)
                                      before-user-init-time))))

;;; Long tail

(use-package cond-let
  :config
  (font-lock-add-keywords 'emacs-lisp-mode cond-let-font-lock-keywords t))

(use-package diff-hl
  :custom (diff-hl-draw-borders nil)
  :config
  (global-diff-hl-mode)
  (add-hook 'magit-post-refresh-hook 'diff-hl-magit-post-refresh t))

(use-package dired
  :defer t
  :custom (dired-listing-switches "-alh"))

(use-package eldoc
  :config (global-eldoc-mode))

(progn ;    `isearch'
  (setq isearch-allow-scroll t))

(use-package paren
  :config (show-paren-mode))

(use-package prog-mode
  :hook global-prettify-symbols-mode)

(use-package recentf
  :demand t
  :config (add-to-list 'recentf-exclude "^/\\(?:ssh\\|su\\|sudo\\)?x?:"))

(use-package savehist
  :config (savehist-mode))

(use-package saveplace
  :config (save-place-mode))


;;; Tequila worms

(progn ;     startup
  (message "Loading %s...done (%.3fs)" user-init-file
           (float-time (time-subtract (current-time)
                                      before-user-init-time)))
  (add-hook 'after-init-hook
            (lambda ()
              (message
               "Loading %s...done (%.3fs) [after-init]" user-init-file
               (float-time (time-subtract (current-time)
                                          before-user-init-time))))
            t))

(let* ((file-regex "\.el$")
       (init-files-directory "init-files")
       (init-files-folder (file-name-concat user-emacs-directory init-files-directory))
       (first-list (directory-files init-files-folder 't file-regex))
       (init-files (mapcar #'file-name-sans-extension first-list)))
  (mapc #'load init-files))

;; Local Variables:
;; indent-tabs-mode: nil
;; End:
;;; init.el ends here

;;; ...  -*- lexical-binding: t -*-

(use-package magit
  :defer t
  :bind (("C-c C-g" . magit-status)
	 ("C-c p" . magit-push-to-remote))
  :commands (magit-add-section-hook)
  :config (magit-add-section-hook 'magit-status-sections-hook
				  'magit-insert-modules
				  'magit-insert-stashes
				  'append))

(use-package dash
  :ensure t
  :config (global-dash-fontify-mode)
  :custom (with-eval-after-load 'info-look
	    (dash-register-info-lookup)))

(use-package srefactor
  :defer t)
(use-package srefactor-lisp
  :defer t)

(use-package auto-compile
  :defer t
  :hook emacs-lisp-mode)

(use-package eldoc
  :hook emacs-lisp-mode)

(use-package generate)

(use-package spray
  :custom ((spray-height 500)
	   (spray-margin-left 18)
	   (spray-margin-top 4)))
(global-set-key (kbd "<f6>") 'spray-mode)

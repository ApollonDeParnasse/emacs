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
  :config (global-dash-fontify-mode)
  :custom (with-eval-after-load 'info-look
  (dash-register-info-lookup)))

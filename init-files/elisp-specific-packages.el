(use-package magit
  :bind (("C-c C-g" . magit-status)
	  ("C-c p" . magit-push-to-remote)))

(use-package dash
  :custom (with-eval-after-load 'info-look
  (dash-register-info-lookup)))

;; (use-package s)

;; (use-package exec-path-from-shell)

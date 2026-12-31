;;; ...  -*- lexical-binding: t -*-

(use-package css-mode
  :mode "\\.css\\'"
  :custom (css-indent-offset 2))

(use-package haskell-mode
  :defer t
  :mode "\\.hs\\'"
  :interpreter "haskell")

(setopt lang-sources
	(list
	 (cons 'typescript '("https://github.com/tree-sitter/tree-sitter-typescript"))
	 (cons 'javascript '("https://github.com/tree-sitter/tree-sitter-javascript"))
	 (cons 'jsdoc '("https://github.com/tree-sitter/tree-sitter-jsdoc"))
	 (cons 'html '("https://github.com/tree-sitter/tree-sitter-html"))
	 (cons 'rust '("https://github.com/tree-sitter/tree-sitter-rust"))))

(use-package treesit
  :custom (treesit-language-source-alist lang-sources))

(use-package js-mode
  :mode "\\.js\\'"
  :custom (js-indent-level 2))

(use-package rust-ts-mode
  :defer t
  :mode "\\.rs\\'"
  :custom (rust-ts-mode-indent-offset 8))

(use-package html-ts-mode
  :mode "\\.html\\'")

(use-package typescript-ts-mode
  :mode "\\.ts\\'"
  :custom (typescript-ts-mode-indent-offset 2))

(use-package tsx-ts-mode
  :mode "\\.tsx\\'")

(use-package json-ts-mode
  :mode "\\.json\\'")

(use-package flycheck
  :hook (after-init-hook . global-flycheck-mode))

(use-package flymake
  :custom ((flymake-no-changes-timeout 1)))

(setopt js-eglot-options
	'(((js-mode :language-id javascript)
	   (tsx-ts-mode :language-id tsx)
	   (typescript-ts-mode :language-id typescript))
	  . ("typescript-language-server" "--stdio")))

(use-package eglot
  :hook ((typescript-ts-mode . eglot-ensure)
	 (tsx-ts-mode . eglot-ensure)
	 (js-mode . eglot-ensure)
	 (rust-mode . eglot-ensure))
  :bind (:map eglot-mode-map
	      ("C-c d" . eldoc)
	      ("C-c e" . flymake-show-buffer-diagnostics)
	      ("C-c f" . eglot-format-buffer)
	      ("C-c r" . eglot-code-actions))
  :custom
  (add-to-list 'project-vc-extra-root-markers "tsconfig.json")
  (eglot-events-buffer-config '(:size 0 :format full))
  (eglot-ignored-server-capabilities '(:hoverProvider
				       :referencesProvider
				       :documentHighlightProvider
				       :documentOnTypeFormattingProvider
				       :documentSymbolProvider
				       :workspaceSymbolProvider
				       :documentLinkProvider
				       :renameProvider
				       :colorProvider
				       :inlayHintProvider
				       :foldingRangeProvider
				       :executeCommandProvider))
  (add-to-list 'eglot-server-programs js-eglot-options))

(use-package ispell
  :hook (text-mode . ispell-minor-mode)
  :custom (ispell-dictionary "english"))

(use-package flyspell
  :hook (text-mode . flyspell-mode))

(use-package magit
  :hook (prog-mode . magit-auto-revert-mode))

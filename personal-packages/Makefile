EMACS ?= emacs
SELECTOR ?= (tag :org)
ERT = "(ert-run-tests-batch-and-exit)"
ERTWITHSELECTOR = "(ert-run-tests-batch-and-exit '$(SELECTOR))"


SCRATCH = ~/.emacs.d/personal-packages/scratch-file

# dependencies
DASH = ~/.emacs.d/straight/repos/dash.el/dash.el
HT = ~/.emacs.d/straight/repos/ht.el/ht.el


test-org-functions: ## test-runner for org-functions
test-org-functions:
	$(EMACS) --batch -l $(DASH) \
		 -l $(SCRATCH) \


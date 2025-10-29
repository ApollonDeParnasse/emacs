(let* ((emacs-directory "~/.config/emacs")         
	 (parent-directory "personal-packages")
	 (folder "utilities")
	 (utilities-directory (file-name-concat emacs-directory parent-directory folder))
	 (files (list "data-structure-utilities" "date-utilities"))
	 (filenames (mapcar (lambda (file)
			      (file-name-concat utilities-directory file))
			    files)))
	  (mapc 'load filenames))

;; (defun org-table-to-hash-table-with-iso-formatter (table)    
;;   (org-table-to-hash-table #'iso-timestamp-formatter table))

;; (defun org-table-totals-for-date-range (table)
;;   "Create a table where the first column is a day and second column is the sum for that day"
;;   (funcall (pipe #'org-table-to-hash-table-with-iso-formatter #'hash-table-to-list-of-lists) table))

;; (defun org-table-average-for-date-range (header table)
;;   (let* ((table-header (concat "Average" "\s" header)))
;;     (funcall (pipe #'org-table-to-hash-table-with-iso-formatter
;; 	       #'hash-table-to-list-of-lists
;; 	       (apply-partially #'mapcar #'tail)
;; 	       #'seq-average
;; 	       (apply-partially #'list table-header))
;; 	       table)))

(defun org-link-creator (file)
	(format "** [[file:%s][%s]]\n" file file))

(defun directory-to-table-of-contents (directory file-extension)
  (let*((file-regex (concat "\\" file-extension "$"))
	  (files (directory-files directory nil file-regex))
	  (file-list (sort files #'string<))
	  (table-header "* Table des matières\n")
	  (file-links (mapconcat #'org-link-creator  file-list))
	  (table-of-contents (mapconcat #'identity (list table-header file-links))))
	table-of-contents))

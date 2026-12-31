;;; ...  -*- lexical-binding: t -*-

(setopt la-vie (list "la-vie"
		     '("la-programmation"
		       "la-lecture"
		       "slop"
		       "le-travail")))

(setopt la-lecture (list "la-lecture"
			 '("l'Informatique"
			   "la-combinatoire"
			   "la-théories-des-graphes"
			   "la-théories-des-nombres"
			   "the-manager"
			   "code"
			   "elisp"
			   "javascript"
			   "haskell"
			   "async"
			   "ui")))
(setopt mode-de-lecture (list "voix" "esprit"))

(cl-defun create-tag-group ((tag-list-name tag-list))
  (append (list (list :startgrouptag))
	  (list (list tag-list-name))
	  (list (list :grouptags))
	  (mapcar #'list tag-list)
	  (list (list :endgrouptag))))

(setopt org-tag-alist (mapcan #'create-tag-group (list la-lecture la-vie)))

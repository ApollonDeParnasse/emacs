(let* ((parent-directory (file-name-directory (or load-file-name buffer-file-name)))
	  (file-name "date-utilities"))
    (load (file-name-concat parent-directory file-name)))
(require 'dash)
(require 'time-date)

(ert-deftest get-date-format-string-test ()
  :tags '(:org)
  (let* ((format-string-names (list "hour" "day" "weekday" "week" "month" "year" "iso"))
	 (formatters (list "%H" "%m/%d/%Y" "%A" "%U" "%B" "%Y" "%F"))
	 (test-cases (-zip-pair format-string-names formatters)))
    (map-do (lambda (format-string-name expected-answer)
	      (should (string= (get-date-format-string format-string-name) expected-answer))
	      )
	    test-cases)))

(ert-deftest timestamp-formatter-test ()
"test timestamp-formatter"
:tags '(:org)
(let ((test-cases (list
		     (cons (list "%H" "<2024-07-04 Thu 13:31>") "13")
		     (cons (list "%m-%d-%Y" "<2024-05-19 Sun>") "05-19-2024")
		     (cons (list "%A" "<2024-06-28 Fri>") "Friday")
		     (cons (list "%U" "<2024-06-25 Tue 16:24>") "25")
		     (cons (list "%B" "<2024-07-04 Thu 13:31>") "July")
		     (cons (list "%Y" "<2024-07-04 Thu 13:31>") "2024")
		     (cons (list "%F" "<2024-07-04 Thu 13:31>") "2024-07-04"))))
   (map-do (lambda (test-case answer)
	       (should (string= (apply #'timestamp-formatter test-case) answer))
	       ) test-cases)))

(ert-deftest get-timestamp-format-function-test ()
  :tags '(:org)
  (let (
	    (test-cases (list
	     (cons "hour" (cons "<2024-07-04 Thu 13:31>" "13"))
	     (cons "day" (cons "<2024-05-19 Sun>" "05/19/2024"))
	     (cons "weekday" (cons "<2024-06-28 Fri>" "Friday"))
	     (cons "week" (cons "<2024-06-25 Tue 16:24>" "25"))
	     (cons "month" (cons "<2024-07-04 Thu 13:31>" "July"))
	     (cons "year" (cons "<2024-07-04 Thu 13:31>" "2024"))
	     (cons "iso" (cons "<2025-04-24 Thu 13:31>" "2025-04-24")))))
	(map-do (lambda (format-string test)
		  (should (string= (funcall (get-timestamp-format-function format-string) (car test)) (cdr test))))
		test-cases)))

(ert-deftest format-list-of-date-strings-test ()
  :tags '(:org)
  (let* (
	   (test-arguments-one (list "<2024-05-19 Sun>" "<2024-05-21 Tue>")			  
	   )
	   (answer-one '((26185 34640)
			(26188 10832)))
	   (test-arguments-two (list "<2024-05-20 Mon>" "<2024-05-28 Tue>")			  
	   )
	   (answer-two '((26186 55504)
			 (26197 25808)))
	   (test-arguments-three (list "<2024-05-19 Sun>" "<2024-06-19 Wed>")			  
	   )
	   (answer-three '((26185 34640)
			   (26226 26064)))
	   (test-cases (list
		       (cons test-arguments-one answer-one)
		       (cons test-arguments-two answer-two)
		       (cons test-arguments-three answer-three)
		       )
	    )
	   )
    (map-do (lambda (test-dates expected-answer)
		(let (
		       (actual-answer (format-list-of-date-strings test-dates))
		       )
		  (should (equal actual-answer expected-answer))
		  )
		)
     test-cases)

	)
    )

(ert-deftest get-next-iso-day-test ()
  :tags '(:org)
  (let* (
	   (test-one "2024-01-01")
	   (answer-one "2024-01-02")
	   
	   (test-two "2023-06-30")
	   (answer-two "2023-07-01")

	   (test-three "2025-12-31")
	   (answer-three "2026-01-01")
	   
	   (tests (list test-one test-two test-three))
	   (answers (list answer-one answer-two answer-three))
	   (test-cases (-zip-pair tests answers)))
    
    (map-do (lambda (test-date expected-date)
	      (should (string-equal (get-next-iso-day test-date) expected-date)))
     test-cases)))

(ert-deftest get-iso-dates-in-iso-date-range-test ()
  :tags '(:org)
  (let* (
	   (test-arguments-one (list "2024-05-19" "2024-05-21"))
	   (answer-one (list "2024-05-19" "2024-05-20" "2024-05-21"))

	   (test-arguments-two (list "2025-01-01" "2025-01-06"))
 	   (answer-two (list "2025-01-01" "2025-01-02" "2025-01-03"
			     "2025-01-04" "2025-01-05" "2025-01-06"))
	   
	   (test-arguments-three (list "2020-07-01" "2020-07-21"))
   	   (answer-three (list "2020-07-01" "2020-07-02" "2020-07-03"
			     "2020-07-04" "2020-07-05" "2020-07-06"
			     "2020-07-07" "2020-07-08" "2020-07-09"
			     "2020-07-10" "2020-07-11" "2020-07-12"
			     "2020-07-13" "2020-07-14" "2020-07-15"
			     "2020-07-16" "2020-07-17" "2020-07-18"
			     "2020-07-19" "2020-07-20" "2020-07-21"))
	  (test-cases (list
		       (cons test-arguments-one answer-one)
		       (cons test-arguments-two answer-two)
		       (cons test-arguments-three answer-three)
		       )))
    (map-do (lambda (test-arguments expected-range)
		(let ((actual-range (funcall #'get-iso-dates-in-iso-date-range test-arguments)))
		  (should (equal actual-range expected-range))))
     test-cases)))

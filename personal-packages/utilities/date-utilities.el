(let* ((parent-directory (file-name-directory (or load-file-name buffer-file-name)))
	  (file-name "data-structure-utilities"))
    (load (file-name-concat parent-directory file-name)))
  (require 'dash)
  (require 'time-date)

(defconst one-day (make-decoded-time :day 1))
(defconst iso "%F")
(defconst date-format-strings-map (list (cons "hour" "%H")
					  (cons "day" "%m/%d/%Y")
					  (cons "weekday" "%A")
					  (cons "week" "%U")
					  (cons "month" "%B")
					  (cons "year" "%Y")
					  (cons "iso" "%F"))
  "alist of date format strings")

(defun get-date-format-string (format-string-name)
	(let ((format-string-names (map-keys date-format-strings-map)))
	(unless (member format-string-name format-string-names)
	   (user-error "Please pass a valid date format-string-name"))
	(alist-get format-string-name date-format-strings-map  nil nil 'equal)))


(defun get-timestamp-format-function (format-string-name)
      (apply-partially #'timestamp-formatter (get-date-format-string format-string-name)))

(defun format-list-of-date-strings (list-of-string-dates)
  (mapcar #'date-to-time list-of-string-dates))

(defun timestamp-formatter (formatter timestamp)
    (format-time-string formatter (date-to-time timestamp)))

(defun iso-timestamp-formatter (timestamp)
    (timestamp-formatter iso timestamp))

(defun iso-format-time-string (time-string)
    (format-time-string iso time-string))

(defun iso-format-list-of-time-strings (time-strings)
  (mapcar #'iso-format-time-string time-strings))

(defun get-next-iso-day (day)
  "Get next day in iso format"
  (funcall (pipe #'parse-time-string
		 (-rpartial #'decoded-time-add one-day)
		 #'encode-time
		 #'iso-format-time-string)
	       day))

(cl-defun get-iso-dates-in-iso-date-range ((start end))
  "Get all dates in range in iso format"
  (let* ((days (days-between end start))
	 (days-to-add (+ 1 days)))
    (-iterate #'get-next-iso-day start days-to-add)))

(require 'dash)

(defun weibull-failure-rate (shape scale time)
  "Estimate failure rate using weibull distribution, scale been
  thought of as the minimum amount of time we will need to determine
  if success or failure is possible"
  (-let (((float-shape float-scale float-time) (mapcar #'float (list shape scale time))))
    (* (/ float-shape float-scale) (expt (/ float-time float-scale) (1- float-shape)))))

(defun org-dblock-write:weibull-failure-rate (params)
  (-let  (((&plist :shape shape :scale scale :time time) params))
    (insert (format "%s" (weibull-failure-rate shape scale time)))))

(cl-defun non-zero-bounded-modular-addition ((range-min range-max) increase current-number)
  (when (>= range-min range-max)
    (user-error "range-min %d is not less than range-max %d" range-min range-max))
  (let* ((range-size (- range-max range-min))
	 (adjusted-increase (mod increase range-size))
	 (current-number-index (- current-number range-min))
	 (adjusted-current-number-index (mod current-number-index range-size))
	 (new-number-index (mod (+ adjusted-current-number-index adjusted-increase) range-size))
	 (new-number (+ range-min new-number-index)))
  new-number))

(defalias 'numbers-equal #'=)

(defalias 'not-equal #'/=)

(defalias 'less-than #'<)

(defalias 'less-than-or-equal #'<=)

(defalias 'greater-than #'>)

(defalias 'greater-than-or-equal #'>=)

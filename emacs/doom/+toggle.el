;;; +toggle.el -*- lexical-binding: t; -*-

;; Smart toggle booleans / increment numbers

(defun +my/adjust-number-at-point (delta)
  "Add DELTA to the number at point, replacing it in place."
  (let ((bounds (bounds-of-thing-at-point 'number)))
    (unless bounds (user-error "No number at point"))
    (let* ((number (string-to-number (buffer-substring (car bounds) (cdr bounds))))
           (new (+ number delta)))
      (delete-region (car bounds) (cdr bounds))
      (insert (number-to-string new)))))

(defun +my/toggle-bool-or-inc (amount)
  "Toggle boolean at point, or increment number by AMOUNT."
  (interactive "p")
  (let* ((word (thing-at-point 'word t))
         (bounds (bounds-of-thing-at-point 'word))
         (lword (and word (downcase word))))
    (if (and bounds (member lword '("true" "false" "yes" "no" "on" "off")))
        (let* ((new-word (pcase lword
                           ("true" "false") ("false" "true")
                           ("yes" "no") ("no" "yes")
                           ("on" "off") ("off" "on")))
               (final-word (cond
                            ((string= word (upcase word)) (upcase new-word))
                            ((string= word (capitalize word)) (capitalize new-word))
                            (t new-word))))
          (delete-region (car bounds) (cdr bounds))
          (insert final-word))
      (+my/adjust-number-at-point amount))))

(defun +my/toggle-bool-or-dec (amount)
  "Toggle boolean at point, or decrement number by AMOUNT."
  (interactive "p")
  (let* ((word (thing-at-point 'word t))
         (bounds (bounds-of-thing-at-point 'word))
         (lword (and word (downcase word))))
    (if (and bounds (member lword '("true" "false" "yes" "no" "on" "off")))
        (+my/toggle-bool-or-inc amount)
      (+my/adjust-number-at-point (- amount)))))

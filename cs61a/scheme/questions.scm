(define (caar x) (car (car x)))
(define (cadr x) (car (cdr x)))
(define (cadar x) (car (cdr (car x))))
(define (cdar x) (cdr (car x)))
(define (cddr x) (cdr (cdr x)))

;; Problem 14
;; Returns a list of two-element lists
(define (enumerate s)
  ; BEGIN PROBLEM 14
  (define (enum_helper lst n)
        (if (null? lst) nil
            (cons (list n (car lst))
                  (enum_helper (cdr lst) (+ n 1))))
      )
  ; END PROBLEM 14
  (enum_helper s 0)
  )


;; Problem 15

;; Return the value for a key in a dictionary list
(define (get dict key)
  ; BEGIN PROBLEM 15
  (define (is_in? dict key)
      (eq? (caar dict) key))
  (if (null? dict) #f
      (if (is_in? dict key) (cadar dict)
          (get (cdr dict) key)
  ; END PROBLEM 15
  )))

;; Return a dictionary list with a (key value) pair
(define (set dict key val)
  ; BEGIN PROBLEM 15
  (define (is_in? dict key)
      (eq? (caar dict) key))
  (if (null? dict) (list (list key val))
      (if (is_in? dict key) (cons (list key val) (cdr dict))
          (cons (car dict) (set (cdr dict) key val))
          )
  ; END PROBLEM 15
  ))

;; Problem 16

;; implement solution-code

(define (solution-code problem solution)
  ; BEGIN PROBLEM 16
  (define (rec-replace prob solu)
        (if (null? prob) nil
            (if (atom? (car prob))
                (if (eq? (car prob) '_____)
                    (cons solu (rec-replace (cdr prob) solu))
                    (cons (car prob) (rec-replace (cdr prob) solu))) ;; recursively replace
                (cons (rec-replace (car prob) solu) (rec-replace (cdr prob) solu)))))
  (let ((prob (cddr problem)))
    (cons (car problem) (cons (cadr problem) (rec-replace prob solution)))
  ; END PROBLEM 16
  ))

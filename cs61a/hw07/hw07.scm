(define (square n) (* n n))

(define (pow base exp)
  (if (<= exp 0)
      1
      (if (even? exp)
          (square (pow base (/ exp 2)))
          (* base (square (pow base (/ (- exp 1) 2)))))))

(define (repeatedly-cube n x)
  (if (zero? n)
      x
      (begin (define (cube m) (* m m m))
             (define (k-times k f x)
                       (if (zero? k)
                           x
                          (f (k-times (- k 1) f x))))
             (k-times n cube x))))
                  
(define (cddr s) (cdr (cdr s)))

(define (cadr s) (car (cdr s)))

(define (caddr s) (car (cdr (cdr s))))

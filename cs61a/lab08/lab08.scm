(define (over-or-under num1 num2)
          (if (< num1 num2)
              -1
              (if (= num1 num2)
                  0
                  1)))

(define (composed f g) 
  (lambda (x)
    (f (g x))))

(define (repeat f n)
  (lambda (x)
    (if (zero? n)
      x
      (f ((repeat f (- n 1)) x) ))))

(define (max a b)
  (if (> a b)
      a
      b))

(define (min a b)
  (if (> a b)
      b
      a))

(define (gcd a b)
  (let ((big (max a b))
        (small (min a b)))
      (if (zero? (modulo big small))
          small
          (gcd small (modulo big small)))))

(define (exp b n)
  (define (helper n so-far)
    (if (zero? n)
        so-far
        (helper (- n 1) (* b so-far))))
  (helper n 1))

(define (swap s)
  (cond ((null? s) s)
        ((null? (cdr s)) s)
        (else (let ((fst (car s))
                    (snd (car (cdr s)))
                    (rst (cdr (cdr s))))
                (cons snd (cons fst (swap rst)))))))


(define (make-adder num)
  (lambda (x)
    (+ num x)))

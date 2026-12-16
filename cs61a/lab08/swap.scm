#lang racket
(define (swap s)
  (cond ((null? s) s)
        ((null? (cdr s)) s)
        (else (let ((fst (car s))
                    (snd (car (cdr s)))
                    (rst (cdr (cdr s))))
                (cons snd (cons fst (swap rst)))))))


(define (swap_iter s)
  (cond ((null? s) s)
        ((null? (cdr s)) s)
        (else (let ((fst (car s))
                    (snd (car (cdr s)))
                    (rst (cdr (cdr s))))
                (cons snd (cons fst (swap_iter rst)))))))

;; (define (swap_helper s result)
;;   (cond ((null? s) result)
;;         ((null? (cdr s)) (cons (car s) 
;;         (else (let ((fst (car s))
;;                     (snd (car (cdr s)))
;;                     (rst (cdr (cdr s))))
;;                 (
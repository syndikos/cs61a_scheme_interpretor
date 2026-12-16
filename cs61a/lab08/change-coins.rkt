#lang racket
(define (count-change amount) (cc amount 5))

(define (cc amount kindds-of-coins)
  (cond ((= amount 0) 1)
        ((or (< amount 0)
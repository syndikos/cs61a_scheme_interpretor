# problem 16
1. It happens only in define form
2. five underline blank is represented as "_____" in python
3. replace every "_____" in a define expression with solution
4. define expression is stored in self.bingds

examples:
```scheme
scm> (define add-problem '(define (add x y) _____))
add-problem
scm> (define add-sol '(+ x y))
add-sol
scm> (solution-code add-problem add-sol)
(define (add x y) (+ x y))
```

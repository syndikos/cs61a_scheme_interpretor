# cond
## case1
(else ...):
  case1.1: ((else ...) (...)) -> SchemeError
  case1.2: test = True

## case2
((predicate1) ...)
  case2.1: (#t ...)
    case2.1.1 (#t (subexpr)) -> eval(subexpr)
    case2.1.2 ((predicate)) -> eval(predicate) when pred is true
    case2.1.3 ((predicate) (expr1) (expr2) ... (expr n ... (expr n)))
               -> eval_all((expr1, expr2, ..., exprn))
## case3
(
  (#f (expr1)
  (#f (expr2)))
  (#f (exprn))
) -> None

## case4 
  case4.1 (else (expr))  -> eval(expr) 
  case4.2 (else) -> #t

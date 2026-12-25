# do_or_form
## case1:
  ((expr) ...) -> eval(expr) if expr is evaluated to a true.
## case2
  (#f #f ... (expr)) -> eval(expr)
## case3
  () -> #f

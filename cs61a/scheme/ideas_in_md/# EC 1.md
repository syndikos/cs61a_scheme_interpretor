# EC 1

(let ([bingding]) <body> ...)

binding:
  (<name> <expression>)

1.each expression of binding is evaluated in the current frame.

2.name-evaluated expression binding is recorded in the new created

frame which extends the current enviroment.

3. body expressions are evaluated in order, returning the evaluated last one.

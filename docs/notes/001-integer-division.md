# 001. Integer division in SpecTecX and Python

2026-12-29 · CPython 3.15.3

[SpecTecX](https://github.com/kaist-plrg/spectecx/blob/14835abc506947d7fd7f44fded77ab6f917953b3/spectec/lib/lang/xl/num.ml#L78-L85) truncates toward zero. [Python](https://docs.python.org/3.15/reference/expressions.html#binary-arithmetic-operations) rounds down.

| −7 divided by 3 | Quotient | Remainder |
| --- | ---: | ---: |
| SpecTecX | −2 | −1 |
| Python | −3 | 2 |

When the operands have opposite signs and division is inexact, [`$floordiv`](../../spec/expr/02-integer.spectec) subtracts one from the truncated quotient. We then compute the remainder as `a - b*q`.

"""Exact rational arithmetic for the excess from repeated high zeros."""
from fractions import Fraction as Q
from math import factorial
import json

H = 24000000
a = Q(3,10)


def exp_lower(x):
    return sum(x**j/factorial(j) for j in range(81))


if exp_lower(Q(37,2)) <= 4*H or exp_lower(Q(17)) <= H:
    raise ArithmeticError("Logarithmic cutoff bounds failed")
if Q(298,1000)*Q(37,2)+Q(4358,1000) >= 10:
    raise ArithmeticError("The zero-counting error at the cutoff exceeds ten")
main = (9*17 + (9+17*a) + 2*a) / (Q(314,100)*H)
# E(H)g(H) plus integral E(t)(-g'(t))dt. Use log(t/H) as variable.
error = (90 + 2*(Q(90,2) + 19*a/4 + a*a/4))/H**2
upper = Q(155567980,10**9) + main + error
if not upper < Q(155570206,10**9):
    raise ArithmeticError("Proposed bound on the total variance failed")
print(json.dumps({"cutoff":H,"linear_sum_upper":"155567980/1000000000",
                  "multiplicity_excess_upper":str(main+error),
                  "variance_upper":"155570206/1000000000"},indent=2,sort_keys=True))

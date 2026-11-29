"""Split-prime obstruction table for the eleven squarefree bad cores.

For a reduced primitive form [A,B,C] of discriminant -d and a prime p | A:
  * if p | d then B = A (PT5 first case);
  * otherwise p is split (r^2 = -d mod p, r != 0) and PT4 forces 4p^2 >= d.
So for each core we list the odd split primes p with 3p^2 <= d and ask whether
d = 4p^2 - t^2 is soluble.  p with 4p^2 < d is killed outright by PT4;
p with 4p^2 > d needs PT5's finer step (t^2 + d = 4p^2, |t| < p).
"""
import math
from sympy import isprime, factorint

cores = [3, 11, 19, 43, 51, 67, 123, 163, 187, 267, 627]


def legendre(a, p):
    a %= p
    if a == 0:
        return 0
    return 1 if pow(a, (p - 1) // 2, p) == 1 else -1


for d in cores:
    primes = [p for p in range(3, int(math.isqrt(d)) + 2, 2) if isprime(p)]
    split = [p for p in primes if legendre(-d, p) == 1]
    print(f"d = {d}  (prime factors {dict(factorint(d))}), reduced-form A <= sqrt(d/3) = "
          f"{math.isqrt(d // 3)}")
    print(f"  odd split primes <= sqrt(d): {split}")
    for p in split:
        sharp = 3 * p * p <= d
        if not sharp:
            print(f"    p = {p}: 3p^2 = {3*p*p} > d, outside the sharp interval")
            continue
        rhs = 4 * p * p - d
        if rhs < 0:
            print(f"    p = {p}: 4p^2 = {4*p*p} < d -> PT4 kills p outright")
        else:
            t = math.isqrt(rhs)
            ok = t * t == rhs
            print(f"    p = {p}: 4p^2 - d = {rhs}, square: {ok}"
                  + (f" (t = {t}, |t| < p: {t < p}, d = 4*{p}^2 - {t}^2)" if ok else " -> no relation possible"))
    # primes p | d itself, for the first PT5 case
    print(f"  primes dividing d: {[p for p in factorint(d)]}")
    print()

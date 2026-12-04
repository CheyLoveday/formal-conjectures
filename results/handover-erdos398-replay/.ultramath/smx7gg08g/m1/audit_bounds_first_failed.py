#!/usr/bin/env python3
"""Exact/rational checks for Naciri Theorem 1(ii), without floats."""
from fractions import Fraction
from math import factorial, isqrt

# e < 272/100 = 68/25, hence 4 e^2 (4l+1)^(4l) < R(l).
def rational_bound(l):
    return 4 * Fraction(68,25)**2 * (4*l+1)**(4*l)

print('9^8 =', 9**8)
print('4*(68/25)^2*9^8 =', rational_bound(2), '=', float(rational_bound(2)))
print('rational upper bound minus 10^9 =', rational_bound(2)-10**9)
print('n <= floor(rational_bound(2)) =', rational_bound(2).numerator//rational_bound(2).denominator)
print('Claim 4e^2*9^8 < 10^9 would imply rational upper bound could be > 10^9; this alone is not a disproof.')
# A rational lower bound e > 27/10 gives a rigorous disproof of the printed comparison.
lower = 4 * Fraction(27,10)**2 * 9**8
print('4*(27/10)^2*9^8 =', lower, '=', float(lower))
print('lower bound minus 10^9 =', lower-10**9)
assert lower > 10**9

# Exact known solution in the scoped prime-power branch.
def prime_power(q):
    if q < 2: return False
    for p in range(2, isqrt(q)+1):
        if q % p == 0:
            r = q
            while r % p == 0: r //= p
            return r == 1
    return True

solutions = [(n, isqrt(factorial(n)+1)) for n in range(1,9)
             if isqrt(factorial(n)+1)**2 == factorial(n)+1]
print('exact solutions 1 <= n <= 8:', solutions)
for n,x in solutions:
    print((n,x), 'x-1 prime_power:', prime_power(x-1), 'x+1 prime_power:', prime_power(x+1))
assert (4,5) in solutions and prime_power(5-1)
assert not any(prime_power(x-1) or prime_power(x+1) for n,x in solutions if n != 4)

# Deliberately invalid out-of-scope strengthening: dropping x-eps | n!
# and applying Lemma 2 to x itself. Smallest explicit counterexample at a=4,l=2:
# n=3,x=7, x does not divide 3!, and x exceeds the purported bound.
n,x,a,l=3,7,4,2
purported = Fraction(n**n, 1) # retain exact-ish expression separately below
# Avoid float exponent: n^(n/a) = n^(3/4), compare x^4 <= n^n*(4l+1)^(4*n*l)
print('invalid Lemma-2-to-x comparison: x^4 =',x**4,
      'n^n*(4l+1)^(4nl) =',n**n*(4*l+1)**(4*n*l),
      'x % n! =',x % factorial(n))
assert x % factorial(n) != 0
assert x**4 > n**n*(4*l+1)**(4*n*l)

# Full-conjecture lifting is also logically unsupported: finite checks cover only n <= 8.
print('scoped verdict: only (4,5) among the exact known solutions has a prime-power cofactor; no universal conclusion.')

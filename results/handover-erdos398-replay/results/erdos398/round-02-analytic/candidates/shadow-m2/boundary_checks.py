#!/usr/bin/env python3
"""Exact rational controls for Naciri, Theorem 1(ii), inequality (3).

No floating point is used. The elementary global enclosure 5/2 < e < 3
turns each certified numerical comparison into integer/rational arithmetic.
"""
from fractions import Fraction
from math import factorial

E_LO = Fraction(5, 2)
E_HI = Fraction(3)
LIMIT = 10**9


def base(l: int) -> int:
    assert isinstance(l, int) and l >= 1
    return 4 * l + 1


def power(l: int) -> int:
    return base(l) ** (4 * l)


def paper_lower(l: int) -> Fraction:
    """A rigorous lower bound for 4 e^2 (4l+1)^(4l)."""
    return 4 * E_LO**2 * power(l)


def repaired_lower(l: int) -> Fraction:
    """A rigorous lower bound for 2 e^2 (4l+1)^(4l)."""
    return 2 * E_LO**2 * power(l)


def repaired_upper(l: int) -> Fraction:
    """A rigorous upper bound for 2 e^2 (4l+1)^(4l)."""
    return 2 * E_HI**2 * power(l)


def factor(n: int) -> dict[int, int]:
    assert n >= 1
    out: dict[int, int] = {}
    p = 2
    while p * p <= n:
        while n % p == 0:
            out[p] = out.get(p, 0) + 1
            n //= p
        p += 1 if p == 2 else 2
    if n > 1:
        out[n] = out.get(n, 0) + 1
    return out


# Exact in-scope positive control: the only known prime-power-side solution.
n, x, eps = 4, 5, 1
y = x - eps
assert factorial(n) + 1 == x**2 == 25
assert n >= 2 and x >= 3
assert y * (x + eps) == factorial(n) == 24
assert factor(y) == {2: 2}       # y = 4 is a prime power.
l = 2
assert len(factor(y)) < l        # omega(y) = 1 < 2.
# Since e > 5/2, this proves n < 2 e^2 (4l+1)^(4l), not merely
# that n is below some unrelated floating-point approximation.
assert Fraction(n) < repaired_lower(l)
print("PASS exact positive control: (n,x,epsilon,y,l)=(4,5,1,4,2)")

# The printed source comparison is false, even though its finite bound is safe.
assert paper_lower(2) > LIMIT
print("PASS source-error control: 4e^2*9^8 > 25*9^8 =", 25 * 9**8, "> 10^9")

# The n>=2 repair is rigorous and stays strictly inside the cited search range.
assert repaired_upper(2) < LIMIT
assert repaired_upper(2) == 18 * 9**8 == 774_840_978
print("PASS repaired l=2 gate: 2e^2*9^8 < 18*9^8 = 774840978 < 10^9")

# Deliberately invalid out-of-scope strengthening: the same numerical bound
# at l=3. This rejects an arithmetic extrapolation; it does NOT claim a
# Diophantine counterexample or refute finiteness at l=3.
assert repaired_lower(3) > LIMIT
assert paper_lower(3) > LIMIT
print("REJECT invalid l=3 strengthening: 2e^2*13^12 > (25/2)*13^12 =",
      repaired_lower(3), "> 10^9")

# Complete integer threshold for this particular estimator: l=1,2 pass;
# every l>=3 fails by monotonicity, with the l=3 lower certificate above.
assert all(repaired_upper(j) < LIMIT for j in (1, 2))
for j in range(3, 33):
    assert repaired_lower(j) > LIMIT
print("PASS estimator threshold: sub-10^9 certificates at l=1,2; sampled l=3..32 fail")
print("ALL EXACT CONTROLS PASSED")

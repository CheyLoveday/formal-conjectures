#!/usr/bin/env python3
"""Exact control for one local algebraic step in primary m2 candidate.md.

This is NOT a Diophantine counterexample. It shows that the displayed intermediate
inequality is not a valid general rearrangement of the divisor/Stirling bound.
"""
from fractions import Fraction
from math import factorial

# e = sum_{j=0}^N 1/j! + tail, with tail <= 1/(N+1)! * (N+2)/(N+1).
N = 16
e_hi = (sum((Fraction(1, factorial(j)) for j in range(N + 1)), Fraction())
        + Fraction(1, factorial(N + 1)) * Fraction(N + 2, N + 1))
assert e_hi < Fraction(11, 4)

# Primary candidate hash 52c07b... states, in the few-prime derivation,
#   (n/e)^(n(1-2/a)) <= 2(ar+1)^(2nr).
# At n=1000,a=8,r=1 the left side is (1000/e)^750. Since e<11/4,
# it is strictly greater than (4000/11)^750. Exact integer cross-multiplication
# shows this rational lower estimate already exceeds 2*9^2000.
n, a, r = 1000, 8, 1
exponent = n * (1 - Fraction(2, a))
assert exponent == 750
C = a * r + 1
lhs_lower_num = 4000 ** 750
lhs_lower_den = 11 ** 750
rhs = 2 * C ** (2 * n * r)
assert lhs_lower_num > rhs * lhs_lower_den
print("PASS: e < 11/4 by an exact Taylor/geometric-tail estimate")
print("PASS: (1000/e)^750 > (4000/11)^750 > 2*9^2000")
print("CONCLUSION: the displayed intermediate inequality is not valid general algebra")
print("SCOPE: n=1000 is not asserted to solve Brocard; this audits the inference, not (B)")

# Correct rearrangement, recorded symbolically in review.md:
# (n/e)^n <= 2 n^(2n/a) C^(2nr)
# ==> n^(n(1-2/a)) <= 2 e^n C^(2nr)
# ==> n <= 2^(a/(n(a-2))) e^(a/(a-2)) C^(2ar/(a-2)).
# Check the exponent identities used in this rearrangement exactly.
assert n * (1 - Fraction(2, a)) == n * (a - 2) / a
assert Fraction(1, n * (1 - Fraction(2, a))) == Fraction(a, n * (a - 2))
assert 1 + Fraction(2, a) * Fraction(a, a - 2) == Fraction(a, a - 2)
print("PASS: corrected rearrangement exponent identities")

#!/usr/bin/env python3
"""Checks written independently for the round-02 analytic audit."""
from fractions import Fraction
from math import factorial
from sympy import factorint, primerange


def divisors(factors):
    out = [1]
    for p, e in factors.items():
        out = [d * p**j for d in out for j in range(e + 1)]
    return out


def pi(n):
    return len(list(primerange(2, n + 1)))


# Lemma B, cleared of fractional exponents:
# d <= n^(n/a)(ar+1)^(nr) iff d^a <= n^n(ar+1)^(nra).
lemma_b_cases = 0
for n in range(2, 11):
    fn = factorial(n)
    fac = factorint(fn)
    for d in divisors(fac):
        if d == 1:
            continue
        r = len(factorint(d))
        for a in range(1, 7):
            assert d**a <= n**n * (a*r + 1)**(n*r*a)
            lemma_b_cases += 1

# Lemma A before applying Chebyshev.
lemma_a_cases = 0
for n in range(2, 11):
    for d in divisors(factorint(factorial(n))):
        if d == 1:
            continue
        f = factorint(d)
        K = max(f.values())
        assert d <= n**(K*pi(n))
        lemma_a_cases += 1

# The cofactor comparison n! <= 2(x-epsilon)^2.
for x in range(3, 1000):
    for eps in (-1, 1):
        assert x*x - 1 <= 2*(x-eps)**2

# Exact rational upper bound used by primary m1.
U = Fraction(63, 50) * (3*Fraction(29, 20)) * 81*Fraction(21, 10)**2
assert U == Fraction(195786801, 100000) < 2000
assert 2 < Fraction(63, 50)**3
assert 3 < Fraction(29, 20)**3
assert 9 < Fraction(21, 10)**3

# At n=4, x=5, the unique odd-block subset is S=3: A=6, B=4.
# Its complement S=1 gives A=2, B=12 and |A-B|=10, not the opposite
# 2-adic presentation of the same solution. This only refutes a prose remark.
n, x = 4, 5
V = 3
O = 3
S = 3
A, B = 2*S, 2**(V-1)*(O//S)
assert (A, B, abs(A-B), (A+B)//2) == (6, 4, 2, 5)
Sc = O//S
Ac, Bc = 2*Sc, 2**(V-1)*(O//Sc)
assert (Ac, Bc, abs(Ac-Bc)) == (2, 12, 10)

print(f"Lemma B exact divisor checks: {lemma_b_cases}")
print(f"Lemma A exact divisor checks: {lemma_a_cases}")
print("Cofactor comparisons: 1994")
print(f"Primary m1 rational upper bound: {U} = {float(U):.5f}")
print("Complement-subset counterexample: S=3 gives (6,4); S=1 gives (2,12)")

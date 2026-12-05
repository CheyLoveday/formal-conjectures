#!/usr/bin/env python3
"""Independent SymPy cross-check of the fixed exact control factorizations."""
from math import gcd
from sympy import factorint

expected = {
    10368: {2: 7, 3: 4},
    2401: {7: 4},
    12769: {113: 2},
    768: {2: 8, 3: 1},
    16: {2: 4},
    784: {2: 4, 7: 2},
}
for n, fac in expected.items():
    assert factorint(n) == fac
    assert __import__("math").prod(p**e for p, e in fac.items()) == n
assert 10368 + 2401 == 12769 and gcd(10368, 2401) == 1
assert 768 + 16 == 784 and gcd(768, 16) == 16

m, n, S = 35, 12, 37
A = m*n*(m*m-n*n)
T = m*m-2*m*n-n*n
F = m*m+2*m*n-n*n
a = 16*A*S**4
b, c = T**4, F**4
assert a+b == c and gcd(a, b) == 1
assert factorint(A) == {2: 2, 3: 1, 5: 1, 7: 1, 23: 1, 47: 1}
assert factorint(c) == {17: 4, 113: 4}
assert min(factorint(a).values()) < 4
print("INDEPENDENT_FACTOR_CHECK_PASS")
print(f"near-miss factors: {expected[10368]}, {expected[2401]}, {expected[12769]}")
print(f"square-cover c={c}: {factorint(c)}; a remains defective")

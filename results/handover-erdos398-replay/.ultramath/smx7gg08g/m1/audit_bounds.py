#!/usr/bin/env python3
"""Exact reproduction/adversarial controls for Naciri's few-prime branch.
Standard library only; all mathematical decisions use exact integer arithmetic.
"""
from fractions import Fraction
from math import factorial, isqrt

# Naciri (3), at l=2: the printed comparison with 10^9 is false.
B = 9
assert B**8 == 43046721
original_lower = 25 * B**8          # 4e^2 > 4*(5/2)^2 = 25
original_upper = 36 * B**8          # 4e^2 < 36
print('source (3), l=2: n <= 4e^2*9^8')
print('4*(5/2)^2*9^8 =', original_lower, '> 10^9')
print('4*3^2*9^8 =', original_upper)
assert original_lower == 1076168025 > 10**9
assert original_upper == 1549681956

# Elementary certified e < 68/25. If U_N=sum_{k=0}^N 1/k! + 1/(N*N!),
# the geometric tail estimate (N+1+j)! >= (N+1)!*(N+1)^j proves e < U_N.
N = 12
e_upper = sum((Fraction(1, factorial(k)) for k in range(N+1)), Fraction(0))
e_upper += Fraction(1, N*factorial(N))
assert e_upper < Fraction(68,25)
# sqrt(2) < 283/200, certified by squaring positive rationals.
sqrt2_upper = Fraction(283,200)
assert sqrt2_upper**2 > 2
# The independently derived sharper prime-power bound is sqrt(2)*e^2*5^4.
prime_bound = sqrt2_upper * Fraction(68,25)**2 * 5**4
print('Taylor/geometric upper for e:', e_upper)
print('sqrt(2)*e^2*5^4 <', prime_bound, '=', float(prime_bound))
assert prime_bound == Fraction(163574,25) == Fraction(654296,100)
assert prime_bound < 6543
CUTOFF = 6542
print('proved prime-power integer range: 1 <= n <=', CUTOFF)

# Exact positive control for Lemma 2: (n,x)=(4,5), epsilon=+1, X=4.
n,x,X = 4,5,4
assert factorial(n)+1 == x*x and factorial(n)%X == 0
# r=1,a=4: X <= n^(n/a)*(a*r+1)^(n*r) = 4*5^4 = 2500.
lemma2_rhs = 4*5**4
assert lemma2_rhs == 2500 and X <= lemma2_rhs
print('positive control PASS: (4,5), X=2^2 divides 4!, Lemma-2 RHS = 2500')

def prime_power(q):
    """Return q=p^a (p prime,a>=1), by exact trial division."""
    if q < 2:
        return False
    for p in range(2,isqrt(q)+1):
        if q%p == 0:  # least nontrivial divisor, hence prime
            r = q
            while r%p == 0:
                r//=p
            return r == 1
    return True
for q,expected in [(1,False),(2,True),(4,True),(8,True),(6,False),
                   (10,False),(12,False),(70,False),(72,False)]:
    assert prime_power(q) == expected

# Complete exact search of the proved range, with no filtering before the
# square test. Computing factorials incrementally avoids any rounding.
solutions, branch_solutions = [], []
f = 1
checked = 0
for n in range(1,CUTOFF+1):
    f *= n
    value = f+1
    x = isqrt(value)
    checked += 1
    if x*x == value:
        solutions.append((n,x))
        if prime_power(x-1) or prime_power(x+1):
            branch_solutions.append((n,x))
assert checked == CUTOFF
print('all exact square hits for 1<=n<=6542:', solutions)
print('prime-power-cofactor hits:', branch_solutions)
assert solutions == [(4,5),(5,11),(7,71)]
assert branch_solutions == [(4,5)]

# Deliberately invalid out-of-scope strengthening: remove the existential
# prime-power guard and infer that (4,5) is the only unrestricted solution.
assert not (branch_solutions == solutions)
for n,x in [(5,11),(7,71)]:
    f = factorial(n)
    assert f+1 == x*x
    assert not (prime_power(x-1) or prime_power(x+1))
print('invalid unrestricted strengthening REJECTED by exact solutions (5,11),(7,71)')
print('RESULT PASS: scoped prime-power classification only; unrestricted Brocard remains open')

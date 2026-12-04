#!/usr/bin/env python3
"""Exact controls for the scoped prime-power corollary of Naciri Thm. 1(ii).
All decisive arithmetic is integer/Fraction arithmetic; float is diagnostic only.
"""
from fractions import Fraction
from math import factorial, isqrt

l = 2
B = 4*l + 1
assert B**8 == 9**8 == 43046721

# The literal inequality printed after Naciri (3) is false: e > 5/2.
original_lower = 4 * Fraction(5,2)**2 * B**8
original_upper = 4 * 3**2 * B**8       # e < 3
improved_upper = 2 * 3**2 * B**8       # n >= 2, hence 2^(1/n) <= sqrt(2)
print('original (3) at l=2: n <= 4 e^2 * 9^8')
print('rigorous lower estimate 4*(5/2)^2*9^8 =', original_lower)
print('rigorous upper estimate 4*3^2*9^8 =', original_upper)
print('repaired upper estimate 2*3^2*9^8 =', improved_upper)
assert original_lower == 1076168025 and original_lower > 10**9
assert original_upper == 1549681956
assert improved_upper == 774840978 and improved_upper < 10**9
print('verdict: literal 4e^2*9^8 < 10^9 is REJECTED; repaired bound is < 10^9')

# Exact positive control: (4,5), with epsilon=+1 and cofactor X=x-1=4.
n, x = 4, 5
X = x - 1
assert factorial(n) + 1 == x*x and X > 0 and factorial(n) % X == 0
# omega(X)=1<2; Lemma 2 with a=4 gives X <= n^(n/4)*(4*omega+1)^(n*omega).
lemma2_rhs = n**(n//4) * (4*1+1)**(n*1)  # integral because n/4=1 here
assert (n, x, X, lemma2_rhs) == (4, 5, 4, 2500)
assert X <= lemma2_rhs
# The weakened l=2 form also holds exactly: X <= 4^(4/4)*9^(4*2).
assert X <= 4 * 9**8
print('positive control PASS:', (n,x), 'X=4=2^2, omega=1<2, Lemma-2 RHS=2500')

# Independently enumerate the small defining equations (only a finite control).
def prime_power(q):
    """True iff q=p^a for a prime p and integer a>=1; exact trial division."""
    if q < 2:
        return False
    for p in range(2, isqrt(q)+1):
        if q % p == 0:       # the least nontrivial divisor is prime
            r = q
            while r % p == 0:
                r //= p
            return r == 1
    return True

for q, expected in [(1,False),(2,True),(4,True),(8,True),(6,False),
                    (10,False),(12,False),(70,False),(72,False)]:
    assert prime_power(q) == expected, (q, prime_power(q), expected)

solutions = []
branch_solutions = []
for n in range(1,9):
    N = factorial(n) + 1
    x = isqrt(N)
    if x*x == N:
        solutions.append((n,x))
        if prime_power(x-1) or prime_power(x+1):
            branch_solutions.append((n,x))
print('exact solutions for 1<=n<=8:', solutions)
print('prime-power cofactor branch among them:', branch_solutions)
assert solutions == [(4,5),(5,11),(7,71)]
assert branch_solutions == [(4,5)]

# Deliberately invalid out-of-scope strengthening: drop the prime-power guard
# and infer that (4,5) is the only Brocard solution. It is refuted exactly.
invalid_strengthening_accepts = branch_solutions == solutions
assert not invalid_strengthening_accepts
for pair in [(5,11),(7,71)]:
    n,x = pair
    assert factorial(n)+1 == x*x
    assert not (prime_power(x-1) or prime_power(x+1))
print('invalid out-of-scope strengthening REJECTED: (5,11), (7,71) are outside the branch')
print('RESULT: all scoped controls passed; no universal or unbounded coverage claim')

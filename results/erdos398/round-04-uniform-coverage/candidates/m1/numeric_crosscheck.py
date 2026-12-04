#!/usr/bin/env python3
"""Independent 70-digit Decimal numerical cross-check (not a proof certificate)."""
from decimal import Decimal, getcontext
from math import isqrt
import sys
getcontext().prec = 70
D = Decimal
ONE = D(1)
TWO = D(2)
LOG2 = TWO.ln()


def primes(count):
    out, x = [], 2
    while len(out) < count:
        if all(x % p for p in out if p*p <= x):
            out.append(x)
        x += 1 if x == 2 else 2
    return out


P = primes(10000)
W = [D(0)]
for p in P:
    W.append(W[-1] + D(p).ln()/D(p-1))


def L(n):
    dn = D(n)
    return (dn.ln()-ONE)/TWO-LOG2/(TWO*dn)


def rho(n):
    t = 1
    while W[t] < L(n):
        t += 1
    assert t == 1 or W[t-1] < L(n)
    return t


def passes(n, r):
    return D(n).ln() <= ONE+TWO*W[r]+LOG2/D(n)


def cutoff(r):
    lo, hi = 4, 8
    while passes(hi, r):
        lo, hi = hi, 2*hi
    while hi-lo > 1:
        m = (lo+hi)//2
        if passes(m, r):
            lo = m
        else:
            hi = m
    assert passes(lo, r) and not passes(lo+1, r)
    return lo


expected_rho = {4:1, 5:1, 7:1, 11:1, 12:2, 13:2, 30:2, 39:3,
                100:4, 1000:10, 10**6:175, 10**9:3630}
for n, want in expected_rho.items():
    got = rho(n)
    assert got == want, (n, got, want)
    print('n=%d rho=%d L=%s Wprev=%s W=%s' % (n, got, L(n), W[got-1], W[got]))
expected_N = {1:11, 2:33, 3:73, 4:140, 5:226, 10:1156,
              20:5964, 50:53151, 100:272800}
for r, want in expected_N.items():
    got = cutoff(r)
    assert got == want, (r, got, want)
    print('r=%d N_r=%d at_N_lhs-margin=%s next_lhs-margin=%s' %
          (r, got,
           (ONE+TWO*W[r]+LOG2/D(got)-D(got).ln()),
           (ONE+TWO*W[r]+LOG2/D(got+1)-D(got+1).ln())))
print('python='+sys.version.replace('\n', ' '))
print('ALL INDEPENDENT DECIMAL CROSS-CHECKS MATCHED (numerical only)')

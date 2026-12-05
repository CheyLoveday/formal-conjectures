"""Directed bounds on h(-p) from Lamzouri--Li--Soundararajan, section 5."""
from bisect import bisect_right
from dataclasses import dataclass
from fractions import Fraction as F
from functools import cache
from math import ceil, floor, isqrt
import json

SCALE = 10**15
START, STOP = 31*10**19, 22*10**24
ROOTS = (26, 32, 40, 50, 64, 80, 100, 128)
PI_LOW, PI_HIGH = F(314159, 100000), F(314160, 100000)


@dataclass(frozen=True)
class Ball:
    lo: int
    hi: int

    def __add__(a, b):
        return Ball(a.lo+b.lo, a.hi+b.hi)

    def __sub__(a, b):
        return Ball(a.lo-b.hi, a.hi-b.lo)

    def __mul__(a, b):
        products = [x*y for x in (a.lo, a.hi) for y in (b.lo, b.hi)]
        return Ball(min(products)//SCALE, -(-max(products)//SCALE))

    def __truediv__(a, b):
        if b.lo <= 0:
            raise ValueError("positive denominator required")
        return a * Ball(SCALE**2//b.hi, -(-SCALE**2//b.lo))


def enclose(lo, hi):
    return Ball(floor(lo*SCALE), ceil(hi*SCALE))


def exact(n, d=1):
    return enclose(F(n,d), F(n,d))


def unit_log_bounds(x):
    z = (x-1)/(x+1)
    s = 2*sum(z**(2*j+1)/(2*j+1) for j in range(16))
    return enclose(s, s+2*z**33/(33*(1-z*z)))


LOG2 = unit_log_bounds(F(2))


@cache
def log_small(n):
    return log_rational(F(n))


def log_rational(x):
    if x < 1:
        raise ValueError("log input must be at least one")
    k = x.numerator.bit_length()-x.denominator.bit_length()
    if x < 2**k:
        k -= 1
    return exact(k)*LOG2 + unit_log_bounds(x/2**k)


def primes(n):
    a = bytearray([1])*(n+1)
    for j in range(2, isqrt(n)+1):
        if a[j]:
            a[j*j::j] = bytes((n-j*j)//j+1)
    return [j for j in range(2,n+1) if a[j]]


def coefficients(m, sign):
    inv = exact(1)/log_small(m*m)
    weight = (inv - exact(sign*2,m)*inv*inv) / (exact(1)+exact(sign,m)) / (exact(1)+exact(sign,m))
    correction = exact(sign,m+sign)*inv*(exact(1)+inv*(exact(1)+exact(int(sign==-1),m)))
    if weight.lo <= 0:
        raise ArithmeticError("positive von Mangoldt weights required")
    return inv, weight, correction


def prime_sum(m, sign):
    """Worst-case log-L constant, and upper corrections for known inert primes."""
    x = m*m
    inv, weight, correction = coefficients(m, sign)
    ps = primes(x)
    base = restricted = exact(0)
    prefix = [restricted]
    for q in ps:
        n, k = q, 1
        while n <= x:
            term = (exact(1)-exact(k)*log_small(q)*inv)*exact(1,n*k)
            term += weight*log_small(q)*exact(x-n,x*n)
            # The exact coefficient at n=x is zero, all other weights positive.
            base += exact(sign**k)*term
            if k%2:
                restricted += exact(2)*term
            n *= q
            k += 1
        prefix.append(restricted)
    return base, correction, ps, prefix


def root7_floor(n):
    lo, hi = 0, 1 << ((n.bit_length()+6)//7)
    while lo+1 < hi:
        mid = (lo+hi)//2
        if mid**7 <= n:
            lo = mid
        else:
            hi = mid
    return lo if hi**7>n else hi


def main():
    upper = [prime_sum(m,1) for m in ROOTS]
    lower = [prime_sum(m,-1)[:2] for m in ROOTS]
    logpi = Ball(log_rational(PI_LOW).lo, log_rational(PI_HIGH).hi)
    ranks = {r:exact(r)*log_small(7) for r in range(11,16)}
    runs = {r:[] for r in ranks}
    lo, count = START, 0
    # Geometric grid. The integer boundaries meet, so every discriminant is covered.
    while lo < STOP:
        hi = min(STOP,lo*101//100)
        loglo = log_rational(F(lo))
        loghi = log_rational(F(hi))
        logcond = loghi-logpi
        last_inert = root7_floor((lo-1)//4)
        high = min((base-prefix[bisect_right(ps,last_inert)]+c*logcond).hi
                   for base,c,ps,prefix in upper)
        low = max((base+c*logcond).lo for base,c in lower)
        hlog = exact(1,2)*Ball(loglo.lo,loghi.hi)-logpi+Ball(low,high)
        if hlog.lo > hlog.hi:
            raise ArithmeticError("inconsistent interval")
        for r, val in ranks.items():
            if hlog.lo <= val.hi and val.lo <= hlog.hi:
                if runs[r] and runs[r][-1][1]==lo:
                    runs[r][-1][1]=hi
                else:
                    runs[r].append([lo,hi])
        lo, count = hi, count+1
    print(json.dumps(dict(boxes=count, initial=[START,STOP], rank_intervals=runs),sort_keys=True))


if __name__ == "__main__":
    main()

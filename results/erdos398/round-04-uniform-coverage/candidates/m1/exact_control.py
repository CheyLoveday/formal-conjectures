#!/usr/bin/env python3
"""Exact rational-interval controls for the factorial-divisor support bound.
Standard library only. No floating point is used in a certified decision.
"""
from fractions import Fraction
from math import factorial, isqrt
import sys

Q = 10**90


def floor_frac(x):
    return x.numerator // x.denominator


def ceil_frac(x):
    return -((-x.numerator) // x.denominator)


def outward(lo, hi):
    """Outward-round a rational interval to denominator Q."""
    if lo > hi:
        raise ValueError("reversed interval")
    return (Fraction(floor_frac(lo * Q), Q),
            Fraction(ceil_frac(hi * Q), Q))


def ival(x=0):
    x = Fraction(x)
    return (x, x)


def iadd(a, b):
    return outward(a[0] + b[0], a[1] + b[1])


def iscale(a, c):
    c = Fraction(c)
    if c >= 0:
        return outward(c * a[0], c * a[1])
    return outward(c * a[1], c * a[0])


def atanh_log_interval(z, terms):
    """Enclose log((1+z)/(1-z)) for 0<=z<1 by its positive series."""
    z = Fraction(z)
    assert 0 <= z < 1
    z2 = z * z
    term = z
    total = Fraction(0)
    for j in range(terms):
        total += 2 * term / (2 * j + 1)
        term *= z2
    # 'term' is now z^(2*terms+1). Replace all remaining
    # denominators by the first omitted denominator and sum geometrically.
    tail = 2 * term / ((2 * terms + 1) * (1 - z2))
    return outward(total, total + tail)


_LOG2 = None


def log2_interval(terms=100):
    global _LOG2
    if _LOG2 is None:
        _LOG2 = atanh_log_interval(Fraction(1, 3), terms)
    return _LOG2


def log_interval(y, terms=100):
    """Rational enclosure of log(y), integer y>=1, via binary range reduction."""
    assert isinstance(y, int) and y >= 1
    if y == 1:
        return ival(0)
    l2 = log2_interval(terms)
    if y == 2:
        return l2
    s = y.bit_length() - 1
    a = 1 << s
    # 1 <= y/2^s < 2, hence 0 <= z <= 1/3.
    z = Fraction(y - a, y + a)
    lu = atanh_log_interval(z, terms)
    return iadd(iscale(l2, s), lu)


def ipart_over(a, denom):
    return iscale(a, Fraction(1, denom))


def proves_lt(a, b):
    return a[1] < b[0]


def proves_le(a, b):
    return a[1] <= b[0]


def proves_ge(a, b):
    return a[0] >= b[1]


def fmt_interval(a):
    # Decimal display is diagnostic only; decisions above use Fractions.
    from decimal import Decimal, getcontext
    getcontext().prec = 28
    lo = Decimal(a[0].numerator) / Decimal(a[0].denominator)
    hi = Decimal(a[1].numerator) / Decimal(a[1].denominator)
    return "[%s,%s]" % (lo, hi)


def primes_through(n):
    sieve = bytearray(b"\x01") * (n + 1)
    if n >= 0:
        sieve[0] = 0
    if n >= 1:
        sieve[1] = 0
    for p in range(2, isqrt(n) + 1):
        if sieve[p]:
            sieve[p*p:n+1:p] = b"\x00" * (((n - p*p)//p) + 1)
    return [p for p in range(2, n + 1) if sieve[p]]


def first_primes(count):
    # Enough for every fixed table entry in this script; primality is exact.
    candidate = 2
    out = []
    while len(out) < count:
        if all(candidate % p for p in out if p*p <= candidate):
            out.append(candidate)
        candidate += 1 if candidate == 2 else 2
    return out


def vp_factorial(n, p):
    ans = 0
    while n:
        n //= p
        ans += n
    return ans


def factorizations(n):
    return [(p, vp_factorial(n, p)) for p in primes_through(n)]


def W_interval(primes, t):
    ans = ival(0)
    for p in primes[:t]:
        ans = iadd(ans, ipart_over(log_interval(p), p - 1))
    return ans


def L_interval(n):
    # (log n - 1)/2 - log(2)/(2n)
    a = iscale(log_interval(n), Fraction(1, 2))
    a = iadd(a, ival(Fraction(-1, 2)))
    return iadd(a, iscale(log2_interval(), Fraction(-1, 2*n)))


def rho(n, primes, Ws):
    """Certify min{t>=1: W_t >= L(n)}."""
    L = L_interval(n)
    assert L[0] > 0
    for t in range(1, len(primes) + 1):
        if proves_ge(Ws[t], L):
            assert t == 1 or proves_lt(Ws[t-1], L), (n, t, "previous not below")
            return t
    raise AssertionError((n, "not enough primes"))


def factor_integer(x, primes):
    fs = []
    for p in primes:
        if p*p > x:
            break
        if x % p == 0:
            e = 0
            while x % p == 0:
                x //= p
                e += 1
            fs.append((p, e))
    if x > 1:
        fs.append((x, 1))
    return fs


def log_factorization_interval(fs):
    ans = ival(0)
    for p, e in fs:
        ans = iadd(ans, iscale(log_interval(p), e))
    return ans


def cutoff_for_r(r, primes, Ws):
    """Largest n>=4 satisfying log n <= 1+2W_r+log(2)/n.
    The left side increases and the right side decreases. Every comparison
    below is certified in one direction by rational intervals.
    """
    def status(n):
        lhs = log_interval(n)
        rhs = iadd(ival(1), iscale(Ws[r], 2))
        rhs = iadd(rhs, ipart_over(log2_interval(), n))
        if proves_lt(rhs, lhs):       # rhs < lhs: failure proved
            return 1
        if proves_le(lhs, rhs):       # inequality holds proved
            return 0
        raise AssertionError((n, r, "interval overlap", fmt_interval(lhs), fmt_interval(rhs)))
    assert status(4) == 0
    lo = 4
    hi = 8
    while status(hi) == 0:
        lo = hi
        hi *= 2
    # invariant: lo passes, hi fails
    while hi - lo > 1:
        mid = (lo + hi)//2
        if status(mid) == 0:
            lo = mid
        else:
            hi = mid
    assert status(lo) == 0 and status(lo + 1) == 1
    return lo


def main():
    print("exact_control.py: Fraction rational intervals; Q=10^90; series terms=100")
    print("python=" + sys.version.replace("\n", " "))
    # Dynamic prime list: the largest rho table entry needs well under 10000 primes.
    primes = first_primes(10000)
    Ws = [ival(0)]
    for p in primes:
        Ws.append(iadd(Ws[-1], ipart_over(log_interval(p), p - 1)))

    print("\n[A] Exact rho(n) table: every X|n! with 2X^2>=n! has omega(X)>=rho(n).")
    table_n = [4, 5, 7, 11, 12, 13, 30, 39, 100, 1000, 10**6, 10**9]
    rhos = {}
    for n in table_n:
        t = rho(n, primes, Ws)
        rhos[n] = t
        print("n=%d rho=%d p_rho=%d L(n)=%s W_(rho-1)=%s W_rho=%s" %
              (n, t, primes[t-1], fmt_interval(L_interval(n)),
               fmt_interval(Ws[t-1]), fmt_interval(Ws[t])))

    print("\n[B] Certified fixed-r cutoffs: some sign with omega<=r implies n<=N_r.")
    for r in [1, 2, 3, 4, 5, 10, 20, 50, 100]:
        N = cutoff_for_r(r, primes, Ws)
        print("r=%d N_r=%d W_r=%s" % (r, N, fmt_interval(Ws[r])))

    print("\n[C] Original positive Brocard controls (4,5),(5,11),(7,71).")
    known = [(4, 5), (5, 11), (7, 71)]
    for n, x in known:
        F = factorial(n)
        assert x*x == F + 1
        for d in [x - 1, x + 1]:
            fs = factor_integer(d, primes)
            t = len(fs)
            K = max(e for _, e in fs)
            assert F % d == 0 and 2*d*d >= F
            assert t >= rhos[n]
            # Directly certify log d <= n W_t and L(n)<=W_t.
            ld = log_factorization_interval(fs)
            assert proves_le(ld, iscale(Ws[t], n))
            assert proves_ge(Ws[t], L_interval(n))
            print("n=%d x=%d d=%d factorization=%s K=%d omega=%d rho=%d" %
                  (n, x, d, fs, K, t, rhos[n]))
    # Existential sign cannot be upgraded to both signs for K<2.
    assert max(e for _, e in factor_integer(10, primes)) == 1
    assert max(e for _, e in factor_integer(12, primes)) == 2
    print("adverse sign control: at (5,11), K(10)=1 but K(12)=2; K<2 is existential only")

    print("\n[D] Exhaustive ALL-divisor check for 4<=n<=20 (not only unitary divisors).")
    total = 0
    large = 0
    for n in range(4, 21):
        fs = factorizations(n)
        divisors = [(1, [])]
        for p, cap in fs:
            expanded = []
            power = 1
            for e in range(cap + 1):
                if e:
                    power *= p
                for d, oldfs in divisors:
                    expanded.append((d*power, oldfs + ([(p, e)] if e else [])))
            divisors = expanded
        F = factorial(n)
        # Compute rho even when this n is outside the display table.
        rn = rho(n, primes, Ws)
        for d, dfs in divisors:
            assert F % d == 0
            total += 1
            t = len(dfs)
            if 2*d*d >= F:
                large += 1
                assert t >= rn, (n, d, rn, dfs)
                # Full raw inequality, independently of the rho consequence.
                ld = log_factorization_interval(dfs)
                ok = proves_le(ld, iscale(Ws[t], n)) if t else (d == 1)
                assert ok, (n, d, "raw support inequality failed")
        print("n=%d divisors=%d large=%d rho=%d" % (n, len(divisors),
              sum(1 for d, _ in divisors if 2*d*d >= F), rn))
    print("all-divisor totals: checked=%d satisfying_size=%d" % (total, large))

    print("\n[E] Adverse relaxation of the size hypothesis.")
    n = 12
    assert rhos[n] == 2
    d = 2
    assert factorial(n) % d == 0
    assert len(factor_integer(d, primes)) == 1
    assert 2*d*d < factorial(n)
    print("n=12 X=2: X|n!, omega=1, rho=2, but 2X^2=%d<n!=%d" %
          (2*d*d, factorial(n)))
    print("Thus deleting 2X^2>=n! makes the claimed lower-envelope lemma false.")
    # Congruence/gcd without the exact product is insufficient to reconstruct B.
    n, x = 6, 5
    assert (x-1)*(x+1) == 24 and factorial(n) == 720
    assert (x-1)*(x+1) != factorial(n)
    print("adverse reconstruction control: n=6,x=5 gives (x-1)(x+1)=24, whereas n!=720")

    print("\nALL ASSERTIONS PASSED")


if __name__ == "__main__":
    main()

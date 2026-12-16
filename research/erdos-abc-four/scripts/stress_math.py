"""Independent, exact and bounded arithmetic checks for the four deductions."""
from array import array
from bisect import bisect_right
from functools import lru_cache
from hashlib import sha256
from math import comb, factorial, gcd, isqrt, prod
import json


def require(condition, detail):
    if not condition:
        raise AssertionError(detail)


def factor(n):
    """Trial division for the small positive operands of the tests."""
    require(n >= 1, n)
    result = {}
    p = 2
    while p * p <= n:
        while n % p == 0:
            result[p] = result.get(p, 0) + 1
            n //= p
        p += 1 if p == 2 else 2
    if n > 1:
        result[n] = 1
    return result


def factorial_divisors(n):
    divisors = [1]
    for p in range(2, n + 1):
        if factor(p) != {p: 1}:
            continue
        power, quotient = 1, n // p
        while quotient:
            power *= p ** quotient
            quotient //= p
        old = tuple(divisors)
        while power > 1:
            divisors.extend(power * d for d in old)
            power //= p
    return sorted(divisors)


def span_checks():
    minima = []
    for n in range(2, 27):
        total = factorial(n)
        best = tuple(range(2, n + 1)) if n >= 3 else (1, 2)
        divisors = factorial_divisors(n)
        for i, a in enumerate(divisors):
            if a * a >= total:
                break
            stop = bisect_right(divisors, a + best[-1] - best[0] - 1)
            for j in range(i + 1, stop):
                b = divisors[j]
                if total % (a*b):
                    continue
                rem = total // (a*b)
                # Each successive interior divisor may be used zero or one times.
                reachable = {1: ()}
                for d in divisors[i + 1:j]:
                    if rem % d == 0:
                        reachable.update({k*d: v + (d,) for k, v in reachable.items()
                                          if rem % (k*d) == 0})
                if rem in reachable:
                    best = (a, *reachable[rem], b)
                    break
        require(prod(best) == total and list(best) == sorted(set(best)), (n, best))
        width = best[-1] - best[0]
        missing = sorted(set(range(best[0], best[-1] + 1)) - set(best))
        h = n - width
        exponents = factor(prod(missing) * factorial(h))
        require(all(p**e <= best[-1] for p, e in exponents.items()), (n, 'valuation bound'))
        require(factor(factorial(h)).get(2, 0) == h - h.bit_count(), (n, 'Legendre'))
        for q in (2, 6, 30, 210, 2310):
            phi = sum(gcd(i, q) == 1 for i in range(q))
            coprime = sum(gcd(i, q) == 1 for i in missing)
            require(coprime <= ((width // q) + 1) * phi, (n, q, 'omission sieve'))
        minima.append({'n': n, 'width': width, 'witness': best})
    # A second algorithm enumerates increasing factorizations without a width bound.
    def partitions(rem, minimum):
        if rem >= minimum:
            yield (rem,)
        for d in range(minimum, isqrt(rem) + 1):
            if rem % d == 0:
                for tail in partitions(rem // d, d+1):
                    yield (d, *tail)
    for row in minima[:9]:
        choices = [seq for tail in partitions(factorial(row['n']), 2)
                   for seq in [tail, (1, *tail)] if len(seq) >= 2]
        require(row['width'] == min(s[-1]-s[0] for s in choices), row)
    return minima


def tails(rem, maximum):
    if rem == 1:
        yield ()
        return
    for a in range(2, maximum + 1):
        f = factorial(a)
        if f > rem:
            break
        if rem % f == 0:
            for tail in tails(rem // f, a):
                yield (a, *tail)


def list_checks(limit=1_000_000):
    # Sieve of Eratosthenes overwrites each multiple in increasing prime order.
    greatest = array('I', [0]) * (limit + 1)
    for p in range(2, limit + 1):
        if greatest[p] == 0:
            for multiple in range(p, limit+1, p):
                greatest[multiple] = p
    solutions = []
    previous_prime = 0
    intervals = survivors = 0
    for n in range(2, limit + 1):
        if greatest[n] == n:
            previous_prime = n
        pmax = twos = 0
        for a in range(n-1, previous_prime-1, -1):
            x = a + 1
            pmax = max(pmax, greatest[x])
            twos += (x & -x).bit_length() - 1
            if a == n-1:
                continue
            intervals += 1
            # A! contains pmax, so A >= pmax and v2(pmax!) <= v2(Delta).
            if pmax > a or pmax - pmax.bit_count() > twos:
                continue
            delta = prod(range(a+1, n+1))
            if delta % factorial(pmax):
                continue
            survivors += 1
            for tail in tails(delta, min(a, 2*twos + 1)):
                solutions.append((n, (a, *tail)))
    expected_small = sorted((n, t) for n in range(2, 31)
                            for t in tails(factorial(n), n-2))
    require(sorted(row for row in solutions if row[0] <= 30) == expected_small, 'factorial lists')
    for n, seq in solutions:
        require(seq and n-1 > seq[0] and min(seq) >= 2 and tuple(sorted(seq, reverse=True)) == seq
                and prod(factorial(a) for a in seq) == factorial(n), (n, seq))
    second, subintervals = list_crosscheck(limit)
    require(second == sorted(solutions), 'Independent prime-gap census disagrees')
    return {'n_max': limit, 'crosscheck_subintervals': subintervals, 'prime_free_intervals': intervals, 'surviving_intervals': survivors,
            'solutions': sorted(solutions)}


def list_crosscheck(limit):
    """Scan whole prime gaps, then enumerate multiplicities on unbroken runs."""
    prime = bytearray([1]) * (limit+1)
    prime[:2] = bytes(2)
    for p in range(2, isqrt(limit)+1):
        if prime[p]:
            prime[p*p::p] = bytes((limit-p*p)//p + 1)
    ends = [n for n in range(2,limit+1) if prime[n]] + [limit+1]

    @lru_cache(maxsize=2048)
    def expand(value, bound):
        if value == 1:
            return ((),)
        if bound < 2:
            return ()
        results = []
        term = factorial(bound)
        count = 0
        while True:
            results.extend((bound,) * count + rest for rest in expand(value,bound-1))
            if value % term:
                break
            value //= term
            count += 1
        return tuple(results)

    found, intervals = [], 0
    for left, right in zip(ends, ends[1:]):
        last = right-1
        twos = last-last.bit_count() - (left-left.bit_count())
        bound = 2*twos+1
        smooth = factorial(bound)
        start = left+1
        for end in range(left+1, right):
            residual = end
            while (shared := gcd(residual,smooth)) > 1:
                residual //= shared
            if residual > 1:
                start = end+1
                continue
            value = end
            for first in range(end-1, start-1, -1):
                value *= first
                intervals += 1
                a = first-1
                for tail in expand(value,min(bound,a)):
                    found.append((end,(a,*tail)))
    return sorted(found), intervals


def iroot(n, r):
    lo, hi = 0, 1 << ((n.bit_length()+r-1)//r)
    while hi - lo > 1:
        mid = (hi + lo)//2
        if mid**r <= n:
            lo = mid
        else:
            hi = mid
    return hi if hi**r == n else lo


def shift_checks():
    windows = pairs = 0
    for n in range(2, 14):
        f = factorial(n)
        support = set(factor(f))
        for a in range(-n*n, n*n+1):
            N = f+a
            if not a or N < 1:
                continue
            factors = factor(N)
            require(set(factors) & support == set(factor(gcd(f, abs(a)))), (n,a))
            if a == 1:
                require(min(factors) > n, (n,a))
            for r in range(2, 9):
                full = prod(p**e for p,e in factors.items() if e >= r)
                require(full**(r-1) <= (N//prod(factors))**r, (n,a,r))
                pairs += 1
            windows += 1
    witnesses = []
    for n in range(2, 1001):
        f = factorial(n)
        a = isqrt(f)
        require(0 < min(f - a*a, (a+1)**2 - f) <= a, (n, 'factorial square gap'))
    for r in range(2, 9):
        for j in range(2, 97):
            # Dirichlet with Q=j. Compare root intervals using only integer powers.
            for q in range(1,j+1):
                M = 2 * (q << j)**r
                lo = iroot(M,r)
                require(lo**r < M < (lo+1)**r, (M,r))
                k = next((b for b in (lo,lo+1) if
                          (j*b-1)**r < j**r*M < (j*b+1)**r), None)
                if k is not None:
                    break
            require(k is not None, (r,j))
            require(prod(factor(q << 1)) <= 2*j and M != k**r, (q,j,r))
            # The factorisation of k^r - M bounds the distance via its real root.
            require(j*abs(k**r-M) < r*(lo+1)**(r-1), (r,j,k))
            witnesses.append((r,j,q,k))
    return {'signed_shifts': windows, 'threshold_checks': pairs, 'dirichlet_witnesses': len(witnesses),
            'factorial_square_gaps': 999,
            'witness_sha256': sha256(str(witnesses).encode()).hexdigest()}


def product_checks():
    coefficients = []
    for width in range(1, 33):
        # Expand in 1/X through order width, enough to detect the first difference.
        sides = [[1]+[0]*width for _ in range(2)]
        for i in range(width+1):
            exponent = comb(width,i)
            term = [comb(exponent,j)*i**j for j in range(min(width, exponent)+1)]
            old = sides[i%2]
            sides[i%2] = [sum(term[h]*old[j-h] for h in range(min(len(term)-1,j)+1))
                          for j in range(width+1)]
        diff = [u-v for u,v in zip(*sides)]
        require(diff == [0]*width + [-factorial(width-1)], (width,diff))
        coefficients.append(diff[-1])
    # Work in (Z/5^(t+1))[sqrt(8)] using binary powering independent of the lift recurrence.
    for t in range(1, 161):
        modulus = 5**(t+1)
        def mul(z,w):
            a,b = z
            c,d = w
            return ((a*c+8*b*d)%modulus,(a*d+b*c)%modulus)
        exponent = (3*5**(t-1)-1)//2
        unit, acc = (3,1), (1,0)
        while exponent:
            if exponent & 1:
                acc = mul(acc, unit)
            unit = mul(unit,unit)
            exponent //= 2
        x,y = acc
        require((x*x-8*y*y)%modulus == 1, t)
        require(gcd(8*y*y+2,modulus)==5**t, t)
    return {'binomial_widths': len(coefficients), 'pell_exact_valuations': 160}


if __name__ == '__main__':
    print(json.dumps({'393': span_checks(), '373': list_checks(), '977': shift_checks(),
                      '935': product_checks()}, indent=2))

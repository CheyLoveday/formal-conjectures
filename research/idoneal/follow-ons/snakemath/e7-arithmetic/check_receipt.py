"""Check a trace-census receipt, its search endpoints, and the recorded wheel sizes."""
import argparse
import csv
from fractions import Fraction
from math import isqrt, prod
from pathlib import Path


if not __debug__:
    raise RuntimeError("Run the receipt checker with Python assertions enabled")


LOWER = 31 * 10**19


def is_prime(n):
    return n >= 2 and all(n % d for d in range(2, isqrt(n) + 1))


def upper_endpoint(exponent, cutoff):
    coefficient = Fraction(6, 5) if exponent == 6 else Fraction(1)
    upper_log = Fraction(49243 if exponent == 6 else 58308, 1000)
    term = total = Fraction(1)
    for j in range(1, 201):
        term *= upper_log / j
        total += term
    # exp(upper_log) exceeds this partial sum, so log(4*cutoff**e) < upper_log.
    assert 4 * cutoff**exponent < total
    assert coefficient * upper_log**2 < cutoff
    # The derivative of log(4*x**e)^2 / x has sign 2e-log(4*x**e).
    # At x>=cutoff>=9>exp(2), it is negative.
    assert cutoff >= 9


def check(exponent, path):
    low, high = (2063, 2910) if exponent == 6 else (691, 3400)
    assert 4 * low**exponent < LOWER
    upper_endpoint(exponent, high)
    primes = [q for q in range(low+1, high) if is_prime(q)]
    with path.open() as f:
        rows = list(csv.DictReader(f))
    assert [int(row['q']) for row in rows] == primes
    trace_count = 0
    for q, row in zip(primes, rows):
        N = 4 * q**exponent
        xmax = isqrt(N-LOWER)
        vmax = isqrt(N//LOWER)
        assert int(row['max_x']) == xmax and int(row['max_v']) == vmax
        assert int(row['surviving_traces']) == 0
        if 'wheel_residues' in row:
            sizes = []
            for r in (3, 5, 7, 11, 13, 17, 19):
                residues = ((x*x - N) % r for x in range(r))
                sizes.append(sum(pow(z, (r-1)//2, r) == r-1 or
                                 (z == 0 and r <= vmax) for z in residues))
            assert int(row['wheel_residues']) == prod(sizes)
        trace_count += xmax + 1
    print(f'Exponent {exponent}: all {len(rows)} primes {primes[0]}..{primes[-1]}, '
          f'{trace_count} nonnegative traces before sieving, zero survivors.')


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('exponent', type=int, choices=(6, 7))
    parser.add_argument('receipt', type=Path)
    args = parser.parse_args()
    check(args.exponent, args.receipt)

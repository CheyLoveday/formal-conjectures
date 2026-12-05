"""Exact checks for the cuboid parity formula and the unique strict triple list."""
import argparse
from math import gcd, isqrt, prod
from pathlib import Path
from runpy import run_path

UNIQUE = (11, 14, 17, 19, 20, 27, 32, 34, 36, 43, 46, 49, 52, 64, 67,
          73, 82, 97, 100, 142, 148, 163, 193)
WEAK_UNIQUE = (3, 5, 7, 8, 9, 12, 13, 14, 16, 25, 28, 34, 37, 46, 82, 142)


def factors(n):
    exponents = {}
    p = 2
    while p * p <= n:
        while n % p == 0:
            n //= p
            exponents[p] = exponents.get(p, 0) + 1
        p += 1
    if n > 1:
        exponents[n] = 1
    return exponents


def cuboid_formula(n):
    total = 1
    for p, e in factors(2 * n).items():
        chi = (0, 1, -1)[p % 3]
        total *= 1 + (p - chi) * ((p**e - 1) // (p - 1))
    correction = 0
    if n % 2 == 0:
        m = n
        while m % 2 == 0:
            m //= 2
        correction = prod(e + 1 for e in factors(3 * m**2).values())
    numerator = total + 2 - 3 * correction
    assert numerator % 6 == 0
    return numerator // 6


def direct_count(N, *, strict):
    # For a fixed minimum edge x, y <= z implies y <= sqrt(N+x²)-x.
    count = 0
    for x in range(1, isqrt(N // 3) + 1):
        for y in range(x + int(strict), isqrt(N + x*x) - x + 1):
            z, r = divmod(N - x*y, x + y)
            if r == 0 and z >= y + int(strict):
                count += 1
    return count


def check_unique():
    conductors = [f for f in range(1, 289)
                  if sum(gcd(f, a) == 1 for a in range(1, f + 1)) <= 12]
    assert max(conductors) == 42
    limit = 1555 * max(conductors)**2 // 4
    assert limit == 685755
    counts = bytearray(limit + 1)
    increment = bytes(min(k + 1, 2) for k in range(256))
    for a in range(1, isqrt(limit // 3) + 1):
        for b in range(a + 1, isqrt(limit + a*a) - a + 1):
            step = a + b
            first = a*b + step*(b + 1)
            counts[first::step] = counts[first::step].translate(increment)
    assert tuple(n for n, v in enumerate(counts) if v == 1) == UNIQUE
    for n in range(1, 1001):
        assert counts[n] == min(2, direct_count(n, strict=True))
    print(f'A093669: {len(UNIQUE)} terms through the proved global bound {limit}; maximum {max(UNIQUE)}.')
    euler = run_path(str(Path(__file__).resolve().parents[2] / 'check_finite.py'))['EULER']
    candidates = sorted(set(euler) | set(UNIQUE))
    assert len(candidates) == 88
    assert tuple(n for n in candidates if direct_count(n, strict=False) == 1) == WEAK_UNIQUE
    print(f'A093670: all 88 candidates checked; {len(WEAK_UNIQUE)} terms, largest {max(WEAK_UNIQUE)}.')


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--bfile', type=Path, help="Huber's b375785.txt")
    args = parser.parse_args()
    for n in range(1, 151):
        assert direct_count(3*n*n, strict=False) == cuboid_formula(n)
    for n in range(1, 10001):
        assert cuboid_formula(n) % 2 == 1
    print('A375785: direct count for n=1..150; exact formula odd for n=1..10000.')
    if args.bfile:
        rows = [tuple(map(int, line.split())) for line in args.bfile.read_text().splitlines()
                if line.strip() and not line.startswith('#')]
        assert [n for n, _ in rows] == list(range(1, 10001))
        assert all(cuboid_formula(n) == count for n, count in rows)
        print('A375785: all 10,000 published counts agree with the exact formula.')
    weak_exceptions = (1, 2, 4, 6, 10, 18, 22, 30, 42, 58, 70, 78, 102,
                       130, 190, 210, 330, 462)
    assert tuple(n for n in range(1, 1849) if direct_count(n, strict=False) == 0) == weak_exceptions
    print('A025052: 18 weak-triple exceptions through 1848; maximum 462.')
    check_unique()


if __name__ == '__main__':
    main()

"""Check the unique minimum-volume cuboid against direct triples and Huber's table."""
import argparse
from math import isqrt, prod
from pathlib import Path


def minimizer(n):
    if n < 1:
        raise ValueError("A cube has positive integer edge length")
    surface_half = 3 * n * n
    m = surface_half + 1
    if n % 2:
        return (1, 1, (surface_half - 1) // 2)
    p = 3
    while p * p <= m:
        if m % p == 0:
            return (1, p - 1, m // p - 1)
        p += 2
    return (2, 2, surface_half // 4 - 1)


def direct_minimizers(n):
    surface_half = 3 * n * n
    best = None
    winners = []
    for x in range(1, n + 1):
        for y in range(x, isqrt(surface_half + x*x) - x + 1):
            z, remainder = divmod(surface_half - x*y, x + y)
            if remainder or z < y:
                continue
            volume = x*y*z
            if best is None or volume < best:
                best, winners = volume, []
            if volume == best:
                winners.append((x, y, z))
    return winners


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--bfile", type=Path)
    args = parser.parse_args()
    for n in range(1, 201):
        if direct_minimizers(n) != [minimizer(n)]:
            raise ArithmeticError(f"Counterexample at cube edge {n}")
    print("Unique minimizing sides match direct enumeration for n=1..200.")
    if args.bfile:
        rows = [tuple(map(int, line.split())) for line in args.bfile.read_text().splitlines()
                if line.strip() and not line.startswith("#")]
        if [n for n, _ in rows] != list(range(1, 10001)):
            raise ValueError("Expected the complete 10,000-row table")
        for n, volume in rows:
            if prod(minimizer(n)) != volume:
                raise ArithmeticError(f"Volume discrepancy at cube edge {n}")
        print("Every predicted volume agrees with Huber's 10,000 rows.")


if __name__ == "__main__":
    main()

"""Verify the finite leaves of the exponent-seven order classification.

Python 3.9+. No packages, network access, or class-group oracle are required.
The proof reducing the infinite domain to these leaves is in ORDERS.md.
"""
import argparse
from ast import literal_eval
from fractions import Fraction
from math import factorial, gcd, isqrt
from pathlib import Path


def prime(n):
    return n >= 2 and all(n % k for k in range(2, isqrt(n) + 1))


def reduced_forms(d):
    """Primitive positive Gauss-reduced forms of negative discriminant d."""
    for a in range(1, isqrt(-d // 3) + 1):
        for b in range(-a, a + 1):
            c, remainder = divmod(b * b - d, 4 * a)
            if remainder or a > c or gcd(gcd(a, b), c) != 1:
                continue
            if b < 0 and (a == c or abs(b) == a):
                continue
            yield a, b, c


def class_number(d):
    return sum(1 for _ in reduced_forms(d))


def seventh_power_candidates():
    # For f=2 the base has odd class number, is split at 2, and |d| <= 512.
    for p in range(7, 513, 8):
        if prime(p):
            yield -p, 2
    # The only additional ordinary-unit case has 7 ramified.
    yield -7, 7
    yield -7, 14


def log_bound(q, upper):
    """Positive Taylor terms give exp(upper) > q and hence log(q) < upper."""
    return sum((upper**j / factorial(j) for j in range(200)), Fraction(0)) > q


def verify_cutoff(exponent, constant, q, upper_log):
    # Past q, x / (log x)^(2e) increases. Verify log(q)>2e using exp(1)<3.
    if not (q > 3 ** (2 * exponent) and log_bound(q, upper_log)):
        raise ArithmeticError("Logarithm bracket failed")
    if 4 * (constant * upper_log**2) ** exponent >= q:
        raise ArithmeticError("Split-prime bound does not exclude this cutoff")


def fundamental(d):
    if d % 4 == 0 and (d // 4) % 4 in (2, 3):
        d //= 4
    elif d % 4 != 1:
        return False
    return all(d % (i*i) for i in range(2, isqrt(-d) + 1))


def verify_published_tables(directory):
    prescribed = set()
    boundary = set()
    for exponent in (1, 2, 4):
        for line in (directory / f"Table-{exponent}.txt").read_text().splitlines():
            if not line.startswith("Group='"):
                continue
            group, values = line.split("': ", 1)
            invariants = group.removeprefix("Group='").split(" x ")
            if invariants.count("Z4") <= 1:
                prescribed.update(literal_eval(values))
            if exponent <= 2:
                boundary.update(d for d in literal_eval(values) if d % 2 or d == -4)
    fields = sum(fundamental(d) for d in prescribed)
    counts = len(boundary), fields, len(prescribed) - fields
    if counts != (37, 226, 199):
        raise ArithmeticError(counts)
    print(f"Boundary CM discriminants, Voight fields and nonmaximal orders: {counts}")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--tables", type=Path, help="Directory of Ross Table-{1,2,4}.txt files")
    args = parser.parse_args()
    candidates = list(seventh_power_candidates())
    exact = []
    for d, f in candidates:
        delta = d * f**2
        h = class_number(delta)
        if h % 7:
            continue
        # A group of order 7 is cyclic. Larger multiples need an exponent check.
        if h == 7:
            exact.append(delta)
        elif h % 49 == 0:
            raise ArithmeticError(f"Unclassified 7-rank case at {delta}")
        # For 7 | h, 49 ∤ h and h != 7 a different prime divides h.
    exact.sort(reverse=True)
    expected = [-284, -343, -604, -892, -1372, -1852, -1948]
    if exact != expected:
        raise ArithmeticError(exact)
    if (class_number(-28), class_number(-431), class_number(-4027)) != (1, 21, 9):
        raise ArithmeticError("Wrong class-number control")
    print(f"{len(candidates)} candidates; seven nonmaximal orders: {exact}")
    for e, c, q, upper in [
        (6, Fraction(6, 5), 25 * 10**20, Fraction(493, 10)),
        (7, Fraction(1), 22 * 10**24, Fraction(584, 10)),
    ]:
        verify_cutoff(e, c, q, upper)
        print(f"exponent {e}: |d| < {q} using the cited split-prime bound")
    if args.tables:
        verify_published_tables(args.tables)


if __name__ == "__main__":
    main()

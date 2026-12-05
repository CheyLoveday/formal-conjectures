"""Global strict and weak multiplicity census from Kimura's field tables."""
import argparse
import csv
import hashlib
import lzma
from functools import cache
from math import isqrt, prod
from pathlib import Path
from runpy import run_path

FIELD_CAPS = {
    "075a201c8e7cce6c0b6013423a5d96c6308452afab2fa79882388fc46d8b0c45": 1000,
    "07100ea3589ab2b490122fa69b438cd5393bdcd2e547dfc29bb3b5c86f9f24c0": 2000,
}
EULER = run_path(str(Path(__file__).resolve().parents[2] / "check_finite.py"))["EULER"]


def primes_through(limit):
    sieve = bytearray([1]) * (limit + 1)
    for p in range(2, isqrt(limit) + 1):
        if sieve[p]:
            sieve[p*p::p] = bytes((limit - p*p) // p + 1)
    return [p for p in range(2, limit + 1) if sieve[p]]


def factor(n, primes):
    parts = {}
    for p in primes:
        if p * p > n:
            break
        while n % p == 0:
            parts[p] = parts.get(p, 0) + 1
            n //= p
    if n > 1:
        parts[n] = 1
    return parts


def kronecker_prime(d, p):
    if p == 2:
        if d % 2 == 0:
            return 0
        return 1 if d % 8 in (1, 7) else -1
    v = pow(d, (p - 1) // 2, p)
    return -1 if v == p - 1 else v


def read_fields(path, cap):
    digest = hashlib.sha256()
    with lzma.open(path, "rb") as file:
        for row in file:
            digest.update(row)
            magnitude, h = map(int, row.split())
            if h <= cap:
                yield -magnitude, h
    if FIELD_CAPS.get(digest.hexdigest(), 0) < cap:
        raise ValueError("Unknown field data or inadequate class-number coverage")


def conductor_lists(limit, primes):
    # f <= 2*limit^2. Among numbers with t distinct prime factors the
    # ratio f/phi(f) is largest on the first t primes.
    primorial = denominator = 1
    for p in primes:
        if primorial * p > 2 * limit**2:
            break
        primorial *= p
        denominator *= p - 1
    phi = list(range(limit * primorial // denominator + 1))
    for p in range(2, len(phi)):
        if phi[p] == p:
            for j in range(p, len(phi), p):
                phi[j] -= phi[j] // p
    by_phi = sorted((value, f) for f, value in enumerate(phi) if f and value <= limit)

    @cache
    def choices(cap):
        return [(f, factor(f, primes)) for value, f in by_phi if value <= cap]

    return choices


def order_counts(d, h, base_factors, f, factors, units, cap):
    magnitude = -d * f**2
    if magnitude % 4:
        return
    h_factor = 1
    h_sum = 1
    powers = base_factors.copy()
    for p, v in factors.items():
        split = p - kronecker_prime(d, p)
        h_factor *= split * p**(v - 1)
        h_sum *= 1 + split * ((p**v - 1) // (p - 1))
        powers[p] = powers.get(p, 0) + 2 * v
    if f > 1 and h * h_factor > units * cap:
        return
    n = magnitude // 4
    # Sum of primitive class numbers across all admissible contents.
    correction, rem = divmod(h * (h_sum - 1), units)
    if rem:
        raise ArithmeticError("Nonintegral ring class contribution")
    total_forms = h + correction
    v2 = powers.pop(2) - 2
    odd_tau = prod(v + 1 for v in powers.values())
    tau = (v2 + 1) * odd_tau
    square = int(isqrt(n)**2 == n)
    diagonal = (tau + square) // 2
    boundary = max(1, v2) * odd_tau
    strict, rem = divmod(total_forms - boundary, 2)
    if strict < 0 or rem:
        raise ArithmeticError(f"Impossible form count at {n}")
    return n, strict, strict + boundary - diagonal


def census(fields, kmax):
    cap = 4 * kmax
    # Kimura's h<=2000 theorem bounds |d| by 1,062,350,083.
    primes = primes_through(isqrt(1_062_350_083))
    choices = conductor_lists(3 * cap, primes)
    bins = [[[] for _ in range(kmax + 1)] for _ in range(2)]
    field_count = 0
    for d, h in fields:
        field_count += 1
        if -d > 1_062_350_083:
            raise ValueError("Field discriminant exceeds factorization range")
        units = 3 if d == -3 else 2 if d == -4 else 1
        base = factor(-d, primes)
        for f, factors in choices(units * cap // h):
            counts = order_counts(d, h, base, f, factors, units, cap)
            if counts is None:
                continue
            n, strict, weak = counts
            for rows, k in zip(bins, (strict, weak)):
                if k <= kmax:
                    rows[k].append(n)
    # h <= 4k is for k > 0. Euler's classification separately covers strict zero.
    if set(bins[0][0]) != set(EULER):
        raise ArithmeticError("Need separate coverage of Euler's zero row")
    return bins, field_count


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("fields", type=Path)
    parser.add_argument("output", type=Path)
    parser.add_argument("--through", type=int, default=45)
    args = parser.parse_args()
    if not 4 <= args.through <= 500:
        parser.error("Require 4 <= through <= 500 for the Euler check and h <= 2000 table")
    fields = read_fields(args.fields, 4 * args.through)
    bins, field_count = census(fields, args.through)
    with args.output.open("w", newline="") as out:
        writer = csv.writer(out, lineterminator="\n")
        writer.writerow(["k", "strict_min", "strict_max", "strict_count",
                         "weak_min", "weak_max", "weak_count"])
        for k, (s, w) in enumerate(zip(*bins)):
            writer.writerow([k, min(s,default=None), max(s,default=None), len(s),
                             min(w,default=None), max(w,default=None), len(w)])
    print(f"{field_count} fields with h <= {4 * args.through}; "
          f"{sum(map(len,bins[0]))} strict and {sum(map(len,bins[1]))} weak inputs classified")


if __name__ == "__main__":
    main()

"""Evaluate Yu's fixed-test-function explicit formula with outward Decimal intervals."""

import argparse
import sys
from dataclasses import dataclass
from decimal import Decimal, ROUND_FLOOR, ROUND_CEILING, getcontext
from functools import cache
from pathlib import Path

from yu_certificate import load_entries, primes

getcontext().prec = 40
D = Decimal


if not __debug__:
    sys.exit("Mathematical checks require assertions, so run Python without -O.")


@dataclass(frozen=True)
class Interval:
    lo: Decimal
    hi: Decimal

    def __add__(self, other):
        return Interval(
            (self.lo + other.lo).next_minus(), (self.hi + other.hi).next_plus()
        )

    def __neg__(self):
        return Interval(-self.hi, -self.lo)

    def __sub__(self, other):
        return self + (-other)

    def __mul__(self, other):
        corners = [x * y for x in (self.lo, self.hi) for y in (other.lo, other.hi)]
        return Interval(min(corners).next_minus(), max(corners).next_plus())

    def __truediv__(self, other):
        assert other.lo > 0
        return self * Interval((1 / other.hi).next_minus(), (1 / other.lo).next_plus())

    def absolute(self):
        return Interval(
            D(0) if self.lo <= 0 <= self.hi else min(abs(self.lo), abs(self.hi)),
            max(abs(self.lo), abs(self.hi)),
        )

    def unary(self, function):
        # exp, ln, and sqrt are increasing and correctly rounded by Python Decimal.
        return Interval(function(self.lo).next_minus(), function(self.hi).next_plus())


def point(n):
    return Interval(D(n), D(n))


@cache
def q_series(j, den):
    """Bound sum exp(-(2k+3/2)t)/(2k+3/2)^2 at t=j/den, including at zero."""
    total = point(0)
    t = point(j) / point(den)
    if j == 0:
        end = 500
        for k in range(end):
            b = point(2 * k) + point("1.5")
            total = total + point(1) / (b * b)
        b = point(2 * end) + point("1.5")
        integral = point(1) / (point(2) * b)
        tail = integral + Interval(D(0), (point(1) / (b * b)).hi)
    else:
        ratio = (-point(2) * t).unary(D.exp)
        term = (-point("1.5") * t).unary(D.exp)
        # The geometric upper tail is valid at any stopping index.
        end = (20 * den + j - 1) // j
        for k in range(end):
            b = point(2 * k) + point("1.5")
            total = total + term / (b * b)
            term = term * ratio
        b = point(2 * end) + point("1.5")
        tail = Interval(D(0), (term / (b * b * (point(1) - ratio))).hi)
    return total + tail


@cache
def log_integer(n):
    return point(n).unary(D.ln)


@cache
def omega_lower():
    # psi(3/4) = -gamma + pi/2 - 3 log(2). Classical bounds 3.14159 < pi < 3.14160.
    pi = Interval(D("3.14159"), D("3.14160"))
    n = 4096
    harmonic = sum((point(1) / point(k) for k in range(1, n + 1)), point(0))
    euler = harmonic - log_integer(n) + Interval(-(point(1) / point(n)).hi, D(0))
    return pi.unary(D.ln) + euler - pi / point(2) + point(3) * log_integer(2)


def evaluate(entry):
    cutoff, den, f = entry["X"], entry["den"], entry["f"]
    count = len(f)
    g = [sum(x * y for x, y in zip(f, f[j:])) for j in range(count)] + [0, 0]
    jumps = [den * (g[j + 1] - 2 * g[j] + g[j - 1]) for j in range(1, count + 1)]
    total = point(sum(jumps)) * q_series(0, den)
    for j, jump in enumerate(jumps, 1):
        total = total - point(jump) * q_series(j, den)
    support = (point(count) / point(den)).unary(D.exp)
    limit = int(support.lo)
    assert limit == int(support.hi)
    for p in primes(limit):
        logarithm = log_integer(p)
        n, k = p, 1
        while n <= limit:
            z = logarithm * point(k * den)
            j = int(z.lo)
            assert j == int(z.hi) and j < count
            weight = (
                logarithm
                * (point(g[j]) + point(g[j + 1] - g[j]) * (z - point(j)))
                / point(n).unary(D.sqrt)
            )
            if p > cutoff:
                total = total + weight.absolute()
            else:
                total = total + (weight if k % 2 else -weight)
            n *= p
            k += 1
    return omega_lower() - point(2) * total / point(g[0])


def main(path):
    entries = load_entries(path)
    upper = 39 * 10**29  # EKN Table 2, under ERH for imaginary quadratic fields.
    for q, printed in ((4703, "71.692"), (3511, "61.051"), (3319, "59.268")):
        result = evaluate(entries[q])
        assert result.lo > D(printed) and result.hi < D(printed) + D("0.002")
        assert result.lo > log_integer(upper).hi
        tick = D("0.0000001")
        low = result.lo.quantize(tick, rounding=ROUND_FLOOR)
        high = result.hi.quantize(tick, rounding=ROUND_CEILING)
        previous = log_integer(upper).hi.quantize(tick, rounding=ROUND_CEILING)
        print(
            f"{q}: explicit-formula lower interval [{low}, {high}], previous log upper {previous}"
        )
        upper = 4 * q**7
    print("Resulting upper bound on least split prime: 3319")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("archive", type=Path)
    main(parser.parse_args().archive)

"""Recompute Yu Proposition 7.1 for both character parities and bound the first split prime of an exponent-six imaginary quadratic field."""

import argparse
from decimal import ROUND_CEILING, ROUND_FLOOR
from functools import cache
from hashlib import sha256
import json
from pathlib import Path
from zipfile import ZipFile

from verify_profiles import D, Interval, log_integer, omega_lower, point, q_series
from yu_certificate import ARCHIVE_SHA, primes

DATA_SHA = "52073b21ee142c99cb40afcafff89f28ec6408e3090b1fd30d8120e061baffa1"
ODD = ((4051, "62.985"), (3079, "54.199"), (2731, "50.684"))
EVEN_CONTROLS = ((4297, "66.224"), (3023, "54.684"), (2647, "50.214"))


def load_ramified(path):
    assert sha256(path.read_bytes()).hexdigest() == ARCHIVE_SHA
    with ZipFile(path) as data:
        raw = data.read("small-quadratic-residues-grh/anc/cert_D.json")
    assert sha256(raw).hexdigest() == DATA_SHA
    source = json.loads(raw)
    assert source["C"] == [6, 5] and sorted(p["a"] for p in source["parts"]) == [0, 1]
    return {p["a"]: {v["X"]: v for v in p["chain"]} for p in source["parts"]}


@cache
def even_q(j, den):
    """Q for even characters. Bound the omitted exponential sum by a decreasing integral."""
    t = point(j) / point(den)
    end = (22 * den + j - 1) // j if j else 500
    step = (-point(2) * t).unary(D.exp) if j else point(1)
    numerator = (-point("0.5") * t).unary(D.exp) if j else point(1)
    partial = point(0)
    for k in range(end):
        b = point(2 * k) + point("0.5")
        partial = partial + numerator / (b * b)
        numerator = numerator * step
    b = point(2 * end) + point("0.5")
    # Sum_{k>=end} b_k^-2 is between 1/(2b) and 1/(2b)+1/b^2.
    integral = point(1) / (point(2) * b)
    upper = numerator * (integral + point(1) / (b * b))
    lower = D(0) if j else integral.lo
    return partial + Interval(lower, upper.hi)


def positive_part(v):
    return Interval(max(D(0), v.lo), max(D(0), v.hi))


def evaluate(entry, parity):
    cutoff, den, f, lam = entry["X"], entry["den"], entry["f"], entry["lam"]
    assert parity in (0, 1) and den > 0 and 0 <= lam[0] and lam[1] > 0
    assert all(isinstance(v, int) for v in f)
    multiplier = point(lam[0]) / point(lam[1])
    count = len(f)
    autocorrelation = [sum(x * y for x, y in zip(f, f[j:])) for j in range(count)] + [
        0,
        0,
    ]
    g0 = point(autocorrelation[0])

    def archimedean(j):
        return q_series(j, den) if parity else even_q(j, den)

    slopes = [
        den * (x - 2 * y + z)
        for x, y, z in zip(autocorrelation, autocorrelation[1:], autocorrelation[2:])
    ]
    total = point(sum(slopes)) * archimedean(0)
    for j, slope in enumerate(slopes, 1):
        total = total - point(slope) * archimedean(j)
    exp_support = (point(count) / point(den)).unary(D.exp)
    limit = int(exp_support.lo)
    assert limit == int(exp_support.hi) and cutoff <= limit
    correction = point(0)
    charged = 0
    for prime in primes(limit):
        logp = log_integer(prime)
        contribution = point(0)
        power, k = prime, 1
        while power <= limit:
            pos = point(k * den) * logp
            j = int(pos.lo)
            assert j == int(pos.hi) and j < count
            g = point(autocorrelation[j]) + point(
                autocorrelation[j + 1] - autocorrelation[j]
            ) * (pos - point(j))
            weight = g * logp / point(power).unary(D.sqrt)
            if prime <= cutoff:
                contribution = contribution + (weight if k % 2 else -weight)
            else:
                total = total + weight.absolute()
            power *= prime
            k += 1
        if prime <= cutoff:
            total = total + contribution
            unclipped = -contribution - multiplier * g0 * logp
            assert unclipped.hi < 0 or unclipped.lo > 0
            adjustment = positive_part(unclipped)
            correction = correction + adjustment
            charged += adjustment.lo > 0
    omega = omega_lower()
    if parity == 0:
        # psi(3/4)-psi(1/4)=pi, by the digamma reflection formula.
        omega = omega + Interval(D("3.14159"), D("3.14160"))
    bound = (omega - point(2) * (total + correction) / g0) / (
        point(1) + point(2) * multiplier
    )
    assert correction.hi >= 0
    return bound, charged


def verify(path):
    entries = load_ramified(path)
    for parity, targets in ((1, ODD), (0, EVEN_CONTROLS)):
        upper = 25 * 10**24
        for cutoff, published in targets:
            interval, charged = evaluate(entries[parity][cutoff], parity)
            # Published entries are printed to three decimal places, rounded down.
            assert interval.hi > D(published) and interval.lo < D(published) + D(
                "0.001"
            )
            assert interval.lo > D(published) - D("0.001") and interval.hi < D(
                published
            ) + D("0.002")
            previous = log_integer(upper).hi
            if parity == 1:
                assert interval.lo > previous
                upper = 4 * cutoff**6
            unit = D("0.0000001")
            low = interval.lo.quantize(unit, rounding=ROUND_FLOOR)
            high = interval.hi.quantize(unit, rounding=ROUND_CEILING)
            message = f"parity={parity} X={cutoff} lower-bound interval=[{low}, {high}] charged primes={charged}"
            if parity == 1:
                message += f" previous log upper={previous.quantize(unit, rounding=ROUND_CEILING)}"
            print(message)
    print(
        "Imaginary exponent-six conclusion: least split prime <= 2731, |D| <=",
        4 * 2731**6,
    )


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("archive", type=Path)
    verify(parser.parse_args().archive)

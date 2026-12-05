"""Certify bounded one- and two-competitor relations to the first beta ordinate."""

import argparse
from concurrent.futures import ThreadPoolExecutor
from fractions import Fraction
from math import gcd
from hashlib import sha256
import json
from pathlib import Path
import os
import subprocess
import tempfile
from zipfile import ZipFile

from refine import BITS, build, refine

HERE = Path(__file__).resolve().parent
ARCHIVE_SHA = "29d264e85d4af3480fff2631466e1b3a4d80fc64bc7602592bd0daf6d6f14f3d"
SEED_SHA = "9a813e175dba97ecbd3d8816543fdd096f2dec478b077cd198cedb5273c4cb18"
REFINER_SHA = "26aee7c226b23cdccef6a6fc42ac53ad25826e2f2682ceb1d30902c80d95302a"


def simplest(ln, ld, un, ud):
    """Smallest denominator in the inclusive rational interval, and its Farey parents."""
    if not (0 < ln * ud <= un * ld < ud * ld):
        raise ValueError("Expected a nonempty interval inside (0,1)")
    a, b, c, d = 0, 1, 1, 1
    while True:
        p, q = a + c, b + d
        if p * ld < ln * q:
            steps = (ln * b - ld * a - 1) // (ld * c - ln * d)
            a, b = a + steps * c, b + steps * d
        elif p * ud > un * q:
            steps = (ud * c - un * d - 1) // (un * b - ud * a)
            c, d = c + steps * a, d + steps * b
        else:
            # This is a complete independently verifiable lower bound for the interval.
            if not (
                b * c - a * d == 1
                and a * ld < ln * b
                and c * ud > un * d
                and ln * q <= p * ld
                and p * ud <= un * q
                and q == b + d
            ):
                raise ArithmeticError("Invalid unimodular sandwich")
            return (p, q, a, b, c, d)
        if steps < 1:
            raise ArithmeticError("Stern-Brocot jump made no progress")


def one(centers, retain_table=False):
    v = centers[0]
    rows = []
    for i, t in enumerate(centers[1:], start=2):
        answer = simplest(v - 1, t + 1, v + 1, t - 1)
        rows.append((answer[1], i, answer))
    if retain_table:
        table = (
            "index left_numerator left_denominator right_numerator right_denominator\n"
        )
        table += "".join(f"{i} {a} {b} {c} {d}\n" for _, i, (_, _, a, b, c, d) in rows)
        if table.encode() != (HERE / "farey256.txt").read_bytes():
            raise ValueError("Retained Farey witnesses differ")
    rows.sort()
    den_min, i, certificate = rows[0]
    p, q, a, b, c, d = certificate
    grid = centers[i - 1]
    assert abs(q * v - p * grid) <= p + q
    if retain_table:
        # A separate continued-fraction implementation gives the nearest rational
        # to each interval's midpoint with denominator below the claimed minimum.
        for competitor in centers[1:]:
            left = Fraction(v - 1, competitor + 1)
            right = Fraction(v + 1, competitor - 1)
            midpoint = (left + right) / 2
            closest = midpoint.limit_denominator(den_min - 1)
            if left <= closest <= right:
                raise ArithmeticError("Independent denominator exclusion failed")
    return {
        "competitors": len(rows),
        "minimum_compatible_denominator": den_min,
        "attaining_indices": [j for d0, j, _ in rows if d0 == den_min],
        "first_witness": {
            "index": i,
            "numerator": p,
            "denominator": q,
            "left": [a, b],
            "right": [c, d],
            "absolute_grid_residual": abs(q * v - p * grid),
            "radius_units": p + q,
        },
        "next_competitor_denominator": rows[1][0],
    }


def small_controls():
    # Compare accelerated Farey descent to literal denominator enumeration, including endpoint contacts.
    for den in range(3, 24):
        for i in range(1, den):
            for j in range(i, den):
                p, q, *_ = simplest(i, den, j, den)
                brute = next(
                    b
                    for b in range(1, den + 1)
                    if (i * b + den - 1) // den <= (j * b) // den
                )
                if q != brute or not i * q <= p * den <= j * q:
                    raise ArithmeticError("Small Farey domain mismatch")


def brute_two(xs, cap, same_sign):
    v = xs[0]
    best = None
    hits = 0
    for k in range(2, cap + 1):
        for a in range(1, k):
            for q in range(1, k + 1 - a):
                b = q if same_sign else -q
                for i in range(1, len(xs)):
                    for j in range(1, len(xs)):
                        if i >= j if same_sign else i == j:
                            continue
                        gap = abs(k * v - a * xs[i] - b * xs[j]) - k - a - q
                        best = gap if best is None else min(gap, best)
                        hits += int(gap <= 0)
    return best, hits


def two(seeds, cap):
    with tempfile.TemporaryDirectory(prefix="beta-two-") as temp:
        exe = Path(temp) / "verify"
        subprocess.run(
            [
                os.environ.get("CXX", "c++"),
                "-O3",
                "-std=c++17",
                "-Wall",
                "-Wextra",
                str(HERE / "two.cpp"),
                "-o",
                str(exe),
            ],
            check=True,
        )

        def run(xs, n):
            data = "".join(f"{c}\n" for c in xs).encode()
            return json.loads(subprocess.check_output([exe, str(n)], input=data))

        for sample in (
            [1001, 1600, 2404, 3400, 6102],
            [1000, 1701, 2302, 3703, 4308],
            [1003, 2011, 3020, 4002, 8111],
        ):
            result = run(sample, 8)
            for label in ("plus", "mixed"):
                direct = brute_two(sample, 8, label == "plus")
                if (result[label]["margin_units"], result[label]["hits"]) != direct:
                    raise ArithmeticError("Two-term oracle mismatch")
        result = run(seeds, cap)
    for label in ("plus", "mixed"):
        row = result[label]
        k, i, j, a, b, delta = row["witness_k_i_j_a_b_distance"]
        if not (
            1 < min(i, j)
            and i != j
            and max(i, j) <= len(seeds)
            and 0 < abs(a) + abs(b) <= k <= cap
            and ((b > 0 and i < j) if label == "plus" else b < 0)
            and a > 0
            and abs(k * seeds[0] - a * seeds[i - 1] - b * seeds[j - 1]) == delta
            and row["margin_units"] == delta - k - abs(a) - abs(b)
            and 0 < row["margin_units"] < result["discarded_margin_lower"]
            and row["hits"] == 0
        ):
            raise ArithmeticError("Unsupported two-term relation certificate")
    return result


def global_probes(centers, workers):
    one_cap, positive_cap = 4096, 544
    scale = 1 << BITS
    v = centers[0]
    if positive_cap * (v + 1) >= 6000 * scale:
        raise ArithmeticError("The one-unknown-high-ordinate reduction is invalid")
    if v + 1 >= 7 * scale or 7 * one_cap >= 25_000_000:
        raise ArithmeticError("A positive relation may exceed Platt's finite height")
    targets = [[], []]
    for k in range(1, one_cap + 1):
        for p in range(1, k * (v + 1) // (3000 * scale) + 1):
            if gcd(k, p) == 1:
                targets[0].append((k * v, k, p))
    for k in range(2, positive_cap + 1):
        available = k * (v + 1) - 3000 * scale
        for ci in centers[1:]:
            count = min(k - 1, available // (ci - 1))
            if count < 1:
                break
            for p in range(1, count + 1):
                targets[1].append((k * v - p * ci, k + p, 1))
    results = []
    with tempfile.TemporaryDirectory(prefix="beta-global-probe-") as scratch:
        exe = Path(scratch) / "verify"
        env = build(HERE / "probe.c", exe)
        adverse = subprocess.run(
            [exe], input=f"{v} 1 1\n".encode(), env=env, capture_output=True
        )
        if adverse.returncode != 1:
            raise ArithmeticError(
                "An interval containing the first actual beta zero passed the nonzero test"
            )

        def probe(block):
            data = "".join(
                f"{mid} {radius} {den}\n" for mid, radius, den in block
            ).encode()
            counts = tuple(
                map(int, subprocess.check_output([exe], input=data, env=env).split())
            )
            if len(counts) != 2 or sum(counts) != len(block):
                raise ArithmeticError("Incomplete direct Hardy evaluation")
            return counts

        with ThreadPoolExecutor(max_workers=workers) as pool:
            for group in targets:
                parts = list(
                    pool.map(
                        probe, [group[n : n + 96] for n in range(0, len(group), 96)]
                    )
                )
                results.append(
                    {
                        "enclosures": len(group),
                        "positive": sum(x for x, _ in parts),
                        "negative": sum(y for _, y in parts),
                    }
                )
    return {
        "one_k_cap": one_cap,
        "two_positive_k_cap": positive_cap,
        "hardy_abs_lower": "2^-40",
        "one_checks": results[0],
        "two_positive_checks": results[1],
        "census_alone_global_one": 3000 * scale // (v + 1),
        "census_alone_global_two_positive": (3000 * scale + centers[1] - 1) // (v + 1),
        "known_zero_control": "rejected",
    }


def main():
    if not __debug__:
        raise RuntimeError("Run without -O")
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--round2", type=Path, default=HERE.parent / "inputs/round2.zip"
    )
    parser.add_argument("--workers", type=int, default=4)
    args = parser.parse_args()
    if args.workers < 1:
        raise ValueError("Positive worker count required")
    if sha256(args.round2.read_bytes()).hexdigest() != ARCHIVE_SHA:
        raise ValueError("Unexpected parent archive identity")
    with ZipFile(args.round2) as z:
        coarse = z.read("inputs/beta-census-3000.txt")
        source = z.read("lattice/bracket.c")
    if (
        sha256(source).hexdigest() != REFINER_SHA
        or sha256(coarse).hexdigest() != SEED_SHA
    ):
        raise ValueError("Archive inputs differ")
    seeds = [int(x) for x in coarse.splitlines()]
    small_controls()
    lowers = one(seeds)
    centers = refine(source, seeds, args.workers)
    fine = "".join(f"{x}\n" for x in centers).encode()
    if fine != (HERE / "centers256.txt").read_bytes():
        raise ValueError("Fresh interval centers differ from the retained table")
    cap = 640
    report = {
        "positive_zero_count": len(centers),
        "parent_sha256": ARCHIVE_SHA,
        "seed_sha256": SEED_SHA,
        "fine_bits": BITS,
        "fine_sha256": sha256(fine).hexdigest(),
        "coarse_one": lowers,
        "fine_one": one(centers, retain_table=True),
        "two": two(seeds, cap),
        "global": global_probes(centers, args.workers),
        "farey_table_sha256": sha256((HERE / "farey256.txt").read_bytes()).hexdigest(),
    }
    print(json.dumps(report, sort_keys=True, indent=2))


if __name__ == "__main__":
    main()

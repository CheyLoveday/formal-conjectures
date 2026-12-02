"""Exact finite spectral and density checks for the reverse mod-four race."""
import bisect
import hashlib
import json
import os
from fractions import Fraction as F
from math import prod
from pathlib import Path


DEFAULT_CENSUS = Path(__file__).resolve().parents[2] / "snakemath/prime-race/beta-census-3000.txt"
CENSUS = Path(os.environ.get("RACE_CENSUS", DEFAULT_CENSUS))
SCALE = 2**42
KERNELS = ([[1, 2, 3, 3, 2, 1]] * 2 + [[1, 2, 2, 1]] * 3 +
           [[1, 2, 1]] * 3 + [[1, 1]] * 3)


def combinations(zeros, degrees):
    lists = [[0], [0]]
    for center, degree in zip(zeros, degrees):
        side = min(range(2), key=lambda j: len(lists[j]))
        lists[side] = [s + k * center for s in lists[side] for k in range(-degree, degree + 1)]
    return lists[0], sorted(lists[1])


def transfer():
    # BMOR partial summation and the squared-multiplicity dyadic tail.
    log2 = F(694, 1000)
    term = total = F(1)
    for n in range(1, 8):
        term *= log2 / n
        total += term
    assert total > 2 and 4 * log2 < 3 and 5 * log2 < 4
    H = 2**34
    logH = 34 * log2
    error_at_H = F(3, 10) * (2*log2+logH) + F(22, 5)
    small_error_integral = (F(3, 10) * (4 + 1) + F(22, 5)) / 6
    B = 1 + logH/3 + error_at_H/H + logH**2/6 + small_error_integral
    assert B < 103
    L = logH + log2
    tail = F(10, H) * (2*L**2 + 4*L*log2 + 6*log2**2)
    assert tail < F(75, 10**8)
    d = F(2, 10**9)
    gap = F(253, 10**9) - 103*d
    assert gap > 0 and tail*d < gap**2
    return {"head_supremum_upper": 103, "tail_energy_upper": "75/100000000",
            "strict_reverse_density_lower": "2/1000000000"}


def check():
    if not __debug__:
        raise RuntimeError("Run without -O so all exact checks are active.")
    data = CENSUS.read_bytes()
    centers = list(map(int, data.splitlines()))
    degrees = [len(row) - 1 for row in KERNELS]
    selected = centers[:len(degrees)]
    uncertainty = sum(degrees)
    limit = sum(d * (c + 1) for c, d in zip(selected, degrees))
    assert len(centers) == 3130 and all(u < v for u, v in zip(centers, centers[1:]))
    assert centers[0] - 1 > 6 * SCALE and limit < 456 * SCALE
    left, right = combinations(selected, degrees)
    tests = [(0, 0, 1)] + [(g, 1, int(i < len(degrees))) for i, g in enumerate(centers) if g-1 <= limit]
    for target, radius, expected in tests:
        width = uncertainty + radius
        collisions = sum(bisect.bisect_right(right, target - s + width) -
                         bisect.bisect_left(right, target - s - width) for s in left)
        if collisions != expected:
            raise ValueError(f"Frequency {target}/{SCALE} has {collisions} possible hits, expected {expected}.")
    # At g>1/2 the positive function 2g/(1/4+g²) is decreasing.
    upper = [F(g+1, SCALE) for g in selected]
    harmonic = [F(sum(x*y for x,y in zip(k, k[1:])), sum(x*x for x in k)) for k in KERNELS]
    tilt = sum(2*w*t/(F(1,4)+t*t) for w,t in zip(harmonic, upper)) - 1
    maximum = prod(F(sum(k)**2, sum(x*x for x in k)) for k in KERNELS)
    assert tilt / maximum > F(253, 10**9)
    digest = hashlib.sha256(data).hexdigest()
    if digest != "9a813e175dba97ecbd3d8816543fdd096f2dec478b077cd198cedb5273c4cb18":
        raise ValueError("Unrecognized certified zero census")
    return {"census_sha256": digest, "positive_kernel_factors": len(selected),
            "exponent_vectors": len(left)*len(right), "sum_radius_units": uncertainty,
            "targets_including_zero": len(tests), "positive_zero_hits": len(selected),
            "constant_hits": 1, "tilt_over_maximum_lower": "253/1000000000", **transfer()}


if __name__ == "__main__":
    print(json.dumps(check(), indent=2))

"""Minimize the CRT height exactly over every two-residue prime in the same panel."""

from bisect import bisect_left
from math import prod
import json
import sys
from hard_height_audit import (
    Q,
    LIMIT,
    allowed,
    split_roots,
    prime,
    crt,
    root_mod_cube,
    lower_bound,
)


def subset_sums(increments, modulus):
    values = [0]
    for d in increments:
        values.extend([(v + d) % modulus for v in values])
    return values


def min_two_choice(single, twin, left_defect):
    constraints = [(p, 646 % p) for p in single] + [(4, 2), (Q**3, root_mod_cube())]
    if left_defect:
        constraints.append((23, 2))
    A = crt(constraints)
    M = prod(p for p, _ in constraints)
    P = prod(twin)
    # Write X=A+Mk. At each binary prime there are two residue classes for k.
    constant = 0
    increments = []
    for p, (r, s) in twin.items():
        scale = pow(M, -1, p)
        weight = P // p * pow(P // p, -1, p)
        constant += ((r - A) * scale % p) * weight
        increments.append(((s - r) * scale * weight) % P)
    cut = len(increments) // 2
    left = [(constant + k) % P for k in subset_sums(increments[:cut], P)]
    right = sorted(subset_sums(increments[cut:], P))
    # The first point clockwise from -u supplies the minimum cyclic sum for u.
    best = min((u + right[bisect_left(right, (-u) % P) % len(right)]) % P for u in left)
    assert best == min((u + v) % P for u in left for v in right)
    X = A + M * best
    assert all(X % p in vals for p, vals in twin.items())
    out = lower_bound(constraints + [(p, X % p) for p in twin])
    assert int(out["least_positive_X"]) == X
    out["least_multiplier"] = str(best)
    return out


def compute():
    single = []
    twin = {}
    for p in range(3, LIMIT + 1):
        if p % 46 not in (1, 45) or not prime(p):
            continue
        rs = allowed(p, split_roots(p), {x * x % p for x in range((p + 1) // 2)}, 0)
        if len(rs) == 1:
            single.append(p)
        elif len(rs) == 2:
            twin[p] = rs
    assert len(single) == 30 and len(twin) == 19
    return {
        "binary_primes": twin,
        "crt_choices": 2 ** len(twin),
        "odd_S": min_two_choice(single, twin, False),
        "left_defect": min_two_choice(single, twin, True),
    }


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Enable Python assertions")
    sys.set_int_max_str_digits(0)
    print(json.dumps(compute(), indent=2, sort_keys=True))

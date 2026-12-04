#!/usr/bin/env python3
"""Independent exact controls for the round-03 source-bound synthesis.

No project/member code is imported. All predicates use Python integers.
The square search is deliberately bounded and is not an unrestricted result.
"""
import hashlib
import json
import math
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]
SOURCES = [
    "results/erdos398/round-01-invariants/candidates/m2/m2-structural-proof.md",
    ".ultramath/smx7fgh1w/m1/proof.md",
    "results/erdos398/round-02-analytic/candidates/m2/report.md",
]


def factor(n):
    assert n > 0
    out = {}
    p = 2
    while p * p <= n:
        while n % p == 0:
            out[p] = out.get(p, 0) + 1
            n //= p
        p = 3 if p == 2 else p + 2
    if n > 1:
        out[n] = out.get(n, 0) + 1
    return out


def describe_factor(n):
    f = factor(n)
    return {
        "factorization": {str(p): e for p, e in sorted(f.items())},
        "K": max(f.values(), default=0),
        "omega": len(f),
    }


def v2(n):
    assert n > 0
    v = 0
    while n % 2 == 0:
        v += 1
        n //= 2
    return v


# Independent reference square search, with recurring exact factorials.
N_MAX = 6531
hits = []
factorial = 1
for n in range(1, N_MAX + 1):
    factorial *= n
    x = math.isqrt(factorial + 1)
    if x * x == factorial + 1:
        hits.append((n, x))
assert hits == [(4, 5), (5, 11), (7, 71)]

cofactor_data = {}
squarefree_hits = []
prime_power_hits = []
for n, x in hits:
    minus = describe_factor(x - 1)
    plus = describe_factor(x + 1)
    cofactor_data[str(n)] = {"x": x, "x-1": minus, "x+1": plus}
    if min(minus["K"], plus["K"]) <= 1:
        squarefree_hits.append([n, x])
    if min(minus["omega"], plus["omega"]) <= 1:
        prime_power_hits.append([n, x])
assert squarefree_hits == [[4, 5], [5, 11], [7, 71]]
assert prime_power_hits == [[4, 5]]

# These refute only strengthened "both signs" predicates, not existential ones.
sign_controls = []
for n, x, parameter, threshold in [
    (4, 5, "omega", 1),
    (5, 11, "K", 1),
    (7, 71, "omega", 2),
]:
    assert (n, x) in hits
    assert x * x == math.factorial(n) + 1
    km = describe_factor(x - 1)[parameter]
    kp = describe_factor(x + 1)[parameter]
    item = {
        "n": n, "x": x, "parameter": parameter, "threshold": threshold,
        "x-1": km, "x+1": kp,
        "some_sign": min(km, kp) <= threshold,
        "both_signs": max(km, kp) <= threshold,
    }
    assert item["some_sign"] and not item["both_signs"]
    sign_controls.append(item)

# Composite-modulus sign control at the original witness (7,71).
R = 315
assert math.factorial(7) == 5040 and 5040 // 2**v2(5040) == R
assert 15 % 3 == 0 and 15 % 5 == 0 and R % 15 == 0
composite_control = {
    "n": 7, "x": 71, "odd_part": R, "composite_divisor": 15,
    "x_mod_15": 71 % 15, "plus_or_minus_1_mod_15": [1, 14],
    "x_mod_9": 71 % 9, "minus_1_mod_9": 8,
    "x_mod_5": 71 % 5, "plus_1_mod_5": 1,
}
assert composite_control["x_mod_15"] not in composite_control["plus_or_minus_1_mod_15"]
assert composite_control["x_mod_9"] == composite_control["minus_1_mod_9"]
assert composite_control["x_mod_5"] == composite_control["plus_1_mod_5"]

# Exhaustive odd-prime-block subset reconstruction for 4<=n<=29.
# Complementing S preserves both coefficient 2-adic valuations. It does NOT
# interchange the labels and need not preserve |A-B|=2.
subset_hits = {}
complement_controls = []
subset_candidate_count = 0
for n in range(4, 30):
    F = math.factorial(n)
    V = v2(F)
    O = F // 2**V
    blocks = [p**e for p, e in sorted(factor(O).items())]
    valid_for_n = []
    for mask in range(1 << len(blocks)):
        S = 1
        for j, block in enumerate(blocks):
            if mask >> j & 1:
                S *= block
        T = O // S
        A, B = 2 * S, 2**(V - 1) * T
        subset_candidate_count += 1
        assert v2(A) == 1 and v2(B) == V - 1
        if abs(A - B) == 2:
            assert (A + B) % 2 == 0
            x = (A + B) // 2
            assert x * x == F + 1
            valid_for_n.append((x, S, A, B))
    assert len({row[0] for row in valid_for_n}) == len(valid_for_n)
    expected_x = [x for nn, x in hits if nn == n]
    assert sorted({row[0] for row in valid_for_n}) == expected_x
    subset_hits[str(n)] = [row[0] for row in valid_for_n]
    for x, S, A, B in valid_for_n:
        if n in (4, 5, 7):
            Sc = O // S
            Ac, Bc = 2 * Sc, 2**(V - 1) * S
            row = {
                "n": n, "x": x, "V": V, "O": O,
                "S": S, "A": A, "B": B,
                "v2_A_B": [v2(A), v2(B)],
                "complement_S": Sc, "complement_A": Ac, "complement_B": Bc,
                "complement_v2_A_B": [v2(Ac), v2(Bc)],
                "original_difference": abs(A - B),
                "complement_difference": abs(Ac - Bc),
            }
            assert row["original_difference"] == 2
            assert row["complement_v2_A_B"] == row["v2_A_B"] == [1, V - 1]
            assert row["complement_difference"] != 2
            complement_controls.append(row)
assert subset_candidate_count == 2890
assert len(complement_controls) == 3

source_hashes = {}
for rel in SOURCES:
    source_hashes[rel] = hashlib.sha256((ROOT / rel).read_bytes()).hexdigest()

result = {
    "status": "PASS",
    "implementation": "independent standard-library exact-integer control; no member imports",
    "finite_square_search": {
        "domain": [1, N_MAX], "hits": [list(row) for row in hits],
        "squarefree_some_sign_hits": squarefree_hits,
        "prime_power_some_sign_hits": prime_power_hits,
        "scope_warning": "No conclusion for n>6531 and no uniform cofactor coverage.",
    },
    "cofactor_data": cofactor_data,
    "existential_not_both_sign_controls": sign_controls,
    "composite_modulus_control": composite_control,
    "subset_machine": {
        "domain": [4, 29], "candidate_count": subset_candidate_count,
        "solution_x_by_n": subset_hits,
        "complement_controls": complement_controls,
        "scope": "The all-subsets reconstruction passed; complement alone is not a switching operation.",
    },
    "source_sha256": source_hashes,
}
print(json.dumps(result, indent=2, sort_keys=True) + "\n")

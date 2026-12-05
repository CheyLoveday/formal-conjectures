#!/usr/bin/env python3
"""Independent exact precheck for Erdos #939, r=4.

No primary-run data is read.  Only integer arithmetic is used for all
acceptance/rejection decisions.  Python ints are arbitrary precision.
"""
from __future__ import annotations

from collections import Counter
from hashlib import sha256
import json
import math
from pathlib import Path

LIMIT = 1_000_000
BOUNDS = [1, 15, 16, 80, 81, 97, 255, 256, 1023, 1024,
          4095, 4096, 10_000, 100_000, LIMIT]


def factor_trial(n: int) -> dict[int, int]:
    """Complete exact factorization by trial division (for small controls)."""
    if not isinstance(n, int) or n < 1:
        raise ValueError("factor_trial domain is positive integers")
    out: dict[int, int] = {}
    m = n
    d = 2
    while d * d <= m:
        while m % d == 0:
            out[d] = out.get(d, 0) + 1
            m //= d
        d = 3 if d == 2 else d + 2
    if m > 1:
        out[m] = out.get(m, 0) + 1
    # Reconstruct exactly and certify that no composite factor was retained.
    assert math.prod(p**e for p, e in out.items()) == n
    for p in out:
        assert all(p % q != 0 for q in range(2, math.isqrt(p) + 1))
    return dict(sorted(out.items()))


def is_4_full_trial(n: int) -> bool:
    """1 is 4-full vacuously; nonpositive integers are outside the domain."""
    return n >= 1 and all(e >= 4 for e in factor_trial(n).values())


def make_spf(limit: int) -> list[int]:
    """Exact smallest-prime-factor sieve; spf[n]=n iff n is prime or n<2."""
    spf = list(range(limit + 1))
    if limit >= 0:
        spf[0] = 0
    if limit >= 1:
        spf[1] = 1
    for p in range(2, math.isqrt(limit) + 1):
        if spf[p] == p:
            for m in range(p * p, limit + 1, p):
                if spf[m] == m:
                    spf[m] = p
    return spf


def factor_spf(n: int, spf: list[int]) -> dict[int, int]:
    if not 1 <= n < len(spf):
        raise ValueError("factor_spf argument outside sieve")
    out: dict[int, int] = {}
    m = n
    while m > 1:
        p = spf[m]
        assert p >= 2 and spf[p] == p and m % p == 0
        out[p] = out.get(p, 0) + 1
        m //= p
    assert math.prod(p**e for p, e in out.items()) == n
    return dict(sorted(out.items()))


def reference_values(limit: int) -> tuple[set[int], list[int]]:
    """Enumerate by factoring every integer, independently of the generator."""
    spf = make_spf(limit)
    vals = {n for n in range(1, limit + 1)
            if all(e >= 4 for e in factor_spf(n, spf).values())}
    return vals, spf


def exponent_coefficients(e: int) -> tuple[int, int, int, int]:
    """Certificate for e=4*a+5*b+6*c+7*d, using induction e -> e-4."""
    if e < 4:
        raise ValueError("only exponents >=4 are representable")
    if e == 4:
        return (1, 0, 0, 0)
    if e == 5:
        return (0, 1, 0, 0)
    if e == 6:
        return (0, 0, 1, 0)
    if e == 7:
        return (0, 0, 0, 1)
    # Iterated form of the induction step, avoiding recursion-depth limits.
    a, b, c, d = exponent_coefficients(4 + (e - 4) % 4)
    return (a + (e - 4) // 4, b, c, d)


def generated_values_with_duplicates(limit: int) -> list[int]:
    """Return one entry per (x,y,z,w), deliberately not deduplicated."""
    products: list[int] = []
    x = 1
    while x**4 <= limit:
        x4 = x**4
        y = 1
        while x4 * y**5 <= limit:
            x4y5 = x4 * y**5
            z = 1
            while x4y5 * z**6 <= limit:
                x4y5z6 = x4y5 * z**6
                w = 1
                while x4y5z6 * w**7 <= limit:
                    products.append(x4y5z6 * w**7)
                    w += 1
                z += 1
            y += 1
        x += 1
    return products


def fmt_factorization(n: int, factors: dict[int, int]) -> str:
    if n == 1:
        return "1"
    text = " * ".join(f"{p}^{e}" for p, e in factors.items())
    assert math.prod(p**e for p, e in factors.items()) == n
    return text


def radical_from_factorizations(*legs: dict[int, int]) -> int:
    # Set union is essential for adverse non-coprime controls.  For a valid
    # triple the prime sets are pairwise disjoint anyway.
    return math.prod({p for factors in legs for p in factors})


def exact_triple_check(a: int, b: int, factor=factor_trial) -> dict[str, object]:
    """Check the exact two-summand target, with no floating-point predicate."""
    c = a + b
    fa, fb, fc = factor(a), factor(b), factor(c)
    full = [all(e >= 4 for e in f.values()) for f in (fa, fb, fc)]
    gcd = math.gcd(a, b)
    distinct = a != b
    positive = a > 0 and b > 0
    pairwise_coprime = (math.gcd(a, c) == 1 and math.gcd(b, c) == 1)
    rad = radical_from_factorizations(fa, fb, fc)
    # For a valid triple this is exactly q>4/3, because c,rad > 1:
    # 3 log(c) > 4 log(rad) iff c^3 > rad^4.
    quality_gt_4_3 = rad > 1 and c**3 > rad**4
    valid = positive and distinct and gcd == 1 and all(full)
    if valid:
        assert c == a + b and pairwise_coprime
        assert rad**4 <= a * b * c
        assert 4 * a * b * c < c**3
        assert 4 * rad**4 < c**3
        assert quality_gt_4_3 and rad < c
        # gcd condition forces the leg factorizations to be disjoint.
        assert not (set(fa) & set(fb))
    return {
        "a": a, "b": b, "c": c,
        "factorizations": [fmt_factorization(a, fa), fmt_factorization(b, fb),
                           fmt_factorization(c, fc)],
        "positive": positive, "a_ne_b": distinct, "gcd_a_b": gcd,
        "pairwise_coprime": pairwise_coprime,
        "legs_4_full": full, "rad_abc": rad,
        "quality_gt_4_3_exact_power_test": quality_gt_4_3,
        "valid_witness": valid,
    }


def main() -> None:
    assert LIMIT in BOUNDS and BOUNDS == sorted(BOUNDS)
    # All mandated positive and adverse factor controls, independently factored.
    controls = [1, 16, 81, 2**4 * 3**5, 2, 4, 8, 2**4 * 3**3, 97]
    expected = [True, True, True, True, False, False, False, False, False]
    control_rows = []
    for n, wanted in zip(controls, expected):
        f = factor_trial(n)
        got = all(e >= 4 for e in f.values())
        assert got == wanted == is_4_full_trial(n)
        control_rows.append({"n": n, "factorization": fmt_factorization(n, f),
                             "is_4_full": got, "expected": wanted})

    two_legs = exact_triple_check(16, 81)
    assert two_legs["legs_4_full"] == [True, True, False]
    assert not two_legs["valid_witness"]
    repeated = exact_triple_check(16, 16)
    assert repeated["legs_4_full"] == [True, True, True]
    assert not repeated["a_ne_b"] and repeated["gcd_a_b"] == 16
    assert not repeated["valid_witness"]
    # All three legs are 4-full and the legs are distinct, but gcd != 1.
    noncoprime = exact_triple_check(2**4 * 3**4, 2**5 * 3**4)
    assert noncoprime["legs_4_full"] == [True, True, True]
    assert noncoprime["a_ne_b"] and noncoprime["gcd_a_b"] != 1
    assert not noncoprime["valid_witness"]

    # Machine-check the explicit exponent certificate well beyond the small
    # reference interval.  The all-e proof is in phase1/NOTES.md.
    exponent_rows = []
    for e in range(4, 10_001):
        coeff = exponent_coefficients(e)
        assert all(v >= 0 for v in coeff)
        assert 4*coeff[0] + 5*coeff[1] + 6*coeff[2] + 7*coeff[3] == e
        if e <= 20:
            exponent_rows.append({"e": e, "coefficients_4_5_6_7": coeff})

    reference, spf = reference_values(LIMIT)
    generated_list = generated_values_with_duplicates(LIMIT)
    generated = set(generated_list)
    # Duplicate representations must not change the mathematical value set.
    assert len(generated_list) > len(generated)
    reps_1024 = []
    for x in range(1, 7):
        for y in range(1, 5):
            for z in range(1, 4):
                for w in range(1, 3):
                    if x**4 * y**5 * z**6 * w**7 == 1024:
                        reps_1024.append([x, y, z, w])
    assert [1, 4, 1, 1] in reps_1024 and [2, 1, 2, 1] in reps_1024
    assert len(reps_1024) == 2
    assert generated_list.count(1024) == 2

    # Factor-based and generator enumerations must agree at every listed bound,
    # including strict changes at 16, 81, 256, 1024 and 4096.
    bound_rows = []
    for bound in BOUNDS:
        ref_b = {n for n in reference if n <= bound}
        gen_b = {n for n in generated if n <= bound}
        assert ref_b == gen_b, (bound, sorted(ref_b ^ gen_b)[:20])
        bound_rows.append({"bound_inclusive": bound, "count": len(ref_b),
                           "maximum": max(ref_b) if ref_b else None})
    # A strict c-bound convention is tested separately, not inferred.
    assert 16 in {n for n in reference if n <= 16}
    assert 16 not in {n for n in reference if n < 16}

    # Cross-check the two factorization implementations on every reference
    # value up to 10000, plus every mandated control.
    for n in sorted(v for v in reference if v <= 10_000):
        assert factor_trial(n) == factor_spf(n, spf)

    sample_values = sorted(reference)[:30]
    result = {
        "schema": "erdos939-r4-independent-phase1-v1",
        "integer_acceptance_only": True,
        "primary_artifacts_read": False,
        "definition": "n>0 is 4-full iff every exponent in its complete prime factorization is >=4; 1 qualifies vacuously",
        "controls": control_rows,
        "adverse_triples": {"two_legs_only": two_legs,
                            "repeated": repeated,
                            "noncoprime_distinct": noncoprime},
        "exponent_certificate_samples": exponent_rows,
        "exponent_certificates_checked_through": 10_000,
        "reference_limit_inclusive": LIMIT,
        "reference_count": len(reference),
        "generator_rows_with_multiplicity": len(generated_list),
        "generator_unique_count": len(generated),
        "duplicate_1024_representations_x_y_z_w": reps_1024,
        "bound_comparisons": bound_rows,
        "first_30_values": sample_values,
        "largest_reference_value": max(reference),
        "status": "PASS: controls and exact bounded cross-checks; not a witness search and not a nonexistence claim",
        "witness_replay": "NOT_RUN (Phase 1)",
        "primary_lean_finset_replay": "NOT_RUN (Phase 1)",
    }
    Path(__file__).with_name("results.json").write_text(
        json.dumps(result, indent=2, sort_keys=True) + "\n", encoding="utf-8")
    print(json.dumps(result, indent=2, sort_keys=True))


if __name__ == "__main__":
    main()

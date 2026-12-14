#!/usr/bin/env python3
"""Exercise depth distinctions, a late obligation, and tamper rejection."""

import copy
import json
import sys
from math import gcd, isqrt, prod

from prefix_subsets import check_record


def connector(S, d, modulus=None):
    u, previous = 1, 0
    for _ in range((d - 1) // 2):
        u, previous = 2 * S * u - previous, u
        if modulus is not None:
            u %= modulus
    return u - previous if modulus is None else (u - previous) % modulus


def exact_prime_by_fermat(q, factors, witness):
    """An element of full order q-1 certifies primality."""
    assert prod(factors) == q - 1
    for p in factors:
        assert p > 1 and all(p % j for j in range(2, isqrt(p) + 1))
    assert pow(witness, q - 1, q) == 1
    assert all(gcd(pow(witness, (q - 1) // p, q) - 1, q) == 1 for p in set(factors))


def reject(record):
    try:
        check_record(record)
    except AssertionError:
        return
    raise RuntimeError("A mutated certificate was accepted")


def main():
    if not __debug__:
        raise RuntimeError("Keep assertions enabled")
    rows = {row["H"]: row for row in json.load(sys.stdin)}
    assert len(rows) == 13 and all(row["cutoff"] == 100000 for row in rows.values())
    assert rows[343]["obstruction_at_2"] == ["lower", 1]
    assert rows[17]["obligations"] == [[17, "upper", 1], [79153, "primitive", 17]]
    assert [79997, "primitive", 19999] in rows[64]["obligations"]
    assert connector(41, 3) == 81

    high_h = 6543204
    high_H = 6 * high_h**3
    S = 2 * high_H - 1
    assert high_h % 6 == 0 and (high_H - 1) % (23 * 23) % 23 == 0
    assert (high_H - 1) % (23 * 23) != 0
    residue = connector(S, 23, 47**3)
    assert residue == 4 * 47**2
    assert rows[high_H]["obligations"] == [[23, "lower", 1]]

    # H=125 looks closed at the cutoff. Exact Q31 has a new prime beyond it.
    plateau = rows[125]
    assert plateau["obligations"] == [[31, "lower", 1]]
    q = 3240904363
    factors = [2, 3, 31, 101, 172517]
    exact_prime_by_fermat(q, factors, 3)
    assert q > plateau["cutoff"] and (q - 1) % (2 * 31) == 0
    value = connector(249, 31)
    cofactor, remainder = divmod(value, q)
    assert remainder == 0 and cofactor % q
    assert 124 % q and 125 % q  # Q1=1, so the first index here is 31.

    added = copy.deepcopy(rows[high_H])
    added["obligations"].append([47, "primitive", 23])
    added["degree_divisor"] *= 47
    reject(added)

    removed = copy.deepcopy(rows[17])
    removed["obligations"].pop()
    removed["degree_divisor"] = 17
    reject(removed)

    bad_rank = copy.deepcopy(rows[17])
    bad_rank["obligations"][-1][2] = 1
    reject(bad_rank)

    bad_product = copy.deepcopy(rows[17])
    bad_product["degree_divisor"] += 1
    reject(bad_product)

    bad_two = copy.deepcopy(rows[343])
    bad_two["obstruction_at_2"] = None
    reject(bad_two)

    print(
        json.dumps(
            {
                "late_obligation": {
                    "H": 125,
                    "d": 31,
                    "q": q,
                    "Q31": value,
                    "q_minus_one_factors": factors,
                    "primality_witness": 3,
                    "cofactor_mod_q": cofactor % q,
                },
                "retained_depth_two": {
                    "H": high_H,
                    "h": high_h,
                    "d": 23,
                    "q": 47,
                    "residue_mod_q_cubed": residue,
                },
                "rejected_mutations": [
                    "added_depth_two_obligation",
                    "omitted_obligation",
                    "wrong_rank",
                    "wrong_degree_product",
                    "missing_dyadic_obstruction",
                ],
            },
            indent=2,
        )
    )


if __name__ == "__main__":
    main()

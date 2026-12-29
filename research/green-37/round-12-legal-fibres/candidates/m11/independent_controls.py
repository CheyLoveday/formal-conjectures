#!/usr/bin/env python3
"""Lead-authored controls for the scoped m11/d15 review.

These checks do not modify the submitted member artifacts. They repair E1(c),
independently enumerate the usage identities, expose the stale P2 header, and
exhibit posterior reweighting with unchanged legal-fibre cardinality.
"""
import json
import math
import sys
from collections import Counter, defaultdict
from fractions import Fraction
from pathlib import Path

ROOT = Path(__file__).resolve().parent
sys.path.insert(0, str(ROOT / "src"))
from chain_core import Chain, Rat, matched_pencils, proj  # noqa: E402
from pencil_modification import (  # noqa: E402
    build,
    identity_XDZ,
    independence_exact,
    modify,
)


def grouped(chain):
    result = defaultdict(list)
    for state in chain.states:
        result[(state["Zr"], state["Y"])].append(state)
    return result


def posterior(states, denominator):
    total = sum((Fraction(st["w"], denominator) for st in states), Fraction(0))
    return sorted((Fraction(st["w"], denominator) / total for st in states), key=str)


def entropy(probabilities):
    return -sum(float(p) * math.log2(float(p)) for p in probabilities if p)


def corrected_whole_pencil():
    lines, kwargs = matched_pencils(6, 2, 2, 4, Fraction(4, 5))
    chain = Chain(lines, ring=Rat(), **kwargs)

    def key(line):
        a, d = line
        return (int(a[0] / 4), int(d[0] + a[0]), int(d[1]))

    deleted = {g for g in chain.lines if key(g)[0] == 2}
    new, _ = modify(chain, {g: g not in deleted for g in chain.lines})
    independent, worst = independence_exact(new)
    assert len(deleted) == 4 and new.N == 20 and independent and worst == 0.0
    return {
        "deleted": len(deleted),
        "N_prime": new.N,
        "independence_preserved": independent,
        "worst_balance_deviation": worst,
        "note": "The submitted E1(c) reused S and reported N_prime=18; this control actually deletes S3.",
    }


def usage_controls():
    records = []
    for name in ("matched", "varying", "pencil"):
        chain, _ = build(name)
        ring = chain.ring
        used_a, used_b, used_c = Counter(), Counter(), Counter()
        for state in chain.states:
            used_a[state["A"]] += 1
            used_b[state["B"]] += 1
            used_c[state["C"]] += 1
        for g in chain.lines:
            u, v = proj(ring, chain.s, g), proj(ring, chain.v, g)
            direct_a = sum(
                1
                for b in chain.lines
                if proj(ring, chain.s, b) == u
                for c in chain.lines
                if proj(ring, chain.v, c) == proj(ring, chain.v, b)
            )
            direct_c = sum(
                chain.deg_s[proj(ring, chain.s, b)]
                for b in chain.lines
                if proj(ring, chain.v, b) == v
            )
            assert used_a[g] == direct_a == len(chain.Lambda[u])
            assert used_b[g] == chain.deg_s[u] * chain.deg_v[v]
            assert used_c[g] == direct_c
        walks = len(chain.states)
        totals = [sum(used_a.values()), sum(used_b.values()), sum(used_c.values())]
        assert totals == [walks, walks, walks]
        records.append({"chain": name, "walks": walks, "usage_totals": totals, "ok": True})
    return records


def stale_header_control():
    chain, _ = build("matched")
    result = identity_XDZ(chain)
    stale_rhs = result["H_Z"] - result["H_V"]
    discrepancy = result["I_XD_given_Z"] - stale_rhs
    assert result["identity_holds"]
    assert abs(discrepancy) > 3.0
    return {
        "chain": "matched",
        "correct_identity_holds": result["identity_holds"],
        "I_X_D_given_Z": result["I_XD_given_Z"],
        "stale_H_Z_minus_H_V": stale_rhs,
        "stale_identity_discrepancy": discrepancy,
    }


def reweighting_control():
    chain, _ = build("round09")
    old_groups = grouped(chain)
    deleted = chain.lines[0]
    new, _ = modify(chain, {g: g != deleted for g in chain.lines})
    new_groups = grouped(new)
    for output in old_groups.keys() & new_groups.keys():
        old_states, new_states = old_groups[output], new_groups[output]
        if len(old_states) != len(new_states):
            continue
        old_posterior = posterior(old_states, chain.DEN)
        new_posterior = posterior(new_states, new.DEN)
        if old_posterior == new_posterior:
            continue
        assert len(old_states) == len(new_states) == 2
        assert old_posterior == [Fraction(1, 2), Fraction(1, 2)]
        assert new_posterior == [Fraction(71, 143), Fraction(72, 143)]
        old_h, new_h = entropy(old_posterior), entropy(new_posterior)
        assert new_h < old_h
        return {
            "chain": "round09",
            "deleted_direction": str(deleted[1]),
            "output": str(output),
            "L_old": len(old_states),
            "L_new": len(new_states),
            "posterior_old": list(map(str, old_posterior)),
            "posterior_new": list(map(str, new_posterior)),
            "H_old_bits": old_h,
            "H_new_bits": new_h,
            "scope": "A finite missing-case control, not an asymptotic counterexample.",
        }
    raise AssertionError("No unchanged-support reweighting witness found")


def main():
    result = {
        "corrected_whole_pencil": corrected_whole_pencil(),
        "usage_controls": usage_controls(),
        "stale_header_control": stale_header_control(),
        "unchanged_support_reweighted_posterior": reweighting_control(),
        "status": "ALL LEAD CONTROLS PASSED",
    }
    print(json.dumps(result, indent=2, sort_keys=True))


if __name__ == "__main__":
    main()

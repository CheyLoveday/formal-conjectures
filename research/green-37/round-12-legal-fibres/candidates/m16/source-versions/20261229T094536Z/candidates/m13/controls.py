#!/usr/bin/env python3
"""Deterministic hostile controls for the exact full-J oracle.

Run from .ultramath/smy8hzmhr/m13 with python3 -B controls.py.
All graphs are finite controls only; none is represented as Sat(h) or as an
asymptotic adverse sequence.  The final witnesses are hard-coded and fully
replayed; the development search is not part of the evidence for any universal
claim.
"""
from collections import Counter, defaultdict
from fractions import Fraction
import json
import math

from oracle import (
    Chain, F, LogExpr, entropy_counts, ln_rational_interval,
    scalar_lines, six_line_graph,
)


def nine_line_graph():
    """Mixed full-J degree control found in development search trial 56.

    Seed 13012; candidate edges came from U in {-2,-1,0,1,2,3} and V in
    {-3,-1,0,2,4,7,11}, with line (a,d)=(U,V-U), rejecting repeated d.
    This provenance is not a coverage claim.  The witness below is checked
    independently and exhaustively on every one of its 32 genuine walks.
    """
    return scalar_lines([
        (-1, 8), (3, -1), (2, 9), (-2, 4), (0, 0),
        (-1, 12), (-2, 13), (1, 6), (1, 3),
    ])


def polarity_graph(scale=F(1)):
    """A 25-line rational hostile polarity and full-J separation control.

    At s=0,v=1,u=2,r=3,c=1, the special output is (Z,Y)=(0,0).
    The first four lines are its only P_3 fibres.  The remaining lines set
    their (deg_s,deg_v) to (1,1),(6,1),(12,1),(3,4), respectively.
    Scaling both coordinates by a nonzero rational preserves every reported
    mass, degree, bin and collision value.
    """
    scale = F(scale)
    assert scale != 0
    lines = [(0, 0), (-3, 1), (-6, 2), (-12, 4)]
    lines += [(-3, d) for d in range(100, 105)]
    lines += [(-6, d) for d in range(200, 211)]
    lines += [(-12, 400), (-12, 401)]
    lines += [(a, -8 - a) for a in (100, 200, 300)]
    assert len(lines) == 25
    assert len({d for a, d in lines}) == 25
    assert len({a for a, d in lines}) == 7
    return scalar_lines([(scale * a, scale * d) for a, d in lines])


def special_polarity_audit(ch: Chain) -> dict:
    assert (ch.N, ch.s, ch.v, ch.u, ch.c, ch.r) == (
        25, F(0), F(1), F(2), F(1), F(3))
    zero = (F(0),) * ch.dim
    groups = defaultdict(list)
    for w in ch.walks:
        groups[w.output].append(w)
    ws = sorted(groups[(zero, zero)], key=lambda w: w.a)
    assert len(ch.walks) == 211
    assert len(ws) == 4
    assert [w.triple for w in ws] == [(0, 0, 0), (1, 1, 1),
                                      (2, 2, 2), (3, 3, 3)]
    assert [(w.ds, w.dv) for w in ws] == [(1, 1), (6, 1), (12, 1), (3, 4)]
    assert [w.j for w in ws] == [(0, 0), (2, 0), (3, 0), (1, 2)]
    assert len({w.j for w in ws}) == 4
    masses = [ch.mass(w) for w in ws]
    assert masses == [F(1, 25), F(1, 150), F(1, 300), F(1, 300)]
    output_mass = sum(masses, F(0))
    assert output_mass == F(4, 75)
    posterior = [p / output_mass for p in masses]
    assert posterior == [F(3, 4), F(1, 8), F(1, 16), F(1, 16)]
    collision = sum((p * p for p in posterior), F(0))
    assert collision == F(75, 128) and collision > F(1, 2)
    # Every full-J cell at this output is a singleton.
    assert len({w.cell for w in ws}) == 4
    assert all(sum(1 for v in ws if v.cell == w.cell) == 1 for w in ws)

    # Exact entropy in natural logs: H=(19/8)ln2-(3/4)ln3.
    H = entropy_counts(Counter({0: 12, 1: 2, 2: 1, 3: 1}), 16)
    assert H.terms == {2: F(19, 8), 3: F(-3, 4)}
    one_bit_nats = LogExpr.log_int(2)
    excess = H - one_bit_nats
    # Exact proof: H-ln2=(11 ln2-6 ln3)/8>0 because 2^11>3^6.
    assert 2 ** 11 > 3 ** 6
    sign = excess.sign(max_terms=128)
    assert sign == 1
    lo, hi = excess.interval(64)
    assert lo > 0
    return {
        "walks_total": len(ch.walks),
        "special_output_walks": len(ws),
        "degree_pairs": [[w.ds, w.dv] for w in ws],
        "J_pairs": [list(w.j) for w in ws],
        "distinct_full_J_cells": len({w.cell for w in ws}),
        "masses": [str(p) for p in masses],
        "output_mass": str(output_mass),
        "posterior": [str(p) for p in posterior],
        "collision": str(collision),
        "collision_gt_one_half": True,
        "entropy_prime_log_terms_nats": [[str(p), str(c)]
                                          for p, c in sorted(H.terms.items())],
        "entropy_bits_diagnostic": H.diagnostic_float2(),
        "entropy_gt_one_bit_exact_integer_proof": "2^11=2048>729=3^6",
        "entropy_minus_one_bit_interval_sign": sign,
        "entropy_minus_one_bit_interval_terms": 64,
        "entropy_minus_one_bit_interval_lower": str(lo),
        "entropy_minus_one_bit_interval_upper": str(hi),
        "walk_masses_are_genuine_not_unweighted": True,
    }


def scalar_collision_audit(ch: Chain, roster) -> dict:
    """Exhaustive unique-slope collision predicate on every walk pair.

    For scalar A=(a,d), A'=(a',d'), a!=a' and Y=Y', the only possible
    collision slope is r=(a'-a)/(d-d').  The test compares this literal
    predicate with actual (Z_r,Y) equality at every roster slope.
    """
    assert ch.dim == 1
    roster = [F(r) for r in roster]
    collisions = Counter()
    comparisons = 0
    pairs = 0
    for i, w1 in enumerate(ch.walks):
        for w2 in ch.walks[i + 1:]:
            pairs += 1
            for r in roster:
                z1, ww1, y1 = ch.output_at(w1, r)
                z2, ww2, y2 = ch.output_at(w2, r)
                actual = (z1 == z2 and y1 == y2)
                predicted = False
                if y1 == y2 and w1.a != w2.a:
                    a1, d1 = ch.lines[w1.a]
                    a2, d2 = ch.lines[w2.a]
                    assert d1[0] != d2[0]
                    unique_r = (a2[0] - a1[0]) / (d1[0] - d2[0])
                    predicted = (unique_r == r)
                assert actual == predicted, (i, w1.triple, w2.triple, r)
                comparisons += 1
                if actual:
                    assert ww1 == ww2
                    assert len({w1.a, w2.a}) == 2
                    assert len({w1.b, w2.b}) == 2
                    assert len({w1.c, w2.c}) == 2
                    collisions[str(r)] += 1
    return {
        "walk_pairs": pairs,
        "roster": [str(r) for r in roster],
        "roster_heights": [max(abs(r.numerator), r.denominator) for r in roster],
        "ordered_slope_pair_comparisons": comparisons,
        "complete_encoded_domain": "every unordered distinct genuine-walk pair x every roster slope",
        "collision_counts": dict(collisions),
        "unique_slope_predicate_matches_actual": True,
        "common_line_exclusion_on_collisions": True,
    }


def interval_self_test() -> dict:
    values = [F(1, 3), F(1, 2), F(1), F(2), F(3, 2), F(5), F(16, 3)]
    rows = []
    for x in values:
        lo16, hi16 = ln_rational_interval(x, 16)
        lo64, hi64 = ln_rational_interval(x, 64)
        assert lo16 <= lo64 <= hi64 <= hi16
        assert hi64 - lo64 <= hi16 - lo16
        diagnostic = math.log(float(x))
        assert float(lo64) - 1e-12 <= diagnostic <= float(hi64) + 1e-12
        rows.append({"x": str(x), "width16": float(hi16 - lo16),
                     "width64": float(hi64 - lo64)})
    # Exact prime-log independence control: log4-2log2 is identically zero.
    assert (LogExpr.log_int(4) - LogExpr.log_int(2).scale(2)).is_zero()
    return {"values": rows, "log4_minus_2log2_exact_zero": True,
            "float_values_are_diagnostics_only": True}


def compact_stats(stats):
    keys = ["N", "DEN", "walks", "outputs", "full_J_cells", "multi_bin_outputs",
            "nonuniform_full_J_cells", "mixed_degree_product_outputs", "T",
            "T_min_product_formula", "T_max_product_formula_hostile", "TJ",
            "EC", "E_inv_L", "max_within_cell_weight_ratio"]
    return {k: stats[k] for k in keys}


def main():
    report = {"scope": "finite exact hostile controls; no Sat(h) or asymptotic claim"}

    six = Chain(six_line_graph(), s=0, v=1, u=2, c=1, r=3)
    six_stats = six.stats()
    assert six_stats["T"] == "17/18"
    assert six_stats["T_min_product_formula"] == "17/18"
    assert six_stats["T_max_product_formula_hostile"] == "11/12"
    assert six_stats["EC"] == "14/15"
    assert six_stats["nonuniform_full_J_cells"] == 1
    report["six_line_regression"] = {
        "engine": six.crosscheck_engines(),
        "stats": compact_stats(six_stats),
        "witnesses": six.witness_json(),
        "diagonal_identity": six.diagonal_identity_checks(),
        "recoveries": six.recovery_checks(second_slopes=(-1, F(1, 2))),
        "collisions": six.collision_checks((3, -1, F(1, 2))),
    }

    nine = Chain(nine_line_graph(), s=0, v=1, u=2, c=1, r=3)
    nine_stats = nine.stats()
    assert nine_stats["walks"] == 32
    assert nine_stats["T"] == "97/108"
    assert nine_stats["TJ"] == "53/54"
    assert nine_stats["EC"] == "13/15"
    assert F(nine_stats["T"]) < F(nine_stats["TJ"])
    assert nine_stats["multi_bin_outputs"] == 2
    assert nine_stats["nonuniform_full_J_cells"] == 1
    report["nine_line_mixed_degrees"] = {
        "engine": nine.crosscheck_engines(),
        "stats": compact_stats(nine_stats),
        "witnesses": nine.witness_json(),
        "diagonal_identity": nine.diagonal_identity_checks(),
        "recoveries": nine.recovery_checks(second_slopes=(-1, F(1, 2))),
        "collisions": nine.collision_checks((3, -1, F(1, 2))),
        "strict_T_below_TJ": True,
    }

    polarity = Chain(polarity_graph(), s=0, v=1, u=2, c=1, r=3)
    polarity_stats = polarity.stats()
    assert polarity_stats["T"] == "74/75"
    assert polarity_stats["TJ"] == "1"
    assert polarity_stats["EC"] == "2347/2400"
    report["polarity_25_lines"] = {
        "engine": polarity.crosscheck_engines(),
        "stats": compact_stats(polarity_stats),
        "special_output": special_polarity_audit(polarity),
        "diagonal_identity": polarity.diagonal_identity_checks(),
        "recoveries": polarity.recovery_checks(second_slopes=(-1, F(1, 2))),
        "collisions": polarity.collision_checks((3, -1, F(1, 2))),
        "strict_T_below_TJ": F(polarity_stats["T"]) < F(polarity_stats["TJ"]),
    }

    rational = Chain(polarity_graph(F(1, 2)), s=0, v=1, u=2, c=1, r=3)
    rational_stats = rational.stats()
    assert rational_stats["T"] == polarity_stats["T"]
    assert rational_stats["TJ"] == polarity_stats["TJ"]
    assert rational_stats["EC"] == polarity_stats["EC"]
    roster = (3, -1, F(1, 2), F(5, 7))
    report["rational_multi_height"] = {
        "coordinate_scale": "1/2",
        "engine": rational.crosscheck_engines(),
        "stats": compact_stats(rational_stats),
        "special_output": special_polarity_audit(rational),
        "diagonal_identity": rational.diagonal_identity_checks(),
        "recoveries": rational.recovery_checks(second_slopes=(-1, F(1, 2), F(5, 7))),
        "collisions": rational.collision_checks(roster),
        "literal_pair_audit": scalar_collision_audit(rational, roster),
    }
    vector_lines = [
        ((F(0), F(0)), (F(1), F(0))),
        ((F(0), F(0)), (F(0), F(1))),
        ((F(1), F(0)), (F(1), F(1))),
        ((F(1), F(1)), (F(2), F(-1))),
        ((F(-1), F(2)), (F(1), F(2))),
        ((F(2), F(-1)), (F(-1), F(1))),
    ]
    vector = Chain(vector_lines, s=0, v=1, u=2, c=1, r=3)
    vector_stats = vector.stats()
    assert vector.dim == 2 and vector_stats["walks"] == 11
    report["vector_rational_control"] = {
        "dimension": vector.dim,
        "engine": vector.crosscheck_engines(),
        "stats": compact_stats(vector_stats),
        "diagonal_identity": vector.diagonal_identity_checks(),
        "recoveries": vector.recovery_checks(second_slopes=(-1, F(1, 2))),
        "collisions": vector.collision_checks((3, -1, F(1, 2))),
        "scalar_shift_checks_applicable": False,
    }
    report["interval_self_test"] = interval_self_test()

    with open("controls.json", "w", encoding="utf-8") as fh:
        json.dump(report, fh, indent=2, ensure_ascii=False)
        fh.write("\n")
    print("six-line: walks=14 T=17/18 min-product=17/18 max-product-hostile=11/12 EC=14/15")
    print("nine-line: walks=32 T=97/108<TJ=53/54 EC=13/15 multi-bin=2 nonuniform-full-J=1")
    print("25-line: walks=211 posterior=(3/4,1/8,1/16,1/16) H>1 bit C=75/128>1/2")
    print("25-line: T=74/75<TJ=1 EC=2347/2400; four distinct special-output J cells")
    print("rational scale=1/2: all masses/statistics unchanged; literal multi-height pair audit passed")
    print("vector rational control: dimension=2, walks=11, direct/completion and recoveries passed")
    print("c=r-u diagonal legal-fibre identity passed on every applicable output")
    print("ALL DETERMINISTIC CONTROLS PASSED")


if __name__ == "__main__":
    main()

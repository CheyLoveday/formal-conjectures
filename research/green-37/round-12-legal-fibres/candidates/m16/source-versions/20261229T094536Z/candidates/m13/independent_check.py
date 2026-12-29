#!/usr/bin/env python3
"""Independent literal replay; intentionally does not import oracle.py.

The only sampler used here is the defining one: choose B, then A in its
P_s-fibre and C in its P_v-fibre, with mass 1/(N deg_s deg_v).  Known-answer
certificates are checked on unscaled and rationally scaled valid graphs.
Deliberately tampered certificates must be rejected.
"""
from collections import Counter, defaultdict
from copy import deepcopy
from fractions import Fraction
import json
import platform
import sympy as sp

F = Fraction


def flog2(n):
    return n.bit_length() - 1


def direct_walks(lines, scale=F(1)):
    """Literal scalar genuine sampler, with no completion-oracle code."""
    scale = F(scale)
    lines = [(F(a) * scale, F(d) * scale) for a, d in lines]
    N = len(lines)
    assert len({d for a, d in lines}) == N
    s, v, u, c, r = map(F, (0, 1, 2, 1, 3))
    sfiber = defaultdict(list)
    vfiber = defaultdict(list)
    for i, (a, d) in enumerate(lines):
        sfiber[a + s * d].append(i)
        vfiber[a + v * d].append(i)
    lam = c * (r - s) / (r - u)
    walks = []
    for bi, (ba, bd) in enumerate(lines):
        U = ba + s * bd
        V = ba + v * bd
        ds, dv = len(sfiber[U]), len(vfiber[V])
        for ai in sfiber[U]:
            aa, ad = lines[ai]
            for ci in vfiber[V]:
                ca, cd = lines[ci]
                X = aa + u * ad
                Y = X + c * cd
                Z = aa + r * ad
                W = U + lam * cd
                walks.append({
                    "triple": (ai, bi, ci), "U": U, "V": V,
                    "D": cd, "X": X, "Y": Y, "Z": Z, "W": W,
                    "ds": ds, "dv": dv, "J": (flog2(ds), flog2(dv)),
                    "mass": F(1, N * ds * dv),
                })
    assert sum((w["mass"] for w in walks), F(0)) == 1
    # Both endpoint marginals and the middle marginal are exactly uniform.
    for key in ("triple",):
        for index in range(3):
            dist = Counter()
            for w in walks:
                dist[w[key][index]] += w["mass"]
            assert len(dist) == N
            assert all(p == F(1, N) for p in dist.values())
    return lines, walks


def statistics(walks, N):
    groups = defaultdict(list)
    cells = defaultdict(list)
    for w in walks:
        groups[(w["Z"], w["Y"])].append(w)
        cells[(w["Z"], w["Y"], w["J"])].append(w)
    T = sum((max(w["mass"] for w in ws) for ws in groups.values()), F(0))
    TJ = sum((max(w["mass"] for w in ws) for ws in cells.values()), F(0))
    EC = F(0)
    for ws in groups.values():
        po = sum((w["mass"] for w in ws), F(0))
        EC += sum((w["mass"] ** 2 for w in ws), F(0)) / po
    min_formula = sum((F(1, N * min(w["ds"] * w["dv"] for w in ws))
                       for ws in groups.values()), F(0))
    max_formula = sum((F(1, N * max(w["ds"] * w["dv"] for w in ws))
                       for ws in groups.values()), F(0))
    assert T == min_formula
    assert T * T <= EC <= T
    assert T <= TJ
    return {
        "walks": len(walks), "outputs": len(groups), "full_J_cells": len(cells),
        "T": str(T), "TJ": str(TJ), "EC": str(EC),
        "min_product_formula": str(min_formula),
        "max_product_formula": str(max_formula),
        "groups": groups, "cells": cells,
    }


def public_stats(stats):
    return {k: v for k, v in stats.items() if k not in ("groups", "cells")}


def diagonal_audit(lines, walks, stats):
    """Literal c=r-u diagonal-pencil identity, independent of the oracle."""
    N = len(lines)
    expected = defaultdict(list)
    for i, (a, d) in enumerate(lines):
        expected[a + 3 * d].append(i)
    actual = stats["groups"]
    assert {o for o in actual if o[0] == o[1]} == {(z, z) for z in expected}
    total_mass = F(0)
    for z, indices in expected.items():
        ws = actual[(z, z)]
        assert sorted(w["triple"][0] for w in ws) == sorted(indices)
        assert all(w["triple"] == (w["triple"][0],) * 3 for w in ws)
        expected_mass = F(0)
        expected_cells = Counter()
        for i in indices:
            a, d = lines[i]
            ds = sum(a2 == a for a2, d2 in lines)
            dv = sum(a2 + d2 == a + d for a2, d2 in lines)
            expected_mass += F(1, N * ds * dv)
            expected_cells[(flog2(ds), flog2(dv))] += 1
        assert sum((w["mass"] for w in ws), F(0)) == expected_mass
        assert Counter(w["J"] for w in ws) == expected_cells
        total_mass += expected_mass
    for w in walks:
        assert (w["Y"] == w["Z"]) == (w["triple"][0] == w["triple"][1] == w["triple"][2])
    return {
        "applicable": True, "condition": "c=r-u",
        "diagonal_outputs": len(expected), "diagonal_walks": N,
        "diagonal_event_mass": str(total_mass),
        "outer_pencil_diagonal_and_full_J_formulas_match": True,
        "Y_eq_Z_iff_A_eq_B_eq_C": True,
    }


def six_lines():
    return [(-3, 0), (-3, 4), (-2, 1), (3, 2), (3, 3), (3, 5)]


def six_report(scale=F(1)):
    scale = F(scale)
    lines, walks = direct_walks(six_lines(), scale)
    stats = statistics(walks, len(lines))
    assert public_stats(stats) == {
        "walks": 14, "outputs": 13, "full_J_cells": 13,
        "T": "17/18", "TJ": "17/18", "EC": "14/15",
        "min_product_formula": "17/18", "max_product_formula": "11/12",
    }
    special = stats["groups"][(F(9) * scale, F(9) * scale)]
    assert len(special) == 2
    assert {w["mass"] for w in special} == {F(1, 12), F(1, 18)}
    assert {(w["ds"], w["dv"]) for w in special} == {(2, 1), (3, 1)}
    assert {w["J"] for w in special} == {(1, 0)}
    output_mass = sum((w["mass"] for w in special), F(0))
    assert output_mass == F(5, 36)
    posterior = sorted((w["mass"] / output_mass for w in special), reverse=True)
    assert posterior == [F(3, 5), F(2, 5)]
    diagonal = diagonal_audit(lines, walks, stats)
    assert diagonal["diagonal_walks"] == 6
    return {
        "scale": str(scale), "lines": [[str(a), str(d)] for a, d in lines],
        **public_stats(stats),
        "diagonal_identity": diagonal,
        "special_output_Z_Y": [str(F(9) * scale), str(F(9) * scale)],
        "special_masses": sorted((str(w["mass"]) for w in special)),
        "special_degree_pairs": sorted([w["ds"], w["dv"]] for w in special),
        "special_J_pairs": sorted(list(w["J"]) for w in special),
        "special_posterior_descending": [str(p) for p in posterior],
        "special_output_mass": str(output_mass),
        "max_product_formula_equals_direct": F(stats["max_product_formula"]) == F(stats["T"]),
    }


def validate_six(report):
    expected = {
        "walks": 14, "outputs": 13, "full_J_cells": 13,
        "T": "17/18", "TJ": "17/18", "EC": "14/15",
        "min_product_formula": "17/18", "max_product_formula": "11/12",
        "special_masses": ["1/12", "1/18"],
        "special_degree_pairs": [[2, 1], [3, 1]],
        "special_J_pairs": [[1, 0], [1, 0]],
        "special_posterior_descending": ["3/5", "2/5"],
        "special_output_mass": "5/36",
        "max_product_formula_equals_direct": False,
    }
    for key, value in expected.items():
        if report.get(key) != value:
            raise ValueError(("invalid six-line certificate", key, report.get(key), value))
    scale = F(report["scale"])
    if report["special_output_Z_Y"] != [str(9 * scale), str(9 * scale)]:
        raise ValueError("invalid scaled special output")
    diagonal = report.get("diagonal_identity", {})
    if not diagonal.get("outer_pencil_diagonal_and_full_J_formulas_match") or diagonal.get("diagonal_walks") != 6:
        raise ValueError("invalid diagonal identity certificate")
    return True


def polarity_lines():
    lines = [(0, 0), (-3, 1), (-6, 2), (-12, 4)]
    lines += [(-3, d) for d in range(100, 105)]
    lines += [(-6, d) for d in range(200, 211)]
    lines += [(-12, 400), (-12, 401)]
    lines += [(a, -8 - a) for a in (100, 200, 300)]
    assert len(lines) == 25
    return lines


def polarity_report(scale=F(1)):
    scale = F(scale)
    lines, walks = direct_walks(polarity_lines(), scale)
    stats = statistics(walks, len(lines))
    assert public_stats(stats) == {
        "walks": 211, "outputs": 208, "full_J_cells": 211,
        "T": "74/75", "TJ": "1", "EC": "2347/2400",
        "min_product_formula": "74/75", "max_product_formula": "19/20",
    }
    special = sorted(stats["groups"][(F(0), F(0))], key=lambda w: w["triple"][0])
    assert [w["triple"] for w in special] == [(0, 0, 0), (1, 1, 1),
                                              (2, 2, 2), (3, 3, 3)]
    assert [(w["ds"], w["dv"]) for w in special] == [(1, 1), (6, 1), (12, 1), (3, 4)]
    assert [w["J"] for w in special] == [(0, 0), (2, 0), (3, 0), (1, 2)]
    assert len({w["J"] for w in special}) == 4
    masses = [w["mass"] for w in special]
    assert masses == [F(1, 25), F(1, 150), F(1, 300), F(1, 300)]
    output_mass = sum(masses, F(0))
    assert output_mass == F(4, 75)
    posterior = [p / output_mass for p in masses]
    assert posterior == [F(3, 4), F(1, 8), F(1, 16), F(1, 16)]
    collision = sum((p * p for p in posterior), F(0))
    assert collision == F(75, 128) and collision > F(1, 2)
    assert all(sum(1 for v in special if v["J"] == w["J"]) == 1 for w in special)

    H = -sum((sp.Rational(p.numerator, p.denominator) * sp.log(sp.Rational(p.numerator, p.denominator))
              for p in posterior), sp.Integer(0))
    expected_H = sp.Rational(19, 8) * sp.log(2) - sp.Rational(3, 4) * sp.log(3)
    assert sp.simplify(H - expected_H) == 0
    # H-ln2=(11 ln2-6 ln3)/8>0, exactly because 2^11>3^6.
    assert 2 ** 11 > 3 ** 6
    diagonal = diagonal_audit(lines, walks, stats)
    assert diagonal["diagonal_walks"] == 25
    return {
        "scale": str(scale), "lines": [[str(a), str(d)] for a, d in lines],
        **public_stats(stats),
        "diagonal_identity": diagonal,
        "special_triples": [list(w["triple"]) for w in special],
        "special_degree_pairs": [[w["ds"], w["dv"]] for w in special],
        "special_J_pairs": [list(w["J"]) for w in special],
        "special_masses": [str(p) for p in masses],
        "special_output_mass": str(output_mass),
        "special_posterior": [str(p) for p in posterior],
        "special_collision": str(collision),
        "special_distinct_J_cells": 4,
        "entropy_nats": "19/8*log(2)-3/4*log(3)",
        "entropy_bits_diagnostic": float(H / sp.log(2)),
        "entropy_gt_one_bit_integer_proof": "2^11=2048>729=3^6",
    }


def validate_polarity(report):
    expected = {
        "walks": 211, "outputs": 208, "full_J_cells": 211,
        "T": "74/75", "TJ": "1", "EC": "2347/2400",
        "min_product_formula": "74/75", "max_product_formula": "19/20",
        "special_triples": [[0, 0, 0], [1, 1, 1], [2, 2, 2], [3, 3, 3]],
        "special_degree_pairs": [[1, 1], [6, 1], [12, 1], [3, 4]],
        "special_J_pairs": [[0, 0], [2, 0], [3, 0], [1, 2]],
        "special_masses": ["1/25", "1/150", "1/300", "1/300"],
        "special_output_mass": "4/75",
        "special_posterior": ["3/4", "1/8", "1/16", "1/16"],
        "special_collision": "75/128", "special_distinct_J_cells": 4,
        "entropy_nats": "19/8*log(2)-3/4*log(3)",
        "entropy_gt_one_bit_integer_proof": "2^11=2048>729=3^6",
    }
    for key, value in expected.items():
        if report.get(key) != value:
            raise ValueError(("invalid polarity certificate", key, report.get(key), value))
    posterior = [F(p) for p in report["special_posterior"]]
    if sum(posterior, F(0)) != 1:
        raise ValueError("posterior is not normalized")
    if sum((p * p for p in posterior), F(0)) <= F(1, 2):
        raise ValueError("collision polarity certificate failed")
    if not 2 ** 11 > 3 ** 6:
        raise ValueError("entropy integer proof failed")
    diagonal = report.get("diagonal_identity", {})
    if not diagonal.get("outer_pencil_diagonal_and_full_J_formulas_match") or diagonal.get("diagonal_walks") != 25:
        raise ValueError("invalid diagonal identity certificate")
    return True


def nine_lines():
    return [(-1, 8), (3, -1), (2, 9), (-2, 4), (0, 0),
            (-1, 12), (-2, 13), (1, 6), (1, 3)]


def nine_report():
    lines, walks = direct_walks(nine_lines())
    stats = statistics(walks, len(lines))
    assert public_stats(stats) == {
        "walks": 32, "outputs": 29, "full_J_cells": 31,
        "T": "97/108", "TJ": "53/54", "EC": "13/15",
        "min_product_formula": "97/108", "max_product_formula": "29/36",
    }
    diagonal = diagonal_audit(lines, walks, stats)
    assert diagonal["diagonal_event_mass"] == "41/108"

    cell = stats["cells"][(F(10), F(15), (1, 1))]
    assert len(cell) == 2
    assert {w["mass"] for w in cell} == {F(1, 54), F(1, 36)}
    cell_mass = sum((w["mass"] for w in cell), F(0))
    posterior = sorted((w["mass"] / cell_mass for w in cell), reverse=True)
    assert posterior == [F(3, 5), F(2, 5)]
    assert cell[0]["Z"] != cell[0]["Y"]  # off-diagonal: outside the new identity

    # A=(1,3) is index 8 and C=(-1,12) is index 5.  Their outer output
    # occurs, but the required middle (U,V)=(1,11) is absent from G.
    middle = {(a, a + d): i for i, (a, d) in enumerate(lines)}
    assert len(middle) == len(lines)
    ai, ci = 8, 5
    a, d = lines[ai]
    ca, cd = lines[ci]
    U, V = a, ca + cd
    Z = a + 3 * d
    Y = a + 2 * d + cd
    assert (U, V, Z, Y) == (F(1), F(11), F(10), F(19))
    assert (U, V) not in middle
    assert (Z, Y) in stats["groups"]
    assert all(not (w["triple"][0] == ai and w["triple"][2] == ci) for w in walks)
    return {
        "lines": [[str(a), str(d)] for a, d in lines],
        **public_stats(stats), "diagonal_identity": diagonal,
        "off_diagonal_cell": {
            "Z": "10", "Y": "15", "J": [1, 1], "L": 2,
            "masses": sorted(str(w["mass"]) for w in cell),
            "posterior_descending": [str(p) for p in posterior],
        },
        "outer_only_witness": {
            "A_index": ai, "C_index": ci, "A": [str(a), str(d)],
            "C": [str(ca), str(cd)], "U": str(U), "V": str(V),
            "Z": str(Z), "Y": str(Y), "output_occurs": True,
            "middle_missing": True, "legal_walk_count": 0,
        },
    }


def validate_nine(report):
    expected = {
        "walks": 32, "outputs": 29, "full_J_cells": 31,
        "T": "97/108", "TJ": "53/54", "EC": "13/15",
        "min_product_formula": "97/108", "max_product_formula": "29/36",
    }
    for key, value in expected.items():
        if report.get(key) != value:
            raise ValueError(("invalid nine-line certificate", key))
    cell = report.get("off_diagonal_cell", {})
    if (cell.get("Z"), cell.get("Y"), cell.get("J")) != ("10", "15", [1, 1]):
        raise ValueError("invalid off-diagonal cell")
    if cell.get("posterior_descending") != ["3/5", "2/5"]:
        raise ValueError("invalid off-diagonal posterior")
    witness = report.get("outer_only_witness", {})
    if (witness.get("U"), witness.get("V"), witness.get("Z"), witness.get("Y")) != (
            "1", "11", "10", "19"):
        raise ValueError("invalid outer-only output")
    if not witness.get("output_occurs") or not witness.get("middle_missing"):
        raise ValueError("outer-only middle-support certificate failed")
    if witness.get("legal_walk_count") != 0:
        raise ValueError("outer-only pair was incorrectly assigned a walk")
    if not report.get("diagonal_identity", {}).get(
            "outer_pencil_diagonal_and_full_J_formulas_match"):
        raise ValueError("invalid nine-line diagonal certificate")
    return True


def must_reject(validator, report, label):
    try:
        validator(report)
    except ValueError:
        return {label: "rejected"}
    raise AssertionError(("tampered certificate accepted", label))


def main():
    six = six_report()
    six_scaled = six_report(F(1, 2))
    assert validate_six(six) and validate_six(six_scaled)
    six_tampered = deepcopy(six)
    six_tampered["T"] = "11/12"
    six_tampered["max_product_formula_equals_direct"] = True
    six_rejection = must_reject(validate_six, six_tampered, "max_product_claim")

    polarity = polarity_report()
    polarity_scaled = polarity_report(F(1, 2))
    assert validate_polarity(polarity) and validate_polarity(polarity_scaled)
    polarity_tampered = deepcopy(polarity)
    polarity_tampered["special_collision"] = "1/2"
    polarity_rejection = must_reject(validate_polarity, polarity_tampered, "collision")
    polarity_tampered_H = deepcopy(polarity)
    polarity_tampered_H["entropy_gt_one_bit_integer_proof"] = "2^11<3^6"
    H_rejection = must_reject(validate_polarity, polarity_tampered_H, "entropy")

    nine = nine_report()
    assert validate_nine(nine)
    nine_tampered = deepcopy(nine)
    nine_tampered["outer_only_witness"]["middle_missing"] = False
    nine_rejection = must_reject(validate_nine, nine_tampered, "middle_support")

    out = {
        "scope": "independent finite literal replay; no Sat(h) or asymptotic claim",
        "python": platform.python_version(), "sympy": sp.__version__,
        "six_line": six,
        "six_line_scaled_valid_alternative": six_scaled,
        "polarity_25_lines": polarity,
        "polarity_scaled_valid_alternative": polarity_scaled,
        "nine_line_off_diagonal": nine,
        "tamper_controls": {**six_rejection, **polarity_rejection, **H_rejection,
                            **nine_rejection},
    }
    with open("independent_check.json", "w", encoding="utf-8") as fh:
        json.dump(out, fh, indent=2, ensure_ascii=False)
        fh.write("\n")
    print("independent six-line literal sampler: 14 walks, T=17/18, hostile max-product=11/12")
    print("independent 25-line literal sampler: 211 walks, four distinct J cells")
    print("posterior=(3/4,1/8,1/16,1/16), H>1 bit by 2048>729, collision=75/128")
    print("T=74/75<TJ=1, EC=2347/2400; scaled valid alternatives accepted")
    print("independent nine-line off-diagonal cell and missing-middle witness passed")
    print("tampered max-product, collision, entropy and middle-support certificates rejected")
    print("ALL INDEPENDENT LITERAL CHECKS PASSED")


if __name__ == "__main__":
    main()

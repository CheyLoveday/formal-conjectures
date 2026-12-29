#!/usr/bin/env python3
"""Validate deterministic artifacts and record frozen-source hashes.

This is evidence custody and finite predicate checking, not mathematical
admission, independent referee review, or Green-37 closure.
"""
from fractions import Fraction
from pathlib import Path
import hashlib
import json
import platform
import sympy as sp

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]


def load_json(name):
    def bad_constant(value):
        raise ValueError(("non-finite JSON constant", name, value))
    with (HERE / name).open("r", encoding="utf-8") as fh:
        return json.load(fh, parse_constant=bad_constant)


def sha256(path):
    h = hashlib.sha256()
    with path.open("rb") as fh:
        for block in iter(lambda: fh.read(1 << 20), b""):
            h.update(block)
    return h.hexdigest()


def main():
    # Every text artifact must be complete UTF-8; JSON must reject NaN/Infinity.
    text_names = [
        "oracle.py", "controls.py", "independent_check.py", "kernel_replay.py",
        "verify_artifacts.py", "run_all.sh", "REPORT.md", "DEVELOPMENT.md",
        "oracle_six_line.json", "controls.json", "independent_check.json",
        "kernel_replay.json", "controls.out", "independent_check.out",
        "kernel_replay.out",
    ]
    for name in text_names:
        data = (HERE / name).read_bytes()
        data.decode("utf-8", errors="strict")
        assert data, name

    oracle = load_json("oracle_six_line.json")
    assert all(oracle["stats"]["checks"].values())
    assert oracle["stats"]["T"] == "17/18"
    assert oracle["stats"]["T_min_product_formula"] == "17/18"
    assert oracle["stats"]["T_max_product_formula_hostile"] == "11/12"
    assert oracle["stats"]["counting_sandwich_interval_signs"] == {
        "E_DJ_nonnegative": 1,
        "H_J_given_O_nonnegative": 0,
        "two_bits_minus_E_DJ_positive": 1,
        "counting_lower_bound_positive": 1,
    }
    assert oracle["engine_crosscheck"]["direct_walks"] == 14
    assert oracle["engine_crosscheck"]["completion_walks"] == 14

    controls = load_json("controls.json")
    assert controls["scope"] == "finite exact hostile controls; no Sat(h) or asymptotic claim"
    six = controls["six_line_regression"]["stats"]
    assert (six["T"], six["T_min_product_formula"],
            six["T_max_product_formula_hostile"], six["EC"]) == (
                "17/18", "17/18", "11/12", "14/15")
    nine = controls["nine_line_mixed_degrees"]
    assert nine["stats"]["walks"] == 32
    assert Fraction(nine["stats"]["T"]) < Fraction(nine["stats"]["TJ"])
    assert nine["stats"]["multi_bin_outputs"] == 2
    assert nine["stats"]["nonuniform_full_J_cells"] == 1

    polarity = controls["polarity_25_lines"]
    assert polarity["stats"]["walks"] == 211
    assert polarity["stats"]["T"] == "74/75"
    assert polarity["stats"]["TJ"] == "1"
    assert polarity["stats"]["EC"] == "2347/2400"
    assert polarity["stats"]["T_max_product_formula_hostile"] == "19/20"
    special = polarity["special_output"]
    assert special["posterior"] == ["3/4", "1/8", "1/16", "1/16"]
    assert special["special_output_walks"] == 4
    assert special["distinct_full_J_cells"] == 4
    assert special["collision"] == "75/128"
    assert Fraction(special["collision"]) > Fraction(1, 2)
    assert special["entropy_gt_one_bit_exact_integer_proof"] == "2^11=2048>729=3^6"
    assert Fraction(special["entropy_minus_one_bit_interval_lower"]) > 0
    assert special["entropy_minus_one_bit_interval_sign"] == 1

    rational = controls["rational_multi_height"]
    assert rational["coordinate_scale"] == "1/2"
    assert rational["stats"]["T"] == polarity["stats"]["T"]
    assert rational["stats"]["TJ"] == polarity["stats"]["TJ"]
    assert rational["stats"]["EC"] == polarity["stats"]["EC"]
    pair = rational["literal_pair_audit"]
    assert pair["walk_pairs"] == 22155
    assert pair["roster"] == ["3", "-1", "1/2", "5/7"]
    assert pair["ordered_slope_pair_comparisons"] == 22155 * 4 == 88620
    assert pair["unique_slope_predicate_matches_actual"]
    assert pair["common_line_exclusion_on_collisions"]
    assert controls["vector_rational_control"]["dimension"] == 2
    assert controls["vector_rational_control"]["stats"]["walks"] == 11
    assert controls["interval_self_test"]["log4_minus_2log2_exact_zero"]
    diagonal_expected = {
        "six_line_regression": (5, 6, "1/2"),
        "nine_line_mixed_degrees": (7, 9, "41/108"),
        "polarity_25_lines": (22, 25, "9/50"),
        "rational_multi_height": (22, 25, "9/50"),
        "vector_rational_control": (6, 6, "17/24"),
    }
    for name, (outputs, walks, mass) in diagonal_expected.items():
        diagonal = controls[name]["diagonal_identity"]
        assert diagonal["applicable"] and diagonal["condition"] == "c=r-u"
        assert diagonal["diagonal_outputs"] == outputs
        assert diagonal["diagonal_walks"] == walks
        assert diagonal["diagonal_event_mass"] == mass
        assert diagonal["outer_pencil_diagonal_and_full_J_formulas_match"]
        assert diagonal["Y_eq_Z_iff_A_eq_B_eq_C"]

    independent = load_json("independent_check.json")
    assert independent["six_line"]["T"] == "17/18"
    assert independent["polarity_25_lines"]["special_collision"] == "75/128"
    assert independent["six_line_scaled_valid_alternative"]["scale"] == "1/2"
    assert independent["polarity_scaled_valid_alternative"]["scale"] == "1/2"
    assert independent["six_line"]["diagonal_identity"]["diagonal_event_mass"] == "1/2"
    assert independent["polarity_25_lines"]["diagonal_identity"]["diagonal_event_mass"] == "9/50"
    assert independent["six_line"]["diagonal_identity"]["outer_pencil_diagonal_and_full_J_formulas_match"]
    assert independent["polarity_25_lines"]["diagonal_identity"]["outer_pencil_diagonal_and_full_J_formulas_match"]
    nine = independent["nine_line_off_diagonal"]
    assert nine["T"] == "97/108" and nine["TJ"] == "53/54"
    assert nine["off_diagonal_cell"]["posterior_descending"] == ["3/5", "2/5"]
    witness = nine["outer_only_witness"]
    assert (witness["U"], witness["V"], witness["Z"], witness["Y"]) == ("1", "11", "10", "19")
    assert witness["output_occurs"] and witness["middle_missing"]
    assert witness["legal_walk_count"] == 0
    assert independent["tamper_controls"] == {
        "max_product_claim": "rejected", "collision": "rejected", "entropy": "rejected",
        "middle_support": "rejected",
    }

    kernel = load_json("kernel_replay.json")
    assert len(kernel["cases"]) == 5
    assert sum(case["walks"] for case in kernel["cases"]) == 2560
    for case in kernel["cases"]:
        assert case["pencil"]["nullity"] == 0
        assert case["P2_injective_failed_outer_cap"]
        assert not case["diagonal_identity"]["applicable"]
        assert (case["T"], case["TJ"], case["EC"]) == ("1", "1", "1")
        assert case["full_J_cells"] == case["walks"]
        assert case["exact_entropy_identities"]["all_prime_log_equalities"]
        assert case["exact_entropy_identities"]["z_minus_a"] == "log(k) = I_UW"
        assert case["exact_entropy_identities"]["reverse"] == "0"
    last = kernel["cases"][-1]
    assert last["normalized"]["K_over_logN"] == "1/192"
    assert last["normalized"]["I_UW_over_logN"] == "1/6"
    family = kernel["asymptotic_family_proved_from_exact_formulas"]
    assert family["K_over_logN"] == "1/(6j^5) -> 0"
    assert family["I_UW_over_logN"] == "1/6 for every j"
    assert family["pencil_kernel"] == "zero for every j"
    assert family["inference"] == "symbolic formulas, not a finite-trend extrapolation"

    sources = [
        "research/green-37/round-12-legal-fibres/brief.md",
        "research/green-37/round-12-legal-fibres/campaign/statement.md",
        "research/green-37/round-11-geometric-reconstruction/README.md",
        "research/green-37/round-11-geometric-reconstruction/FRONTIER.md",
        "research/green-37/round-11-geometric-reconstruction/THEOREMS.md",
        "research/green-37/round-11-geometric-reconstruction/NEXT_ROUND.md",
        "research/green-37/round-11-geometric-reconstruction/issues/01-lead-review-corrections/README.md",
        "reproductions/davis-arithmetic-kakeya-strict/source/strict.md",
    ]
    source_report = {}
    for relative in sources:
        path = ROOT / relative
        source_report[relative] = {"sha256": sha256(path), "bytes": path.stat().st_size}
    statement_hash = source_report[
        "research/green-37/round-12-legal-fibres/campaign/statement.md"]["sha256"]
    assert statement_hash == "c2a2e81ee6ad26de5c3a14a4a88d737f15f55b45c437f1835b4838239dd600cd"
    brief = (ROOT / sources[0]).read_text(encoding="utf-8")
    assert "um-08eb616cf6a257f6666da53811ca2f42894607cfe4821def0cfdb8db08287cde" in brief
    assert statement_hash in brief
    with (HERE / "source_hashes.json").open("w", encoding="utf-8") as fh:
        json.dump(source_report, fh, indent=2, ensure_ascii=False, sort_keys=True)
        fh.write("\n")

    verification = {
        "status": "ALL FINITE ARTIFACT CHECKS PASSED",
        "mathematical_admission": "not claimed",
        "independent_referee_review": "not claimed",
        "Sat_h_realization": "not claimed",
        "uniform_asymptotic_result": "not claimed",
        "python": platform.python_version(),
        "sympy": sp.__version__,
        "complete_finite_domains": {
            "six_line_walks": 14,
            "nine_line_walks": 32,
            "polarity_walks": 211,
            "vector_walks": 11,
            "kernel_replay_cases": 5,
            "kernel_replay_walks": 2560,
            "diagonal_outputs_checked": 62,
            "diagonal_walks_checked": 71,
            "rational_walk_pairs": 22155,
            "rational_roster_slopes": 4,
            "rational_pair_slope_comparisons": 88620,
        },
        "tampered_certificates_rejected": ["max_product", "collision", "entropy", "middle_support"],
        "valid_scaled_alternatives_accepted": ["six_line", "polarity_25_lines"],
        "frozen_statement_sha256": statement_hash,
    }
    with (HERE / "verification.json").open("w", encoding="utf-8") as fh:
        json.dump(verification, fh, indent=2, ensure_ascii=False, sort_keys=True)
        fh.write("\n")
    # Read back both generated JSON artifacts with the same strict parser.
    assert load_json("source_hashes.json")[sources[1]]["sha256"] == statement_hash
    assert load_json("verification.json")["status"] == "ALL FINITE ARTIFACT CHECKS PASSED"
    print("UTF-8 and strict JSON checks passed")
    print("exact known answers, full-J signs, and 88620 pair/slope comparisons passed")
    print("valid scaled controls accepted; all four tampered certificates rejected")
    print("independent off-diagonal nonuniform cell and missing-middle witness passed")
    print("five kernel cases passed with exact rank/log formulas; symbolic j-family retained")
    print("c=r-u diagonal identity passed on 62 outputs; kernel negative control retained")
    print("frozen source hashes recorded; campaign statement hash matched")
    print("FINITE ARTIFACT VALIDATION PASSED; NO MATHEMATICAL ADMISSION CLAIMED")


if __name__ == "__main__":
    main()

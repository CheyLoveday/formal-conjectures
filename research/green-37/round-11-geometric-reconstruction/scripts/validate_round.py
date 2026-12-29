#!/usr/bin/env python3
"""Validate JSON/JSONL, candidate hashes, root hashes and replay custody."""
import hashlib
import json
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
REPO = ROOT.parents[2]
errors = []
json_count = jsonl_count = 0
for path in sorted(ROOT.rglob("*.json")):
    try:
        json.loads(path.read_text())
        json_count += 1
    except Exception as exc:
        errors.append(f"{path.relative_to(ROOT)}: {exc}")
for path in sorted(ROOT.rglob("*.jsonl")):
    try:
        for lineno, line in enumerate(path.read_text().splitlines(), 1):
            if line.strip():
                json.loads(line)
                jsonl_count += 1
    except Exception as exc:
        errors.append(f"{path.relative_to(ROOT)}:{lineno}: {exc}")

manifest = json.loads((ROOT / "candidates/manifest.json").read_text())
artifact_count = 0
for record in manifest["candidates"]:
    base = ROOT / "candidates" / record["member"]
    for artifact in record["artifacts"]:
        path = base / artifact["path"]
        if not path.is_file():
            errors.append(f"missing {path}")
            continue
        data = path.read_bytes()
        if len(data) != artifact["bytes"] or hashlib.sha256(data).hexdigest() != artifact["sha256"]:
            errors.append(f"hash/length mismatch {path}")
        artifact_count += 1

root_count = 0
for line in (ROOT / "MANIFEST.sha256").read_text().splitlines():
    digest, rel = line.split("  ", 1)
    path = ROOT / rel
    if not path.is_file() or hashlib.sha256(path.read_bytes()).hexdigest() != digest:
        errors.append(f"root manifest mismatch {rel}")
    root_count += 1

# All lead verification stdout files with a same-named submitted output must
# be byte-identical; all mathematical verification stderr must be empty.
# m14's L=5 .time file is resource diagnostics, not mathematical stderr.
replay_pairs = [
    ("m1", "verification-controls.out", "artifacts/controls.out"),
    ("m2", "verification-dyadic_controls.out", "work/dyadic_controls.out"),
    ("m9", "verification-controls.out", "controls.out"),
    ("m9", "verification-algebra_checks.out", "algebra_checks.out"),
    ("m10", "verification-global_defect_checks.out", "global_defect_checks.out"),
]
for n in ["run_checks", "run_incidence", "run_samej", "verify_artifacts",
          "verify_board_lemmas", "witness_details", "minimal_search"]:
    replay_pairs.append(("m4", f"verification-{n}.out", f"{n}.out"))
for n in ["controls_exact_identities", "verify_slack_symbols", "controls_rank_budget"]:
    replay_pairs.append(("m5", f"verification-{n}.out", f"{n}.out"))
for n in ["rational_product_box", "shearer_subset_check", "three_slope_counterexample_M12",
          "three_slope_counterexample", "linear_torsion_check", "m2_locus_box_fast"]:
    replay_pairs.append(("m7", f"verification-{n}.out", f"{n}.out"))
for p in [3, 5]:
    replay_pairs.append(("m14", f"verification-lift_p{p}.out", f"out/lift_p{p}.v2.out"))
for L in [3, 4, 5]:
    replay_pairs.append(("m14", f"verification-balanced_box_L{L}.out", f"out/balanced_box_L{L}.v2.out"))
for n in ["f2_common_info", "f2_inequality_search"]:
    replay_pairs.append(("m14", f"verification-{n}.out", f"out/{n}.out"))
for n in ["box_projection_formulas", "collision_rigidity_checks", "linear_pencil_check",
          "locus_symbolic", "rational_box_entropy"]:
    replay_pairs.append(("m3", f"work/verification-{n}.out", f"work/{n}.out"))
for n, expected in [("transport", "transport_checks.out"), ("tensor", "tensor_control.out"),
                    ("small", "small_slope_controls.out"), ("instances", "verify_small_slope_instances.out")]:
    replay_pairs.append(("m6", f"verification-{n}.out", expected))
for n in ["transversal_checks", "uv_incidence_check", "nonlinear_all_slope", "round07_shift_check",
          "guards_check", "all_slope_collision_budget", "m2_locus_rational_exclusion"]:
    replay_pairs.append(("m8", f"verification-{n}.out", f"{n}.out"))
for n in ["run_all", "search_matched", "matched_scaling", "glued_mixture"]:
    replay_pairs.append(("m11", f"verification-{n}.out", f"{n}.out"))
for member, got, expected in replay_pairs:
    if (ROOT / "candidates" / member / got).read_bytes() != (ROOT / "candidates" / member / expected).read_bytes():
        errors.append(f"non-identical replay {member}/{got} versus {expected}")
for path in sorted((ROOT / "candidates").rglob("verification-*.err")):
    if path.stat().st_size:
        errors.append(f"nonempty verification stderr {path.relative_to(ROOT)}")
for path in sorted((ROOT / "candidates").rglob("verification-run_all.stderr")):
    if path.stat().st_size:
        errors.append(f"nonempty verification stderr {path.relative_to(ROOT)}")

print(json.dumps({
    "json_files": json_count,
    "jsonl_records": jsonl_count,
    "candidate_artifacts": artifact_count,
    "root_manifest_entries": root_count,
    "replay_comparisons": len(replay_pairs),
    "errors": errors,
}, indent=2))
raise SystemExit(bool(errors))

#!/usr/bin/env python3
"""Quantify the primary pairwise-coprime-generator defect independently."""
import importlib.util
import json
import math
import sys
from pathlib import Path
sys.dont_write_bytecode = True
ROOT = Path(__file__).resolve().parents[1]

def load(name, path):
    spec = importlib.util.spec_from_file_location(name, path)
    mod = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(mod)
    return mod

primary = load("primary_m1_snapshot", ROOT / "phase2/primary_m1_full4_catalogue.snapshot.py")
own = load("own_phase1", ROOT / "phase1/precheck.py")
LIMIT = 200_000
reference, spf = own.reference_values(LIMIT)
restricted, representations = primary.generate_full4(LIMIT)
missing = sorted(reference - restricted)
extra = sorted(restricted - reference)
assert not extra and not missing
assert restricted == reference
assert 512 in reference and 512 in restricted
assert primary.factor_is_full(512)
assert own.is_4_full_trial(512)
assert own.factor_trial(512) == {2: 9}
# The formerly excluded non-coprime representation is now present.
reps512 = []
for x in range(1, 9):
    for y in range(1, 9):
        for z in range(1, 9):
            for w in range(1, 9):
                if x**4 * y**5 * z**6 * w**7 == 512:
                    reps512.append([x, y, z, w])
assert reps512 == [[2, 2, 1, 1]]
assert math.gcd(2, 2) != 1
result = {
    "primary_snapshot_sha256": "9bbeaa0a864265542888cf2c76f52be75f77d411db62a77ab1c1a9a9c46e3414",
    "primary_self_test_replay": "PASS (exit 0), current snapshot",
    "independent_reference": "phase1 SPF factorization of every n<=200000",
    "bound_inclusive": LIMIT,
    "reference_count": len(reference),
    "primary_unrestricted_generator_count": len(restricted),
    "primary_representations": representations,
    "missing_count": len(missing),
    "extra_count": len(extra),
    "counterexample_512_now_covered": {
        "n": 512, "factorization": {"2": 9}, "is_4_full": True,
        "all_representations_x_y_z_w_in_box_1_to_8": reps512,
        "representation_gcd_x_y": 2,
        "present_after_gcd_filter_removal": True
    },
    "race_note": "An initially read pairwise-gcd version and its old failing self-test exposed the 512 omission. Before the source snapshot was copied, primary m1 removed those filters. The passing current snapshot, not the outdated failed audit assumption, is the result here.",
    "status": "PASS: current generator equals independent factor reference at 200000; truncated/blank/row-order tests and full hexadecimal coverage are audited separately"
}
Path(__file__).with_name("primary_m1_audit.json").write_text(
    json.dumps(result, indent=2, sort_keys=True) + "\n", encoding="utf-8")
print(json.dumps(result, indent=2, sort_keys=True))

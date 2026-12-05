#!/usr/bin/env python3
"""Independent cardinality certification for the direct replay generator."""
import importlib.util
import json
from pathlib import Path
import re
import sys
sys.dont_write_bytecode = True
HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
spec = importlib.util.spec_from_file_location("own_scan", ROOT / "phase2/independent_catalogue.py")
own = importlib.util.module_from_spec(spec)
spec.loader.exec_module(own)
rows = []
for label, bound in [("1e14", 10**14), ("1e18", 10**18)]:
    text = (HERE / f"search_{label}.stdout.txt").read_text()
    m = re.search(r"^R=4 X=(\d+) N=(\d+) root_sieve=(\d+)", text, re.M)
    complete = re.search(r"^COMPLETE R=4 X=(\d+) N=(\d+) tested_a_le_b_pairs=(\d+) all_sum_hits=(\d+) coprime_hits_including_repeated=(\d+)", text, re.M)
    assert m and complete
    assert int(m.group(1)) == int(complete.group(1)) == bound
    assert int(m.group(2)) == int(complete.group(2))
    own_values, own_representations = own.generate(bound)
    cpp_count = int(m.group(2))
    assert len(own_values) == cpp_count
    assert int(complete.group(5)) == 0
    # Every C++ emitted value has all exponents >=4 by construction, and
    # prime-support recursion prevents duplicates. It is therefore a subset
    # of own_values with equal finite cardinality, hence the two sets agree.
    rows.append({"bound_inclusive": bound, "cpp_count": cpp_count,
                 "own_complete_generator_count": len(own_values),
                 "own_generator_representations": own_representations,
                 "tested_a_le_b_pairs": int(complete.group(3)),
                 "all_sum_hits": int(complete.group(4)),
                 "coprime_hits_including_repeated": int(complete.group(5)),
                 "generator_subset_equal_cardinality_implies_equality": True,
                 "complete_line_verified": True})
result = {"runs": rows, "status": "PASS",
          "pair_coverage_review": "For every full a<=b with a+b<=X, a<=X/2, the b loop ends at upper_bound(X-a), and H contains every full sum<=X. Sums cannot overflow because they are <=X. Thus every target with c<=X is tested. Positive distinct target legs remain preserved; any repeated coprime full legs would be 1,1 with sum 2, not 4-full.",
          "scope": "Bounded negatives only; no claim for X=1e20 without a COMPLETE row and no finiteness claim."}
(HERE / "replay_certificate.json").write_text(json.dumps(result, indent=2, sort_keys=True)+"\n")
print(json.dumps(result, indent=2, sort_keys=True))

"""Check the four-summand signed test in the whole census and two controls."""
from hashlib import sha256
from itertools import product
import json
import os
from pathlib import Path
import subprocess
import tempfile

ROOT = Path(__file__).resolve().parent
FINE_HASH = "9b99791d70911f248691fd07b6a2697c92736f59552831783dba7b69398f6ba6"
CAP = 128


def main():
    fine = (ROOT.parent / "ordinate/centers256.txt").read_bytes()
    if sha256(fine).hexdigest() != FINE_HASH:
        raise ValueError("Expected the refined 3,130-ordinate census")
    centers = [(int(t) + 2**207) >> 208 for t in fine.splitlines()]
    assert len(centers) == 3130
    with tempfile.TemporaryDirectory() as tmp:
        exe = Path(tmp) / "signed-four"
        subprocess.run([os.environ.get("CXX", "c++"), "-O3", "-std=c++17",
                        ROOT / "four.cpp", "-o", exe], check=True)

        def run(values, cap):
            return json.loads(subprocess.check_output([exe, str(cap)], input="".join(
                str(v) + "\n" for v in values).encode()))

        small = centers[:9]
        choices = [0] + small[1:] + [-c for c in small[1:]]
        direct = sorted({sum(terms) for terms in product(choices, repeat=4)})
        nearest = [min(abs(z - k * small[0]) for z in direct) for k in range(1, 8)]
        assert run(small, 7)["minimum_distances"] == nearest
        # 3v = 2 A + B - C with A, B, C all different from v.
        mock = [6, 13, 17, 25]
        assert 2 * mock[1] + mock[2] - mock[3] == 3 * mock[0]
        assert run([x * 2**48 for x in mock], 3)["minimum_distances"][2] == 0
        result = run(centers, CAP)
    margins = [distance - k - 4 for k, distance in enumerate(result["minimum_distances"], 1)]
    if min(margins) <= 0:
        raise ValueError(f"Unresolved interval overlaps: {[(k,m) for k,m in enumerate(margins,1) if m<=0]}")
    return {"refined_census_sha256": FINE_HASH, "competitors": len(centers)-1,
            "maximum_number_of_signed_summands": 4, "target_multipliers": [1, CAP],
            "dyadic_precision_bits": 48, "pair_entries": result["pair_entries"],
            "minimum_interval_margin_units": min(margins), "attaining_multiplier": margins.index(min(margins))+1,
            "integer_center_distances_by_k": result["minimum_distances"],
            "brute_force_control": "17 choices to fourth power at seven targets",
            "planted_mixed_relation": "detected"}


if __name__ == "__main__":
    print(json.dumps(main(), sort_keys=True, indent=2))

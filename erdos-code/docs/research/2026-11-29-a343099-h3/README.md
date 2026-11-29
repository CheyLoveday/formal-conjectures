# A343099 H3 and real-Abel review

H3 is proved in Lean for the exact statement in #339. The certificate
first proves the version with $9\nmid d$ and then derives the posted version
for squarefree $d$. The checked bridge supplies H3 to the existing reduction.
[Certificate](lean/A343099/H3Certificate.lean) · [H3 bridge](lean/A343099/H3Bridge.lean) · [Issue #339](https://github.com/CheyLoveday/erdos-code/issues/339)

The real-Abel bridge identifies the two definitions of the real character
integral and derives $d^{29}<(112h)^{64}$ from the stated density,
real-Abel comparison and nonnegative character value at $31/32$.
[Real-Abel sign assembly](lean/A343099/RealAbelSign.lean) · [Real-Abel bridge](lean/A343099/RealAbelBridge.lean)

The [shorter paper deduction](PAPER_DEDUCTION.md) classifies all thirteen
exceptions using quadratic-order form class groups, Bhattacharjee's Theorem 3
and the cited $7/8$ theorem. The independent Lean route still needs H1's
structural count and its prime-support and split-prime obstructions. H2
still requires the form-density identity, real-Abel comparison and character
sign. OMA acceptance remains open.

## Hosted verification

All four focused odProof checks passed on Modal on 29 November 2026.
They cover both consumers, exact type witnesses and the axiom lists of six
declarations. Each of the six lists contains only `Classical.choice`,
`Quot.sound` and `propext`. The hosted environment used Lean `v4.35.0` and
Mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679`.
[Focused result and source map](evidence/FOCUSED_CHECKS.json) · [Check selection](focused-checks.json)

The packet records the exact 17 inputs of that run, including the two
Lean sources supplied in intake. The remaining H2 sources are resolved
from the preceding checkpoint. The scoped Git attributes preserve the
certificate's original trailing spaces. The original archive, member
checksums and independent finite replay are retained for comparison.
[H2 checkpoint](../2026-11-29-a343099-h2/README.md) · [Original handover](source/A343099_H3_next_handover.zip) · [Intake record](source/INTAKE.json) · [Finite replay](evidence/INDEPENDENT_WHEEL.json) · [Packet checksums](SHA256SUMS)

## Restore the hosted inputs

From this directory, run the following with a new destination path. It
verifies hashes and sizes before writing the original Lean candidate layout.
The focused selection sits alongside this README.

```sh
python3 - evidence/FOCUSED_CHECKS.json /path/to/new-candidate <<'PY'
import hashlib
import json
from pathlib import Path
import sys

record_path = Path(sys.argv[1]).resolve()
destination = Path(sys.argv[2])
repo = record_path.parents[4]
record = json.loads(record_path.read_bytes())
files = {}
for entry in record["checked_source"]["files"]:
    data = (repo / entry["review_path"]).read_bytes()
    if len(data) != entry["size"] or hashlib.sha256(data).hexdigest() != entry["sha256"]:
        raise SystemExit(f"Source mismatch for {entry['path']}")
    files[entry["path"]] = data

destination.mkdir()
for relative_path, data in files.items():
    output = destination / relative_path
    output.parent.mkdir(parents=True, exist_ok=True)
    output.write_bytes(data)
PY
```

Repository placement follows the
[2 October owner direction](../../../plans/source-observations/OWNER_DIRECTION_2026-10-02_ERDOS_CODE_ONLY.md).

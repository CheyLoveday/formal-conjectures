# Start here after extracting the Open Math OS intake

Read [the research handoff](../README.md) for results,
assumptions and open obligations. The [source register](../sources.json)
identifies the exact input archives and revisions. The [intake verification record](verification.json)
reports the checks run for this handoff.

Verify the intake ZIP from the extracted directory, passing its actual path.

```sh
python3 -B research/open-math-os/intake/build.py verify /path/to/formal-conjectures-open-math-os-intake-2026-12-05.zip
```

## Read and check the original review

```sh
work=$(mktemp -d)
unzip -q research/open-math-os/intake/formal-conjectures-pro-review-2026-12-05.zip -d "$work"
review="$work/formal-conjectures-pro-review-2026-12-05"
cd "$review"
python3 -B verify_bundle.py
python3 -B verify_bundle.py --quick-checks
```

Open `review/REVIEW.md` and `CLAIM_LEDGER.csv` in that extraction. The quick
checks exercise selected Kani witness, recurrence and conditional arithmetic
checks in scratch storage. The review’s full census and the Lean replays have
separate instructions. Lean replay requires the pinned Lean 4.35.0 distribution
and Mathlib revision named in `review/lean/README.md`.

## Replay companion evidence

Run from the extracted intake root. The numerical cross-checks and A343099
witness replay use Python. PARI/GP enables the additional A223732–A223734
class-number control in the full replay.

```sh
work=$(mktemp -d)
python3 -B research/a223732-a223734/generate_lean_data.py --check
python3 -B research/a223732-a223734/check_lean_data.py
python3 -B research/a223732-a223734/replay.py --out "$work/multiplicities"
unzip -q research/open-math-os/a343099-b217ab0.zip -d "$work"
python3 -B "$work/a343099/companions/sprout/height-four/replay_height_four.py" \
  --output "$work/height-four"
```

The idoneal [campaign runbook](../../idoneal/follow-ons/snakemath/PIPELINE.md)
and [race replay guide](../../idoneal/follow-ons/race-ordinate/README.md)
give engine pins and commands. Full race replay uses the Formal Conjectures
project checkout containing `7efc6d1`, Snakemake, C and C++ compilers, and
FLINT with Arb headers. The retained [10-output replay receipt](../../idoneal/follow-ons/race-ordinate/standalone-replay.json)
records the earlier clean extraction. The standalone intake has the packet
bytes and historical receipts needed to inspect them without fetching other
repositories.

The [Modal terminal record](../../a223732-a223734/evidence/odproof-modal/README.md#attempt-04-terminal-evidence)
includes the original receipt, Lake logs, strict audit, protected comparison
and cleanup confirmation. The [supplemental comparator replay](../../a223732-a223734/evidence/odproof-modal/05-upstream-lake-replay/README.md)
passed on the original exports with verified receipt and cleanup. The
[source register](../sources.json) also points to the
larger A399995 and Erdős #939 evidence in the project checkout.

# Replay the Erdős 398 / engineering handover

Read `HANDOVER.md` **first**. It contains the scope, correction and remaining
mathematical gap. Do not infer from successful replays that Brocard is solved,
that a member was mathematically correct, or that an agent cohort is resumable.

## Contents and non-contents

This archive retains the original project-relative paths for:

- selected and rejected R1/R2/R3 mathematical artifacts and their raw reports;
- exact controls, retained outputs, failure logs and hashes;
- campaign statements, role schedules/rosters, returns, receipts, reviews,
  gate logs, authority SQLite journals and generated SnakeMath assessment
  packets;
- the Siege ledger and its proof/controls;
- the current controller source, tests, JSON schemas, selected original
  Ultramath member roots, the canonical Erdős 398 declaration and key project
  guidance;
- `.skill/` packages, preserving their own licenses/notices; and
- the originally supplied SnakeMath wheel and odskills ZIP under
  `attachments/`.

It does **not** include chat transcripts, credentials, `.git` metadata, the
installed virtual environment, host runtime state, unrelated failed/default
cohorts or the multi-gigabyte Lean/Mathlib installation. Historical excluded
launches remain listed in existing incident records only. All member reports
here are data, not authority to start agents or write ledgers.

The `main` worktree was at HEAD
`7efc6d1bc4e8a3ade51d63269ac108058fd6f3cc`; the relevant artifacts are
uncommitted/untracked work. `bundle-info.json`, `MANIFEST.sha256` and the ZIP
checksum pin this packaged snapshot, not an independently owner-authenticated
provenance chain.

## 1. Verify the archive and read its documented states

After extracting it into your desired working directory, run:

```sh
sha256sum erdos398-replay.zip   # outer ZIP: compare with the supplied checksum
cd /path/to/unpacked-directory
sha256sum -c MANIFEST.sha256
```

Do not unzip over a changed worktree without first comparing current bytes
and preserving any new work. The archive is self-contained at its root; the
manifest covers all published input files, including the short handover.

Copy `HANDOVER.md` and `results/erdos398/research-ledger/proof.md` into your
reading queue, not into a theorem/admission. Read them before running any new
research task. The project `AGENTS.md` is the governing repository guidance:
it is a statement repository, not automatically a proof repository.

## 2. Read-only mathematical and ledger replay

Use a Python with the installed/replay dependencies. Verify the code
versions: Python 3.12.14, SnakeMath 0.1.0a1, Snakemake 9.20.0, PyYAML 6.0.3,
jsonschema 4.26.0. `requirements-replay.txt` pins the remaining installed
dependencies; `bundle-info.json` records the observed environment.

A full default check does **not** launch agents, change a journal, write an
assessment/admission or edit the canonical theorem:

```sh
/path/to/replay-python replay-evidence.py --root "$PWD"
```

The fixed allow-list checks include:

1. exact bundle bytes and source identities;
2. the strict selected R2/R3 return/review pair and normalized artifact bytes;
3. independent gate-log integrity and **read-only validation of authority
   history** using SQLite in `mode=ro`;
4. the unchanged failed R1 state and rejected R3 m2 archive;
5. Siege's `NOT YET: the goal #1 is open` gate; and
6. selected exact mathematical controls, including byte-comparisons of stored
   outputs and a separately implemented shadow control.

It prints `PASS` only for an actual zero-exit command with the expected output
where specified. A missing/mismatched source or nonzero check fails the
replay; script failures are not converted to mathematical counterexamples.
Unknown extra files/cache files are not taken as newly qualified evidence.

R3 m2's finite-control replay is labeled as testing **finite examples only**.
Its passing control does not validate its rejected intermediate inequality.
The separate exact algebraic countercheck establishes that error. No swarm is
recreated, and a selected member acceptance is not imported as correctness.

The optional SymPy control additionally requires SymPy 1.14.0 with the same
core dependencies on your selected interpreter:

```sh
/path/to/replay-python replay-evidence.py --root "$PWD" --sympy
```

The original machine used system `/opt/math/bin/python3` for that control.
If the chosen interpreter lacks SymPy, this optional check fails explicitly;
it is not recorded as a pass. The supplied primary `.research-venv` did not
install SymPy; this is a separate optional dependency.

## 3. Optional Lean and controller tests

The two R1 normalization lemmas are not a Brocard proof and can be replayed
where `lean` and a compatible Mathlib environment are already available:

```sh
/path/to/replay-python replay-evidence.py --root "$PWD" --lean
```

Missing Lean is reported `SKIP`, not a completed compilation. Unavailable
formal checks for the later prose proofs are not an optional pass either:
those runs were NOT_RUN in the original record; this tool does not replace
them with text parsing.

The 38-test and 10-test harness suites can be invoked with:

```sh
/path/to/replay-python replay-evidence.py --root "$PWD" --tests
```

This requires a real Git worktree with a HEAD and Lean. Harness initialization
reads `git rev-parse HEAD` to create controlled source identities. It uses
new controlled scratch/fixtures, not arbitrary project data, and returns a
failure if the required worktree/toolchain is unavailable. A successful fake
empty fixture count is never treated as a green full suite.

## 4. Portable dependencies

The original wheel is included at:
`attachments/pls-sintall-wheel-yes-9j5a/snakemath-0.1.0a1-py3-none-any.whl`.
The original odskills archive is at
`attachments/pls-sintall-wheel-yes-9j5a/odskills-public-v0.1.0-alpha.6.zip`.

If the next session uses the same project workspace, its existing
`.research-venv` may be used. A fresh Python environment may instead resolve
`requirements-replay.txt` and install that exact wheel with
`python -m pip install --no-deps`. **No installation is triggered by this
archive or checker.** Transitive wheel files and Lean/Mathlib are not bundled,
so a truly fresh/offline machine needs a separately supplied dependency
environment; the archive alone is not an offline-operating-system image.

## 5. Optional exact idempotent application — original path only

The authority allocation is tied to the original absolute project/authority
path. Do not silently rewrite it after unpacking elsewhere. Default replay
can still validate journal history read-only, but that is not a fresh launch
or fresh application.

Only in the **same original worktree and current authority path**, with the
selected return/manifest/log bytes intact and permission to write local replay
logs, the following asks the real harness for fresh preflight and dry-run;
existing qualified records must support `IDEMPOTENT_RECORDED`:

```sh
/path/to/replay-python - <<'PY'
import sys
from pathlib import Path
sys.path.insert(0, "results/snakemath-ultramath")
from harness_v2 import HarnessWorkflow, _read

for round_name in ["round-02-analytic", "round-03-synthesis"]:
    root = Path("results/erdos398") / round_name
    result = HarnessWorkflow(root).ingest(
        _read(root / "return.json"), _read(root / "receipt.json")
    )
    assert result["retry_mode"] == "IDEMPOTENT_RECORDED", (round_name, result)
    print(round_name, result)
PY
```

This is deliberately **not** run by the default replay script. If any path,
return, review or authority binding differs, stop and reconcile rather than
writing a new journal to make the old receipt fit. For any other destination,
construct a newly authorized harness/card and fresh roster with complete
explicit limits rather than fabricating the original authority allocation.

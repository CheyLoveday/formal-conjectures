# Start here — Erdős 398 / SnakeMath handoff

**Use this project's existing workspace if possible.** Everything below is already
on disk. For another checkout or machine, transfer the ZIP, extract into an
empty directory and use the same relative paths. This file describes evidence;
it does not authorize a new cohort, admission, release or theorem edit.

## First three things to read

1. [HANDOVER.md](HANDOVER.md): key engineering lessons, working-state IDs and
   the exact uniform-coverage gap.
2. [REPLAY.md](REPLAY.md): dependencies, read-only replay and optional tests.
3. [Current mathematical proof/status](results/erdos398/research-ledger/proof.md):
   conditional classifications and what is still open.

**Main boundary:** no full Brocard proof was obtained. Canonical
[FormalConjectures/ErdosProblems/398.lean](FormalConjectures/ErdosProblems/398.lean)
is unchanged and contains `sorry`. R2/R3 qualification is scoped to their card;
their assessments remain OPEN/ADMISSION_MISSING. R1 was NOT_INGESTED.

## Map of the research

| What you need | Exact location |
| --- | --- |
| Round-1 failure and partial proof | `results/erdos398/round-01-invariants/result.json` |
| R1 partial common-witness proof | [m2-structural-proof.md](results/erdos398/round-01-invariants/candidates/m2/m2-structural-proof.md) |
| R1 Lean normalization lemmas only | [m2-normalized-invariants.lean](results/erdos398/round-01-invariants/candidates/m2/m2-normalized-invariants.lean) |
| R1 accepted observer report | [protocol-review.md](.ultramath/smx7dvbkr/m1/protocol-review.md), `monitor-log.md` in the same directory |
| R2 selected analytic proof | [m2/report.md](results/erdos398/round-02-analytic/candidates/m2/report.md) |
| R2 operational/evidence closeout | [closeout.md](results/erdos398/round-02-analytic/closeout.md) |
| R2 alternate accepted $a=8$ derivation | [primary-m1 proof](.ultramath/smx7fgh1w/m1/proof.md) |
| R2 authority, roster and gate records | `results/erdos398/round-02-analytic/{campaign,authority,roster-v2.json,events.jsonl,head.json}` |
| **Corrected R3 synthesis to retain** | [m1/synthesis.md](results/erdos398/round-03-synthesis/candidates/m1/synthesis.md) |
| R3 return, receipt, review and strict manifest | `results/erdos398/round-03-synthesis/{return.json,receipt.json,review.json,verification/manifest.json}` |
| R3 operational closeout | [closeout.md](results/erdos398/round-03-synthesis/closeout.md) |
| **Rejected R3 m2 algebra** | [lead-disposition.md](results/erdos398/round-03-synthesis/superseded/01-m2-algebraic-gap/lead-disposition.md) and `results/erdos398/round-03-synthesis/candidates/m2/` |
| Exact refutation of that algebraic step | [r3-algebraic-gap.md](results/erdos398/research-ledger/checks/r3-algebraic-gap.md) |
| R3 authority, roster and gate records | `results/erdos398/round-03-synthesis/{campaign,authority,roster-v2.json,events.jsonl,head.json}` |
| Research-ledger state/checks | `results/erdos398/research-ledger/` (including hidden `.ledger.sha256`) |
| Primary source PDF | [Naciri 2025 A71](results/erdos398/sources/naciri-2025-brocard-ramanujan.pdf), SHA-256 `5140d5f9df63b52e9555098fe5216fc230730efe932f9f8912ea45f7fe51fa31` |

R3 m2's finite-control replay can pass while its **general** rearrangement is
false. Do not mistake its passing examples for a proof or use its historical
host acceptance as a qualification. M1 contains the corrected algebra.
R3 shadow/monitor files were valuable observations, but their cohorts
exhausted/deadlined without accepted verdicts.

## Map of the implementation and inputs

- **Controller, adapter, tests, schemas and integration notes:**
  `results/snakemath-ultramath/`. Start with
  [its README](results/snakemath-ultramath/README.md); main executable sources
  are `adapter.py`, `adapter_v2.py`, `harness_v2.py`. Test entrypoints are
  `test_adapter.py`, `test_adapter_v2.py`, `test_harness_v2.py`.
- **Skills:** `.skill/`, including `coordinate-snakemath-ultramath`,
  `audit-computational-evidence`, `attack-mathematical-claim`,
  `siege-workflow`, `lean`/`audit` specialists and `prepare-development-handover`.
  Their own licenses/notices are retained.
- **Selected raw Ultramath roots:** `.ultramath/` contains only the named
  `smx7druae`, `smx7dvbkr`, `smx7fgh1w`, `smx7gg08g`, `smx7ghtf8`, `smx7hieol`,
  `smx7hjp6p`, `smx7hk3ik` member trees needed for review/replay—not full
  transcripts, credentials or excluded/default cohorts. Hidden paths may not
  appear in ordinary listings. Use `rg --files --hidden --no-ignore` on a
  specific cohort root, or the exact paths above, rather than assuming they
  are missing. Do not indiscriminately search other cohort data.
- **Original supplied packages:** `attachments/pls-sintall-wheel-yes-9j5a/`
  holds `snakemath-0.1.0a1-py3-none-any.whl` and
  `odskills-public-v0.1.0-alpha.6.zip`.
- **Repository instructions:** `AGENTS.md` plus `README.md`, `CONTRIBUTING.md`,
  `PROOFS.md`, `STATEMENTS.md`, `lean-toolchain`, `lakefile.toml` and
  `lake-manifest.json`.

## Replay from this workspace

Run from the existing project root, without extracting over it:

```sh
.research-venv/bin/python \
  results/handover-erdos398-replay/replay-evidence.py \
  --root "$PWD/results/handover-erdos398-replay"
```

That command validates the **expanded bundle directory**, then replays fixed
mathematical controls and reads authority history in `mode=ro`. It does not
launch agents or apply a frozen campaign. For flags (`--tests`, `--lean`,
`--sympy`), prerequisites and a relocated unpack, read `REPLAY.md`.

The `.research-venv` is present in the current workspace but **not** inside
the ZIP. The ZIP does include dependency pins and the original wheel;
transitive wheels and Lean/Mathlib remain external prerequisites. It also
omits `.git` metadata, so the full harness fixture tests need a real Git
worktree. No source commit should be mistaken for inclusion of the new,
untracked research work.

## What remains mathematically open

A uniform fixed-$k$ or fixed-$r$ cofactor cover for every sufficiently large
solution, or a new global Archimedean bound for the consecutive-coprime
representation. More finite cutoff polishing alone does not bridge that gap.

Do not rewrite historical failures into successes. If current files differ
from `MANIFEST.sha256`, stop and reconcile the changed snapshot before relying
on a previous PASS, starting a replay apply, or beginning another agent run.

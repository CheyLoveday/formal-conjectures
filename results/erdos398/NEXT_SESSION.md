# Erdős 398 — next-session handover after closure audit

Snapshot: 2026-12-04, after the bounded review-only closure audit. **Purpose:
resume analysis safely, not automatically resume solving.** The current
mathematical status is **OPEN**; no finiteness proof or admission was obtained.

## Outcome and boundaries

- **Requested closure audit:** completed, result
  **`NO_GO_NEW_SOLVE_ROUND`**, with **zero qualifying mechanisms**. No current
  route has the required independent, solution-uniform second inequality and
  signed closure margin.
- **Implemented and checked:** exact structural reformulations, conditional
  cofactor bounds, corrected R3 synthesis, R4 weighted-support theorem and its
  coverage/finiteness equivalence, plus explicit no-go routes. R4's selected
  m1 return passed strict non-author review, fresh preflight, dry-run,
  application and exact idempotent replay.
- **Assessment, not admission:** R4 remains `OPEN`, `grounded:false`,
  `ADMISSION_MISSING`, `owner_acceptance:NOT_REQUESTED`, native assurance
  `NOT_RUN`. There is no new Lean proof of these prose results.
- **Not started by this audit:** another cohort, SnakeMath campaign, journal
  application, broad finite search, Lean theorem edit or release.

The positive new quantifier result is: eventual fixed-$k$ or fixed-$r$
cofactor coverage is equivalent to **finiteness** of the original solution set.
Thus further fixed-parameter cutoff work is not an independent route around
finiteness.

## Exact working state

- Repository: `CheyLoveday/formal-conjectures`; branch: `main`.
- Current committed/pushed base for the next session:

  `8c2f6ee9010e3b9696dfc3b3d7b6cdf8a5063eb5`
  (`Add Erdos 398 research and replay evidence`, 1,409 files).

- Remote query through the GitHub connector returned the same `main` OID and
  writable status. No PR was created. Local tracking after the push/fetch had
  no ahead/behind difference.
- Only `.research-venv/` and `.scratch/` remain untracked; they were
  intentionally excluded from the commit. The raw `.ultramath/` tree has its
  own `*` ignore rule. Normalized and selected evidence lives under `results/`.
- No cohort is running: primary `smx7qu942`, shadow `smx7qun9q` and monitor
  `smx7quxpi` closed with accepted scoped submissions. `shell_jobs` reports
  zero running session jobs. Do not resume or blindly relaunch old swarms.
- Canonical `FormalConjectures/ErdosProblems/398.lean` is unchanged at
  SHA-256 `bad00332795365b3d3b95594b1b169f4f88b51bd70bf71edd8227bec27bdf26a`
  and still contains one `sorry`.
- Commit authorship is repository-local `Open Math OS (agent)` with no global
  Git identity changes. This handover is the only new file after that commit.

**Stale documentation to correct on reading:** the older root `HANDOVER.md`
and `results/erdos398/REVIEW.md` section 6 describe repository state before
that commit. Their statement that research is uncommitted is historical.
Use Git and this handover for current state; do not revert the documents or
mistake them for a new R4 archive.

## Artifact and evidence map

| Artifact / requirement | Location | What is actually established / scope |
| --- | --- | --- |
| Main closure-audit entry point | [closure-audit/README.md](closure-audit/README.md) | Eligibility rule, every route's missing second inequality, signed margins and final no-go decision |
| Machine-readable audit state | [closure-audit/AUDIT_RESULTS.json](closure-audit/AUDIT_RESULTS.json) | `qualified_mechanisms: []`, m1/m4 signed comparisons, check identities and explicit next re-entry trigger |
| Audit source custody | [closure-audit/source-hashes.txt](closure-audit/source-hashes.txt) | R1, selected R2/R3, six R4 primary and shadow artifact SHA-256 values |
| Small margin controls | [closure-audit/margin-controls.py](closure-audit/margin-controls.py), `.stdout`, `.stderr`, `.exitcode` | Exit 0, byte-identical output on fresh precheck; no broad search or global proof delegated to code |
| Two retained audit failures | `closure-audit/margin-controls.failed-01.*`, `failed-02.*` | Incorrect m1/m4 blanket comparison and $L_n$-versus-$\log L_n$ mix-up; corrected before pass and not counted as passes |
| Detailed R1–R4 formal review | [REVIEW.md](REVIEW.md) | Mathematical and operational history; its pre-commit repository paragraph is stale as noted above |
| R4 selected application | [round-04-uniform-coverage/closeout.md](round-04-uniform-coverage/closeout.md), `assessment.json` | Selected m1 verified and idempotent, while assessment remains OPEN and unadmitted |
| Current mathematical frontier | [research-ledger/proof.md](research-ledger/proof.md), `ledger.md` | Ledger #9 proved; #10/#11 checks; gate: `NOT YET: the goal #1 is open` |
| Selected m1 theorem | [research-ledger/work/r4-m1-support.md](research-ledger/work/r4-m1-support.md) | Weighted support envelope and coverage/finiteness equivalence; finite computations do not replace the written proof |
| R1–R3 frozen handoff | `../handover-erdos398-replay/`, `../erdos398-replay.zip`, root `START_HERE.md`, `REPLAY.md` | Historical replay only; 650 entries / 1,985,595 bytes, ZIP SHA-256 `fd6773bd0e87629454217f1052a830a3c2e498c545e2e02dc5f48428b857b2a3`; not an R4 archive |

Additional verified history available under those files includes all 649
manifested archive files, both old authority histories (read-only), eight old
mathematical controls, R1 normalization Lean lemmas, 38/38 adapter tests,
10/10 harness tests, SymPy controls, 111,412 arbitrary divisors checked for
R4 m1, and the 23-event R4 gate chain. These establish their stated scopes,
not a canonical proof.

## Remaining work and first blocker

The blocker is exact: no mechanism has both required uniform estimates with
nonzero closure margin. Do **not** open a general solve round merely to make
another cutoff constant sharper.

Conditional targets, deliberately **not ranked**, are:

1. a Pell lower-index bound $j\ge A\log n$ with $A>1/\log2$, which would
   contradict the current $j\le(1/\log2+o(1))\log n$;
2. a bespoke all-allocation approximation $|R_\sigma-1|\ge e^{-D_n}$ with
   $D_n\le L_n=\frac12\log(n!/4)$, avoiding current Matveev budget loss;
3. additive complete-block separation retaining low primes and responding to
   the actual $n=8$ and $n=15$ countermodels;
4. global nonresidue-prime control linked to $n!+1$, not a fixed Wilson window;
5. a genuinely different global Archimedean representation for the original
   consecutive coprimes.

### Earliest permitted next action

**Input:** one independently derived candidate second inequality with its
source, quantifiers and any adverse case. Re-evaluate it against all five
eligibility conditions in the closure audit: canonical object, proved first
bound, independent second bound, explicit signed closure margin and transport
back to the original equation.

**Expected result:** either a single targeted mechanism with a real positive or
negative closure margin, or confirmation that the candidate is not yet usable.

**Stop condition:** if no such inequality is obtained, stop and keep the
current OPEN result. Do not promote a named aspiration to a second inequality,
restore a fixed-$S$ import, restart another general cohort, or write a new
journal/admission merely to continue activity.

## Read-only continuation checks

Run from the committed project root before acting:

```sh
git log -1 --oneline
git status --short

python3 -u results/erdos398/closure-audit/margin-controls.py

python3 .skill/siege-workflow/scripts/ledger.py gate \
  results/erdos398/research-ledger
```

The audit control uses only the Python standard library and requires no new
installation. Its current expected output ends with
`ALL AUDIT NUMERIC CONTROLS PASSED; NO GLOBAL SECOND INFERENCE ADDED`.
The Siege gate is expected to remain `NOT YET: the goal #1 is open`.
For full SnakeMath replay, use the older `REPLAY.md`; external environments,
transitive wheels and Lean/Mathlib are separate prerequisites, and the local
`.research-venv` was intentionally not committed.

This handover records state; it is not authority to launch or promote anything.

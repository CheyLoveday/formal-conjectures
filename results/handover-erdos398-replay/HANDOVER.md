# Erdős 398 / SnakeMath–Ultramath — concise handover

Snapshot: 2026-12-03, project-local evidence. For the next session, for
read-only replay or a separately authorized next attack. **Brocard remains
open.** No admission, release or owner acceptance was performed.

## Outcome and boundary

R1 produced useful invariants but failed normalization by wall budget.
R2 qualified/applied a conditional analytic return. R3 retained a corrected,
source-bound synthesis: same-witness coprime/odd-prime/2-adic invariants,
fixed-$k$/fixed-$r$ bounds, existential-sign filtered classifications and
exact adversarial controls. These are not an unconditional solution to
$\{n\mid\exists m,\ n!+1=m^2\}=\{4,5,7\}$. Canonical
`FormalConjectures/ErdosProblems/398.lean` is unchanged and contains `sorry`.
R2/R3 assessments remain `OPEN`, `grounded: false`, `ADMISSION_MISSING`.
`research-ledger` gate: **`NOT YET: the goal #1 is open`**.

## Exact working state

- Git: `main`, HEAD `7efc6d1bc4e8a3ade51d63269ac108058fd6f3cc`.
  The canonical file is unchanged in Git. Relevant new work is untracked under
  `.skill/`, `results/`, `.research-venv/` and cache `.scratch/`; this handover
  and bundle are deliberately uncommitted. Do not infer commit, merge, push,
  deployment or external approval. Remote/live freshness beyond the current
  workspace is NOT_CHECKED.
- Controller versions exercised: `adapter_v2.py`, `harness_v2.py`, with the
  generic actual-card-round selection in `_round_id()`. Latest focused counts:
  **38/38 adapter**, **10/10 harness** tests, Python 3.12.14, at this source
  checkpoint. These are not production qualifications.
- Primary environment: SnakeMath `0.1.0a1`, Snakemake `9.20.0`, PyYAML
  `6.0.3`, Python `3.12.14`; original wheel and odskills archive are under
  `attachments/`. Exact bytes and dependency pins are in the bundle.
- No caller-started command jobs remained in the project; declared R3 cohorts
  were stopped/closed/exhausted as documented. No new agent operation is
  implied by this handover.

## Evidence map

| Item | Path | Meaning and limit |
| --- | --- | --- |
| Corrected R3 proof | `results/erdos398/round-03-synthesis/candidates/m1/synthesis.md` | Primary `smx7hieol/m1`; final text hash `d748329861c69604fdda04a15f743d7b48f04a009a33a12df6a68c941ea32c72`. Corrected arbitrary-$a$ algebra and scoped classifications; not a Lean proof. |
| R3 selection/review | `results/erdos398/round-03-synthesis/{return,receipt,review}.json`, `verification/manifest.json` | Selected return hash `16b0aa55ea9030553cc8a59bb242bd0423605f0debb71787572291ebf84b8b3e`; normalized at submission wall_ms `794086`, five manifest checks, QUALIFIED, applied and idempotent. Native assurance remains NOT_RUN. |
| R2 selected evidence | `results/erdos398/round-02-analytic/{candidates/m2,verification,closeout.md,return.json,receipt.json}` | Fixed-$k$/fixed-$r$ bounds and exact searches, non-author semantic review. Normalized at `2224274 ms` against `2400000 ms`. |
| R3 rejected derivation | `results/erdos398/round-03-synthesis/superseded/01-m2-algebraic-gap/` | M2's intermediate inequality drops $e^n$. It was never reviewed/applied in SnakeMath. Historical host acceptance could not be revoked; it is not a current proof qualification. |
| Algebra countercheck | `results/erdos398/round-03-synthesis/verification/logs/shadow-algebra-step.*`, `../research-ledger/checks/r3-algebraic-gap.md` | Exact algebraic falsifier, not a Diophantine counterexample. Confirms why m1's $n^{n(1-2/a)}\le2e^n(ar+1)^{2nr}$ is required. The corrected result still holds. |
| Earlier failure/controls | `results/erdos398/round-01-invariants/`, `results/erdos398/sources/` | R1 accepted partial mathematics but `OPERATIONAL_FAILED_WALL_BUDGET`, `NOT_INGESTED`. Naciri PDF and exact hash supplied; no new $10^9$ computation or ABC premise. |
| Full research ledger | `results/erdos398/research-ledger/` | General witness/all-subsets lemma, scoped finite case, false algebra refutation and OPEN uniform-coverage entry, with actual checks linked rather than chat history. |

Declared R2 primary `smx7fgh1w/m1,m2` and shadow `smx7gg08g/m2` were scoped
acceptances; R2 monitor `smx7ghtf8/m1` was an observational acceptance. Other
R2 shadow work had no final accepted solution. R3 shadow `smx7hjp6p/m1`
exhausted and monitor `smx7hk3ik/m1` stopped at deadline without a judgeable
submission: their files helped expose the algebra defect but are **not**
completed accepted shadow/monitor reviews. Host `solved` describes only a
bounded cohort/card, not the canonical problem. No fresh-context mathematical
approval or completed independent code approval is asserted.

## Engineering lessons

1. **Normalize early inside the reservation.** R1 used 2,631,412 ms against a
   1,200,000 ms reservation and could not ingest the useful result. R2/R3
   normalized candidates before further analysis. Save raw reports and custody
   snapshots outside member roots.
2. **Acceptance, semantic proof, qualification, application, admission and
   release are different gates.** Ultramath does not adjudicate semantics
   automatically; SnakeMath validates evidence structure and authority, not
   arbitrary mathematical prose. The R3 m2 incident is the concrete warning.
3. **Test general algebra, not only finite examples.** M2's exact numerical
   controls passed while its general rearrangement was false. Independent
   shadow algebra review had an actual counterexample. Preserve such negative
   controls and initial failures, not just green final runs.
4. **Rebind every identity late.** Actual roster/root/direction/model, raw
   report, artifact bytes, return/review, source member and authority state
   must agree. A historical acceptance cannot be undone with another verdict;
   build correction/erratum handling before using the host as a truth certifier.
5. **Launch only from checked requests.** Always supply members, minutes,
   steps and model; reconcile returned limits and budget before use. Default
   cohorts were stopped and excluded, not recycled as evidence. Tool budget
   `2*members*member_steps` is only a host-receipt convention, not measured
   model-call spend.
6. **Keep operational defects visible.** R2's hardcoded `r1` caused a genuine
   dry-run failure; generic `_round_id()` fixed it and the new non-r1 fixture
   exercises actual application. Source revision/member locks and role policy
   needed consistency repairs. `set_directions` currently writes SUBMITTED:
   preserving still-running host statuses required separate correction—clean
   that API before production. `source.path` denotes an external origin while
   `source.member` identifies the locked statement; do not present them as a
   matching-file hash receipt. Non-Lean evidence still requires explicit lead
   verification manifests, not the Lean-only convenience runner.

## Remaining mathematical gap

The useful common-witness result and bounded cases do not establish uniform
coverage. Needed is one of:

- fixed $r,N_0$, independent of the solution, such that every sufficiently
  large $(n,x)$ with $x^2=n!+1$ has some $\varepsilon\in\{\pm1\}$ satisfying
  $\omega(x-\varepsilon)\le r$ (or the analogous fixed-$k$ statement for
  $K(x-\varepsilon)<k$); or
- a new global Archimedean bound for consecutive coprimes $a,b$ with
  $ab=n!/4$.

Choosing parameters after seeing a cofactor is not such a cover. The existential
sign is not automatically both signs, the high-2-adic sign, or one sign across
composite moduli. Naciri's printed $4e^2 9^8<10^9$ is false; my finite bounds
avoid it. The next useful step is a new global mechanism, not another routine
finite-cutoff refinement.

## Next permitted step

Re-read and hash current sources. For replay, start with `REPLAY.md` and the
byte-level evidence checker, then independently rederive the decisive algebra.
A new mathematical investigation must name a plausible route to the uniform
cover or global bound, its permitted resources and a falsifier/stop condition;
without one, stop with the current OPEN gap. Do not automatically resume agent
cohorts, apply an immutable campaign under a different authority path, write a
new ledger admission, or promote member/host status to proof or release.

# Monitor closing report — Erdős 398 R3 source-bound synthesis

Observation snapshot: 2026-12-03T11:58:44.430384+00:00. Read-only monitoring only; no lifecycle, ledger, authority,

review, admission, release, canonical-source, or other-member writes were made.

## R3 roster, chronology, and normalization

Requested and actual role limits agree exactly: primary `smx7hieol`, 2 members × 35 steps, 18 minutes; shadow `smx7hjp6p`, 1 × 30, 16 minutes; monitor `smx7hk3ik`, 1 × 30, 16 minutes. Four actual members are below `active_member_cap=8`; no additional role swarm was observed. Launch events: R3 initial 11:41:14.500 UTC; primary 11:41:51.976; shadow 11:42:50.579; monitor 11:43:09.617. Actual roster starts were respectively 11:41:42.792, 11:42:43.059, and 11:43:01.631. Roster `RUNNING/pending-direction` fields are launch snapshots, not terminal acceptance states.

Event 5 reconciled the roster at 11:52:33.590 and event 6 normalized a return at 11:52:33.670. R3 normalization selected `.ultramath/smx7hieol/m2` (member `m2`), return SHA-256 `77b0b82894f65a9dc8360cc3abb82bdca8bde472ccb7bd82bf49263345901477`. The selected original `candidate.md` hashes to `52c07bc3e87f5977396ae66812b08f9e658d07cd5be09c357058ce21a6d6e41d`. This is exactly the m2 candidate containing the local algebraic display defect below; normalization does not repair it. At this snapshot R3 has `receipt.json`, `return.json`, and `member-report.json`, but lacks `review.json`, `result.json`, and `closeout.md`; no R3 review/apply, admission, assessment, owner-acceptance, or release state is inferred from member submission or normalization.

## Concrete mathematical defect

Primary m2 `candidate.md` (SHA-256 `52c07bc3e87f5977396ae66812b08f9e658d07cd5be09c357058ce21a6d6e41d`), line 104, claims the few-prime inputs yield
`(n/e)^(n(1-2/a)) <= 2(ar+1)^(2nr)`. This drops `n^(2n/a)` from the correct precursor
`(n/e)^n <= 2 n^(2n/a) (ar+1)^(2nr)`. It is an unjustified/false general algebraic display, not a Brocard counterexample. For `n=1000,a=8,r=1`, exact estimates show `(1000/e)^750 > (4000/11)^750 > 2*9^2000`; this numeric `n` is only an algebraic test. The final fixed-r bound is recovered by the corrected rearrangement `n^(n(1-2/a)) <= 2 e^n(ar+1)^(2nr)` followed by power `a/(n(a-2))`. The reviewed R2 proofs contain the correct derivation. The defect requires correction or explicit scoping before qualifying that R3 derivation; this monitor does not promote the later m1 candidate.

Shadow independently documented this in `scoped-review.md` and `algebraic_step_control.py`. I copied and ran the latter: exit 0, including both exact comparisons and corrected exponent identities. The final m2 numerical control does not test this general rearrangement.

## Other mathematical/evidence observations

The existential-sign restriction cannot be strengthened to both signs: at `(5,11)`, 10 is squarefree and 12 is not; at `(4,5)`, omega(4)=1 but omega(6)=2. R2 m1's single-complement switching prose remains false: at n=4, `(A,B)=(6,4)` works but complement `(2,12)` has difference 10. This does not refute the all-subsets theorem; complementation preserves the coefficient 2-adic labels and all subsets still cover both allocations. At `(7,71)`, 71 mod 15 = 11, so componentwise signs do not give one sign at composite modulus 15. The source's printed `4e^2*9^8<1e9` is false because `e>5/2` gives `25*9^8=1076168025>1e9`. These checks do not affect the repaired finite bounds.

The actual residual remains uniform fixed-k/fixed-r cofactor coverage for all sufficiently large solutions, or a new global Archimedean bound. Bounded searches, common-witness valuations, and conditional fixed-parameter cutoffs do not close it. Weak ABC is not an admitted ingredient.

## R1/R2 state separation and R2 terminal filenames

R1 `result.json` records `OPERATIONAL_FAILED_WALL_BUDGET`, accepted partial candidate `smx7druae/m2`, `workflow_state=NOT_INGESTED`, `journal_events=0`, over-budget wall time, release/owner acceptance NOT_REQUESTED. Partial member acceptance is not ingestion. R1's six-event log ends with NORMALIZE DENIED.

R2 selected only m2 for the strict chain. Its return/receipt binds wall_ms 2224274 (<2400000) and return SHA-256 `28641aa67b37dd3879992d974a0b63d359ffe3946af4af7d8c50fb1e389d0c63`; `return.json` and the stored submission have exactly that hash. Its journal review is QUALIFIED with basis INDEPENDENT_CHECK, while `observed.native_assurance=NOT_RUN`. The generated assessment remains OPEN, grounded=false, blocked by ADMISSION_MISSING, owner_acceptance=NOT_REQUESTED. Member acceptance, QUALIFIED review, journal/apply VERIFIED, assessment/admission, owner acceptance, and release are therefore distinct; none of the latter admission/owner/release steps is established.

Actual R2 terminal chronology and filenames: event 9, 11:31:46.689, DRY_RUN FAILED; `events-000009.stderr` says `snakemath: unknown research round` (stdout empty). Event 11, 11:34:49.861, DRY_RUN VERIFIED; `events-000011.stdout` records state DRY_RUN and the retained stderr is a dry-run DAG. Event 12, 11:34:59.166, APPLY VERIFIED; `events-000012.stdout` records workflow state VERIFIED and assessment output hash `4b90fc24109e66f1a4dc88be2e6a38c8a3c64c2d6bc983d4185297a4b1ee7ec0`; stderr records completed round/campaign jobs. `result.json` says dry_run/apply VERIFIED and retry IDEMPOTENT_RECORDED. Earlier event 6 normalized at 11:21:17.686 and event 7 reviewed at 11:30:59.845.

## Source binding and checks actually run

All six frozen evidence SHA-256 values in the brief match the actual R1 proof, R2 m1 proof, selected R2 m2 report, lead review, prior monitor audit, and Naciri PDF. Canonical `FormalConjectures/ErdosProblems/398.lean` still declares `theorem erdos_398 ... := by sorry`; its observed SHA-256 is `bad00332795365b3d3b95594b1b169f4f88b51bd70bf71edd8227bec27bdf26a`. No formal Lean check was run by this monitor.

One metadata caution: R3 `plan.source.path` points to selected R2 m2 report bytes `bc6b8eb1f171be8afe2e781cce9301ad7405d2d6a844bfd52e5eaf5d3bf26438`, while `plan.source.sha256` is `637eb1f76eab926e05f8beb839816527a942b6f745aa7899095513438b1653ad`, which instead matches the R3 campaign statement/claim revision. The brief's explicit source bindings are correct; this mismatch in the plan.source fields should not be silently interpreted as a matching file receipt.

Controls copied into this monitor directory and actually replayed: primary m1 script `8686a00b…6a7d` exit 0; primary m2 `4cbb5a8c…aad0` exit 0; shadow independent control `3d53619f…d8d1` exit 0; all stderr empty. The algebraic defect replay also exited 0. My separate exact adverse arithmetic passed and is retained in `monitor-adverse.stdout`. These executions are replays/finite controls, not fresh-context independent mathematical approval. Transcript ordering is not used to infer fresh-context independence, and member-submission tool receipts are not owner acceptance.

Artifacts: `observed-state.json` records parsed states, chronology inputs, submission observations and replay text; `replay-*` files preserve copied scripts/logs; `monitor-adverse.stdout` preserves the exact checks; `SHA256SUMS` binds this closing report and state summaries.

# Erdős 398 — Round-4 operational and mathematical closeout

## Outcome

The bounded Round-4 ensemble completed all three roles: six primary routes,
one shadow and one monitor. All six primary submissions were independently
reviewed and accepted only for their declared partial claims. The shadow and
monitor were accepted for bounded review/observation, not for mathematical
approval.

**Brocard remains OPEN.** The canonical declaration is unchanged and contains
`sorry`. No uniform cofactor cover, global-finiteness theorem, admission or
release was obtained.

The selected m1 result proves an exact weighted factorial-divisor support
bound and, importantly, that eventual fixed-$k$ or fixed-$r$ cofactor coverage
is equivalent to finiteness of the original solution set, including vacuous
coverage in the finite case. The next useful result must therefore establish
finiteness or a different global mechanism; another conditional cutoff does
not bypass it. See `../research-ledger/proof.md` and
`../research-ledger/work/r4-m1-support.md`.

## Candidate dispositions and normalized returns

| Member | Scoped accepted result | Return SHA-256 |
|---|---|---|
| m1 | Weighted support envelopes, fixed-$r$ cutoffs, coverage/finiteness equivalence | `ff62c25f768f3154bb642ab961bc348392b6195d4c4324f045a918b58c5e1c2d` |
| m2 | Exact prime-log transport and asymptotically failing Matveev budget | `42bcb3f31133497f26e861905b807aeec5fcb266098b149dbe607022d19b22f7` |
| m3 | Wilson criterion and guarded Dirichlet fixed-window no-go | `3c636b40ab3b95d85cbf21865bd78411037680a5f2b6bb83f8572d01ce0d2ac8` |
| m4 | Each-sign $n<11\,3^{R-1}$ bound, finite classifications and block no-go models | `e24877f2c82c7c634da4fcf8ae3a30eaf7a9cc97febfe3ac8124a324df4f9d6b` |
| m5 | Factorial-kernel/Pell primitive-index and regulator asymptotic | `d78321ef565ba81b7c7945d0d28835e9d61b2d36ed6a713a8322ab9ffac90ea7` |
| m6 | Low-2-adic fixed-$K$ sign collapse, relaxed countermodels and growing budgets | `a0497dd4ab5bec20367d1b427e089b2eebfc49976b2df6bba169150091b40a7e` |

Every original primary manifest passed. Raw submissions match the transcript
host reports plus one LF; receipt/return hashes and normalized artifact hashes
match the original bytes. The six candidate-specific returns are under
`candidates/`. Only m1 was selected for review and application; the other five
were not applied.

The shadow's independent precheck and 58-file manifest passed. Its selected
m5 snapshot is not the later final m5 hash; the one-line correction is valid
and separately recorded. It supports general Pell existence/powers being added
to m5's source map. No reviewed snapshot was silently substituted for the
selected normalized m1 return.

## Selected verification and application

The selected m1 verification manifest has four current lead checks:
source/artifact hashes, exact rational-interval replay, independent 70-digit
Decimal replay and semantic comparison. The lead did not author m1. Its strict
review is **QUALIFIED / INDEPENDENT_CHECK**; the proof and return hashes are
those in the table above.

The exact control and independent Decimal replay both exited 0 with
byte-identical stdout and empty stderr. They checked 111,412 arbitrary
divisors for $4\le n\le20$, including 58,406 size-qualified cases, all tabled
thresholds and adjacent cutoff transitions. The mathematical implication was
reviewed separately from those finite controls.

Final SnakeMath stages:

- fresh `PREFLIGHT`: VERIFIED, `mode=CURRENT`;
- `DRY_RUN`: VERIFIED;
- `APPLY`: VERIFIED;
- retained exact retry: **IDEMPOTENT_RECORDED**.

The generated [assessment](assessment.json) records **OPEN**,
`grounded: false`, `ADMISSION_MISSING`, with `owner_acceptance: NOT_REQUESTED`.
Native assurance remains `NOT_RUN`. There is no Lean proof of the new prose
results and no independent admission or owner acceptance.

## Closeout of independent roles

The monitor's closing report was replayed against the 17-event pre-review gate
chain. Its 64-entry manifest passed. It correctly reported requested/actual
limits, no direction placeholders, raw-report custody, primary/shadow drift,
status lag and the absence of the then-not-yet-run review/application gates.
It is closed as an accepted **observational** report through
2026-12-03T17:24:20.050Z, not as mathematical approval.

The monitor's incomplete lead mirrors were reconciled after its observation:
m1 +1 file, m2 +21, m4 +1, m6 +3 and shadow +48. All primary and shadow lead
copies now pass their complete source manifests. Existing bytes were not
overwritten; `candidates/mirror-reconciliation.json` records the additions.

The field `limits.max_swarms: 1` remains documented beside three roled swarms
sharing one declared attempt. It was not silently rewritten. The normalized
roster intentionally preserves receipt-time `RUNNING` statuses even though all
cohorts later submitted, so the selected return/review continue to hash-match
their normalized roster. Roster labels are not liveness claims.

## Retained incidents and limitations

- Initial card setup used an unsupported gap label and failed **before any
  agent launch**. It was corrected to the governed `uniform_bound`; no host
  effect or journal application resulted.
- Archive identity and all 649 manifested files passed; all eight historical
  mathematical controls passed. The Lean normalization lemmas compiled, all
  38 adapter and 10 harness tests passed, and SymPy 1.14 controls passed.
  The first separate SymPy call failed on `No module named 'snakemath'`; it was
  rerun using the existing Python 3.12 SnakeMath environment, and the initial
  failure is not counted as a pass.
- M6's original failed assertion and correction, m2's initial code failure,
  the lead-written m6 checker's initial failure and the monitor's closing
  wrapper failure are all retained. The pre correction lead-checker script was
  overwritten and is not separately recoverable; only its final version is
  exactly replayable.
- M3/m5 version drift, historical m4 snapshot custody and the incomplete
  pre-review failed-script record are documented rather than concealed.
- No exhaustive new $10^9$ computation, weak-ABC premise, formal PNT/Carmichael
  proof or fresh-context approval is asserted. External theorem imports are
  scoped in the candidate notes and selected lead review.

## Siege ledger and next action

Ledger entry #9 records the selected weighted-support/coverage theorem;
entries #10 and #11 record model-reading and computation checks. The ledger
checkpoint is **PROGRESS: #9**, while its gate remains
**`NOT YET: the goal #1 is open`**.

No additional swarm is justified merely to repeat these bounds. Re-enter only
with a materially new global argument for finiteness, a proof of one of the
named route-specific missing statements, or an actual counterexample to a
checked lemma.

The first attempt to append closing events named `IDEMPOTENT_CHECK` and
`CLOSE` was rejected by the gate-event schema before any append. The fresh
retry had already returned `IDEMPOTENT_RECORDED`; it is honestly logged as a
further `PREFLIGHT`, and the lead close is logged with the supported
`MONITOR` event type. No event was backdated or given an unsupported name.

Final artifacts and this report are uncommitted project files.

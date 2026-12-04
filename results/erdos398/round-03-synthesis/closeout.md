# Erdős 398 — Round-3 operational closeout

## Outcome

The selected corrected primary `smx7hieol/m1` gives a valid conditional
source-bound synthesis, including the arbitrary-$a>2$ fixed-$r$ bound,
$a=8,r=1$ cutoff $n\le1957$, exact filtered classifications and common-witness
valuation/all-subsets characterization. **The unrestricted Erdős 398 theorem
remains open.** See `../research-ledger/proof.md`.

The final member report arrived at `1796298896878` ms, which is `794086` ms
after the actual primary start and below the `1080000` ms reservation. That
actual submission timestamp was used for normalization. All seven final
member manifest entries and the exact script replay passed. The current
selected return SHA-256 is
`16b0aa55ea9030553cc8a59bb242bd0423605f0debb71787572291ebf84b8b3e`.

## Correction and retained history

Earlier m2 material was initially accepted before the lead found a real local
algebraic gap: its intermediate
`$(n/e)^(n(1-2/a)) <= 2(ar+1)^(2nr)$` is false and omits the required $e^n$
factor. Post-acceptance, a second host verdict could not be made because no
submission waited for a verdict. Thus the host's historical m2 acceptance is
explicitly errata-bearing, **not** the retained proof qualification.

The m2 return was never SnakeMath-reviewed or applied. It is preserved under
`superseded/01-m2-algebraic-gap/`, with a `NORMALIZE DENIED` event, original
return SHA `77b0b82894f65a9dc8360cc3abb82bdca8bde472ccb7bd82bf49263345901477`,
and complete original artifacts under `candidates/m2/`. The selected m1
proof uses the correct rearrangement instead. The erroneous intermediate is
refuted as an algebraic statement, not misreported as a Diophantine
counterexample.

## Role distinction

- Primary `smx7hieol`: m1 accepted for the corrected scoped synthesis; m2 has
  the historical acceptance/known erratum described above. The other m2
  computational examples are usable finite evidence but not its rejected
  general inference.
- Shadow `smx7hjp6p`: produced a detailed review and algebra control, then
  exhausted without a solution submission. Lead inspection/replay does not
  turn it into an accepted shadow verdict.
- Monitor `smx7hk3ik`: produced a read-only closing report and useful exact
  controls, then stopped at its deadline without a submission. The lead
  checked its hashes (all passed), including its independent algebraic warning;
  no completed accepted monitor verdict is claimed.

All declared actual host request limits matched: primary 2/18/35, shadow
1/16/30 and monitor 1/16/30 on `moonshotai/kimi-k3.1-pro`; respective observed
budget receipts 140/60/60 were consistent with the known tool-receipt
convention only. The primary/shadow/monitor are closed; no further cohort was
launched. Host reports marked accepted do not imply admission or general
mathematical qualification.

## Lead-controlled checks

- m1 exact control: exit 0, empty stderr and byte-identical output;
  exhaustive squares 0..6531 and 2,890 subset candidates through 29.
- Independent shadow finite control: original-path replay exit 0, matching
  stored JSON. A failed relocated replay (wrong hardcoded root calculation)
  is retained under `verification/logs/shadow-controls-moved-root-attempt.*`
  and is not represented as a pass.
- Shadow algebraic control: exact countercheck exit 0, confirming the bad
  intermediate and the corrected exponent identities.
- Read-only monitor closing files: complete checksum manifest passed.
- Lead semantic check records source/hypothesis preservation, finite coverage,
  existential signs, complement failure and the remaining uniform-cover gap in
  `verification/lead-review.md`.
- The monitor's metadata warning is preserved: `plan.source.path` points to
  the previous R2 report locator, while `source.sha256` identifies the R3
  `statement.md`. The former is the external origin locator; the latter is
  not a hash of that path's bytes. They are not reported as a matching-file
  receipt or silently rewritten in the frozen campaign.

## SnakeMath result, with its boundary

Five exact non-author manifest checks passed. The selected review is
`QUALIFIED`/`INDEPENDENT_CHECK`. The card's actual round `r3` is passed by the
generic round-selection harness; dry-run and application are `VERIFIED`, and
fresh selected retry is `IDEMPOTENT_RECORDED`.

Generated assessment:
`results/erdos398/round-03-synthesis/work/0d191552670f5818bf855f80861fac6229b66be97b3db66e721c95e36c57654b/assessment.json`.
It records `OPEN`, `grounded: false`, `ADMISSION_MISSING` for the derivation
and `owner_acceptance: NOT_REQUESTED`. No admission or release was performed.
Governed `observed.native_assurance` remains `NOT_RUN`; text arithmetic and
Python replay are not a new Lean proof. The canonical theorem with `sorry`
was not edited.

The Siege ledger records the useful same-witness theorem, the scoped finite
case, checked algebraic refutation and the missing uniform coverage. Its gate
says `NOT YET: the goal #1 is open`. R1 remains an operationally failed,
non-ingested earlier round; the selected R2 application remains restricted to
its own card. No completed multi-swarm production-readiness or fresh-context
independent approval is inferred from this result.

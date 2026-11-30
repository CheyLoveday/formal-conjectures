# Review of finite-sum bypass calibration (entry 10)

Checker: coordinator, reading code written by swarm member m6.

Read all of the copied `verification/analytic/OddIntervalPartialSums.lean`, the native-goal definitions in `PintzInputs.lean`, `NOTE.md`, and `AUDIT.md`.

- `oddIntervalSign_iff_partialSums` has the intended exact shared quantifiers: all `LargeBad d`, every real `s ∈ [19/20,1)`, and every natural `N ≥ 1`. The required lower bound is `-d*N^(-s)` on the full native weighted character sum, not a weaker odd-support limit or a finite exceptional set.
- Forward: `JacobiAbel.ordered_error` gives `sum_N - Lreal ≥ -d*N^(-s)`; interval nonnegativity hence gives the required finite bound.
- Reverse: the full ordered sum tends to `Lreal d s` and the lower bound tends to zero (`s > 0`), so the comparison theorem recovers nonnegative limit. The equivalence is therefore correct but does not avoid the underlying analytic input by mere abdication to finite sums.
- The broader-class lemmas are one-way implications. They do not imply that `¬IsSumThreeDistinctOddSquares` is irrelevant mathematically or cannot be used in a successful proof. `oddIntervalSign_of_no_largeBad` is merely a valid vacuity lemma; no emptiness theorem is proved.
- The explicit odd-limit value follows by uniqueness of limits from `odd_ordered_limit`; the source primitive is not changed. `candidateSign_of_partialSums` is the specialization to `31/32`, not the full interval.
- Read, but not accepted as formal conclusions: the heuristic Pólya–Vinogradov discussion, the claim that classification is the only arithmetic route, recent donor/public-record notes, and an inference that the primitive is almost certainly vacuous. They do not affect the compiled interface. Finite scans cover only their reported domains.
- The last direction remains the same: neither actual uniform interval nonnegativity nor the stronger real-zero exclusion nor `LargeBad` emptiness is supplied.

No gap found in the finite-sum/real-value formal calibration or its declared hypotheses. No unconditional native sign proof or public A343099 proof is accepted.

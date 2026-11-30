# Review of the exact interval/multiplicity interface (entry 6)

Checker: coordinator, reading code written by swarm member m3.

Reviewed the copied source `verification/analytic/OddSignInterface.lean` in full, including its definitions, all 22 exported theorems, and #print-axioms commands, and its dependencies `RealAbelSign.lean`, `SubOneContinuation.lean`, `OddIntervalAudit.lean`, `OddIntervalDonorBridge.lean`, and `PintzInputs.lean`.

- The primitive remains exactly the source-shaped `PintzCutoff.OddIntervalSign`; neither `LargeBad`, its endpoints, nor the real interval is changed.
- `oddIntervalSign_of_intervalZeroFree` really takes the open interval `(19/20,1)`. Strict positivity inside comes from the positive anchor at one and absence of zeros. Continuity at `19/20` handles that endpoint; no endpoint nonvanishing is asserted.
- `deriv_eq_zero_of_oddIntervalSign` is a local-minimum argument at an interior zero. It only derives `deriv = 0`, not that the derivative is nonzero or that the zero does not exist.
- The capstones retain the full conjunction of `OddIntervalSign`, `ZerosSimple`, and endpoint nonvanishing. They are not unconditional zero-free-region theorems. The `β ≥ 1` branch genuinely uses `Lreal_pos_of_one_le`.
- The real-analytic quadratic and linear examples prove only the generic obstruction. They do not rule out arithmetic arguments for the actual L-functions.
- The near-zero reduction has the explicit `SignSymmetry` hypothesis. Consequently that exported theorem is conditional even though all its proof axioms are standard. The separate accepted zero-symmetry module does not establish this nonnegative reflection.
- No numerical script is a Lean proof dependency. No source-proof claim from m3's prose beyond these checked declarations is adopted. In particular, its comment about the unavailability of a root-number/route to zero symmetry is stale relative to the separately replayed `ZeroSymmetry.lean`.
- The main target remains unproved because the necessary analytic/occlusion premises have not been supplied.

No gap found in the scoped formal interface. This reading is not independent verification of the donor literature or of the unconditional A343099 classification.

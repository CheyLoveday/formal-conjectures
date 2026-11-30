# A343099 OddIntervalSign: exact problem

Prove, with no further hypotheses, in the current native Lean 4.35.0 tree,
`A343099.PintzCutoff.OddIntervalSign`, with only the axioms
`propext`, `Classical.choice`, and `Quot.sound`.

The definition does not assert general interval nonnegativity of an abstract
function. It says precisely

```lean
∀ d, A343099.Consolidated.Cutoff.LargeBad d →
  ∀ s : ℝ, 19 / 20 ≤ s → s < 1 →
    ∃ v : ℝ, 0 ≤ v ∧ Filter.Tendsto
      (fun N : ℕ => ∑ n ∈ Finset.Icc 1 N,
        (A343099.JacobiOddSeries.oddCoefficient d n : ℝ) *
          (n : ℝ) ^ (-s))
      Filter.atTop (nhds v)
```

The public A343099 classification is not the goal of this ledger itself; it needs
also existing known structural inputs, which are outside the new missing proof.
No weakening to positive/nonnegative `Lreal` outside the stated interval, no
`GRH`, no assumption of `NoRealZeroAbove`, and no donor source compiled as a
proof of itself may replace this deliverable.

Done means: exact named theorem / exact definition proved from current files,
a native Lean replay, `#print axioms` limited to the three allowed axioms, and
precise source attribution of any genuinely new supplier. A fixed-width real-zero
exclusion is allowed as proof method if established, not as assumption.

# A343099 odd-sign audit

1. `PintzCutoff.OddIntervalSign` is the theorem to prove. There is no source
   licence or license convention allowing the old raw donor to be imported.
2. Verified predecessor `RealAbelSign.oddIntervalSign_iff_nonneg` reduces it
   exactly to `∀ d, LargeBad d → ∀ s, 19/20 ≤ s → s < 1 → 0 ≤ Lreal d s`.
   Its exact limit is `(1+2^{-s}) * Lreal d s`. This uses χ_d(2)=-1 when
   `d % 8 = 3`.
3. `SubOneContinuation.Lreal_eq_LFunction_re_of_pos` supplies the continued
   `LFunction` identity for every real `s > 0`, with `d % 8 = 3`.
   The generic bound `GeneralPintzLower` is already proved separately; neither
   it nor the continuation supplies nonnegativity in the interval.
4. **Interface audit distinction:** `RealAbelSign.NoRealZeroAbove (19/20)`
   (equivalently, `SubOneContinuation.StripZeroFreeLFunction (19/20)`)
   SUFFICES via continuity plus an anchor at 1. It need not be equivalent to
   OddIntervalSign: nonnegative values permit touching multiple zeros, while
   the zero-free premise forbids those zeros as well. Any claimed equivalence
   requires an independent zero-multiplicity / sign-change result.
5. The next exactly checkable step is therefore the nonneg version in
   `LFunction` language, not a claimed oddSign↔zero-free equivalence. A touching
   quadratic at `19/20` is an abstract-function warning for stronger interfaces.
6. Work items under the new focused run `smx2ew3i8` include direct sign methods,
   characterization of the classical real-quadratic missing estimate and
   donor-source interface qualification. The large 2,924-module QRH-style
   development is not admitted. No finite table is evidence of all LargeBad.
7. No result currently settles the goal. Any next solution must use no `sorry`,
   custom axioms, `native_decide`, unverified source scopes or hidden extra
   hypotheses. Native/main distinct `A343099.Bad` environments remain separate.

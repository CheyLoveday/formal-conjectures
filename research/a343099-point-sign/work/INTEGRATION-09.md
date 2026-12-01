# Pintz negative-allowance native integration

Base: `b3726e7de6594ac11662a3d9eea1d0ae673d80c1`.

## Native adapter repair

The generic `A343099.PintzPoint.pintzLowerBound_of_negative_allowance` was already
valid. The native consumer failed because its coefficients `a`, scale `M`, and
function `L` are **implicit** parameters, whereas the initial `refine` supplied
them positionally as proof arguments. They are now passed by name. The native
`ordered_limit` gives $\chi(n)n^{-s}$, while the generic premise is written
$\chi(n)/n^s$; a finite-sum congruence with `Real.rpow_neg` and
`div_eq_mul_inv` performs the exact conversion. No statement or analytic premise
was changed to make the build pass.

The repaired `verification/analytic/PintzMarginExport.lean` declares the exact
native `NegativeAllowance` and proves:

```lean
lOneLower_of_negative_allowance (hpoint : NegativeAllowance) : LOneLower
nonneg_implies_negativeAllowance (h : ∀ d, LargeBad d → 0 ≤ Lreal d (signPoint d)) :
  NegativeAllowance
```

with the allowance fully expanded at the frozen point in the source. In particular,
`NegativeAllowance` remains a supplied universal analytic hypothesis, not a native
theorem proved from the coefficient or ordered-series inputs.

## Independent checks

- The verbatim m3 `PintzMargin.lean`, SHA-256
  `92a5006132267fb5643f325dadc0c6d2e437244ef4d8f49896fdb75a85fc4134`, replayed
  in 57.38 s. Its four reports have only `propext`, `Classical.choice`, and
  `Quot.sound`; the output contains only the four inherited unused-`simp` warnings.
- The repaired native export replayed in 2.78 s with no warnings and those same
  three axioms in both reports. See `../checks/pm-export-clean.log`.
- The source-estimation control replayed in 4.00 s (six standard reports), and
  the finite-gap control in 2.28 s (four standard reports).
- Inventory after preserving the expanded source set: 348 files, 3,017
  declaration sites, zero axiom declaration sites.
- `verification/native/InterfaceAudit.lean` retained its frozen hash
  `a5104f91762df01b80dd53d5bbe7492b0196ad959e3ba92e6842959312340e75`.

The m3 generic result and m1/m6 adverse controls were accepted as scoped reports
only; `smx44bych` ending administratively solved does not close A343099. The
complete expanded native/main replay receipt is `../checks/expanded-replay.log`.

# Open gaps against A343099

Prove the exact classification
`Bad n ↔ n ∈ {3,11,19,27,43,51,67,99,123,163,187,267,627}` for every n,
where `Bad n` is the registered no-three-distinct-positive-odd-squares predicate.

## Remaining mathematical inputs

1. **OneSidedGauss.** Prove `24 * hPrim n ≤ r3prim n` for every
   `n % 8 = 3` with `3 < n`. Primitive representation existence is the first
   necessary open lemma; the completed part proves only that one representation
   supplies its 24 signed/cyclic images. The optimal-embedding/Picard-class
   count and match to the reduced proper form count are still open.
2. **Effective analytic comparison.** Prove `BadSquarefreeClassNumberComparison`,
   or alternatively `ReducedFormLowerBound` with any `0 < C ≤ 14`. This needs the
   form/ideal class-number bridge and the actual quadratic L-function estimate
   near one. The external near-one zero-free theorem has not been imported
   here.

`InteriorRepWitness`, the bad upper bound on `hPrim`, and the bad identity
`hPrim = nCount` are supporting formulations. Their reductions are compiled,
but they do not evade the first input above.

## Proven and replayed

The final conditional reduction passes `make check` on Lean 4.35.0 with
Mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679`. The inspected axioms contain
only `propext`, `Classical.choice`, and `Quot.sound`. No `sorry`, custom axiom,
or `native_decide` was introduced. Boundary/interior counting, root tracking,
exact root-pair cardinality, reduction theory, the finite chunk sieve and
square-multiplier lifting are proved. All 13 exceptions are proved bad.

## Not proved or admitted

The original conjecture is **not proved**. No original archived Open Conjectures
export was recovered, and OMA admission of the present development has not
been run. Conditional theorems accept the named premises; numeric searches and
failed normalized/Gram coverage constructions are not substitutes for them.

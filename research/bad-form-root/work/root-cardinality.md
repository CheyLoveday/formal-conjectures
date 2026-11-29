# Exact root-pair cardinality: review receipt

Origin: `.ultramath/smx1q2b7r/m5/CardinalityBridge.lean`; integrated as
`A343099/RootCardinality.lean`.

## Root attachment

`A343099Track.root_tracking` proves that any determinant-one reduction of
`(n,2r,m)` to `(1,0,2)` with `r²+2=nm` satisfies
`n ∣ M.s-rM.r` or `n ∣ M.s+rM.r`. The independent reading recomputed the two
`q_act` evaluations in the proof: they yield `(n*M.p+r*M.r)²+2M.r²=n` and
`M.s²+2M.r²=n`. Equality of the two squares gives exactly the asserted
divisibilities.

`exists_rep_with_root` keeps this congruence after taking absolute values and
constructs positive coprime `a,b` with `2a²+b²=n` and `b ≡ ±x*a (mod n)`.

## Exact cardinality

The new `card_rootReps_le_nCount` selects root-attached solutions and proves
injective choice on `rootReps`; the canonical `x=-y` case follows from the
`ZMod.val≤(-val).val` convention. Combined with the existing solution-to-root
injection, the module proves

- `card_rootReps_eq_nCount`: canonical root pairs equal `Orbit.nCount`;
- `two_mul_nCount_eq_card_rootSet`: total roots equal twice `Orbit.nCount`;
- `nCount_pos_iff_exists_root`: positivity of `nCount` is equivalent to the
  existence of a modulo-`n` root of `-2`.

The module also derives prime support from `BadHasSolution`, and derives that
proposition from an explicitly supplied Legendre primitive three-square
existence theorem. Neither `BadHasSolution` nor Legendre is silently assumed
as a proved result.

## Verification

- Independent compile of the originating file: exit 0, 3.82 s.
- Integrated `make check`: exit 0, 6.02 s.
- Printed axiom lists for root tracking, root-attached existence, both
  cardinality equalities, positivity equivalence, prime-support reductions,
  and `target_iff_eq_pow` contain only `propext`, `Classical.choice`,
  `Quot.sound`.
- No `sorry`, custom axiom, or `native_decide` was introduced.

## Boundary of the result

This is completed root-side mathematics, not a proof of `hPrim ≤ nCount` or of
`hPrim ≤ 2^(ω(n)-1)` on bad integers. `target_iff_eq_pow` correctly identifies
the latter upper bound with equality to the genus lower bound, but that is a
reduction, not a solution. Legendre existence, the local Hensel count if needed,
and the reduced-form/Gauss or genus completion remain open.

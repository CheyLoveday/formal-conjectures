# Two-square witness reduction: review receipt

Origin: `.ultramath/smx1s9efi/m5/TwoSquareReduction.lean`; integrated as
`A343099/TwoSquareWitness.lean`.

For `n % 8 = 3`, `A343099TwoSquare.witnessExists_iff_twoSqData` proves an exact
existence equivalence using
`X²+(s+t)²+(s-t)² = X²+2s²+2t²`. Forward, take `s=(y+z)/2`,
`t=(z-y)/2` from a witness. Backward, positive odd `X` and `0<t<s` with
`X∉{s-t,s+t}` give three distinct odd squares; `n%4=3` and odd `X` force
`s±t` odd automatically, so the required ordering/parity obligations follow.
The separately proved `witnessExists_iff_distinct` removes oddness and ordering
from the goal at this residue class.

The finite kernel proofs `not_two_sq_77` and `not_two_sq_57` refute the naive
choices `X=|B|` at form `(3,1,13)` and `X=A` at `(5,1,7)`. They are compatible
with the reduction being true: fixed choices of `X` simply do not always work.

The originating modules compiled in 6.47 s. Integrated `make check` passed in
2.16 s; all new axiom lists contain only `propext`, `Classical.choice`, and
`Quot.sound` (log `.scratch/two-square-check.log`).

No existence of two-square data, Gauss identity, repeated-representation
count bound, or `InteriorRepWitness` itself is proved by this module.
`InteriorCountingGlue.lean` only repackages the existing target equivalences
and was not counted as a new deep result.

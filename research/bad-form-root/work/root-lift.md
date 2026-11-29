# General root-lifting theorem: review and build receipt

Integrated module: `A343099/RootLift.lean`; origin: `.ultramath/smx1onimc/m2/S2.lean`.

## Exact statements

For positive `n`, if integers `r,m` satisfy `r^2+2=n*m`, then
`A343099Red.root_form_reduces` gives a determinant-one integral substitution
reducing `(n,2r,m)` to `(1,0,2)` and witnesses `n=M.s^2+2*M.r^2`.

For `n % 8 = 3` and the same root equation,
`A343099Red.exists_coprime_solution` gives positive naturals `a,b` with
`Nat.Coprime a b` and `2*a^2+b^2=n`.

## Independent reading

`(2r)^2-4nm=-8`. Positive-definiteness and the repository's determinant-one
reduction theorem bound the reduced form by `3a^2 ≤ 8`, `|b| ≤ a`; its
discriminant then forces `(1,0,2)`. The inverse-substitution identity `q_back`
represents `n` by the first matrix column. Determinant one divides the gcd of
those matrix entries, so they are coprime. One coordinate cannot vanish because
`n` is odd; the other cannot vanish because `n % 8 = 3` is not an odd square.
Taking absolute values gives the stated positive solution.

The theorem therefore supplies pointwise root lifting, not a cardinality
bijection. It assumes neither `Bad`, a classification, nor `OneSidedGauss`.

## Checks

- Direct compile of the originating file: exit 0, 2.59 s.
- Separate `#print axioms` audit: exit 0; both root-lifting declarations use
  exactly `propext`, `Classical.choice`, `Quot.sound`.
- After integration, `make check`: exit 0, 4.61 s. The same axiom results occur
  in the full audit. Output: `.scratch/root-lift-make-check.log`.
- Source scan: no `sorry`, `native_decide`, or custom axiom was introduced.

## Remaining gaps

The concrete `RootPair` encoding still needs a cardinality transfer from this
pointwise statement if an exact root-class count is wanted. Supplying a root
from `Bad` by representation existence is a separate input. Most importantly,
the general bad-case upper bound on `hPrim` (equivalently the bad-only
one-sided Gauss inequality) is untouched, so the original goal remains open.

## Follow-up: exact cardinality now proved

`A343099/RootCardinality.lean` strengthens this result with root attachment
modulo `n` and proves the exact canonical root-pair cardinality. See
`root-cardinality.md`. The original bare existence theorem is unchanged; the
new determinant-congruence proof supplies the missing linkage. No `hPrim`
upper bound follows from this root-side completion alone.

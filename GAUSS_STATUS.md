# Gauss correspondence: checked components and remaining steps

## A proved obstruction to the proposed reverse-coverage route

`A343099/BasisChange.lean` verifies the transposed basis-change law, the proper
class associated to a representation, and a concrete counterexample. For
$v=(1,1,7)$ of norm $51$, every normalized complementary pair is properly
equivalent to $(1,1,13)$. The distinct reduced representative $(3,3,5)$ cannot
be obtained. The independent scanner reproduces the analogous $n=35$ failure:
all $48$ primitive representations land on $(3,1,3)$, missing $(1,1,9)$, even
though $r_3^{\mathrm{prim}}(35)=48=24\cdot2$ in that case as well. At $n=59$, all three
forms are hit. The $n=35/51$ examples use kernel-verified algebraic identities
for the explicit counterexamples and independently rerun exhaustive numerical
scans for the wider numerical picture.

Consequently, the naive reverse-embedding argument in this route is **false**:
it is not true in general that every reduced primitive class is hit by the
normalized-pair map. This does not contradict the arithmetic identity checked
at these examples, and it is not a disproof of `OneSidedGauss` or of a
representation-count/class-number relation. It disproves only the proposed
simple construction of a global bijection from these normalized pairs. Any
future attempt must use a different argument rather than merely adding more
finite cases of the same embedding.

`A343099/CompletionCriterion.lean` separately proves the exact criterion for
`a=1`: when $n=X^2+2Y^2$, the pair $u=(1,1,0)$, $w=(m,b-m,Y)$, $2m=X+b$
produces the required halved form $(1,b,c)$, and $35$ admits no such $X,Y$.
Its original submission omitted two norm proofs and did not compile; these were
repaired and re-elaborated successfully. `BasisChange` itself compiled
unchanged.


## Normalized orthogonal complement — proved

`A343099/GaussComplementBasis.lean` proves, for every primitive integer vector
$v$, an explicit Bézout construction of $u,w$ with $u\cdot v=w\cdot v=0$ and
$u\times w=v$. The exact-span theorem shows that these vectors generate the
full lattice $v^\perp\cap\mathbb Z^3$, not a proper sublattice. The minor-index and
Cauchy–Binet arguments establish the same result for any pair with that cross
product. For $n\equiv3\pmod8$, the induced halved coefficients
$(|u|^2/2,u\cdot w,|w|^2/2)$ are integral, positive, and have discriminant $-n$.
The project’s earlier ambiguity between $-n$ and $-4n$ is therefore resolved
for this normalized construction.

## Reduced-form existence and box completeness — proved

`A343099/Reduction.lean` implements pullback by integral $2\times2$ matrices,
including multiplicativity, discriminant scaling, shear bounds, and terminating
rotation/shear descent on the leading coefficient. It proves every
positive-definite form has a determinant-one-equivalent reduced form satisfying
the boundary convention. `A343099/ReductionBridge.lean` proves that every such
reduced primitive form of discriminant $-n$, $n>0$, belongs to the concrete
finite `reducedPrimFormTriples n`. The box in `hPrim` is consequently not an
additional size restriction.

## What remains open

* Primitivity of the halved complementary coefficients is still outstanding.
  `A343099/Content.lean` now proves content invariance under determinant-$\pm1$
  substitutions, and `A343099/Field3.lean` supplies the no-isotropic-plane
  lemma. `A343099/HalvedContent.lean` now completes the modular-prime
  instantiation and proves the halved coefficients have content one.
  `A343099/HalvedReduced.lean` consequently produces a normalized complement
  basis and a determinant-one reduction whose halved form belongs to
  `reducedPrimFormTriples n`. This is a concrete membership result, not yet the
  global bijection.
* Unrestricted reduced uniqueness and exact representativeness are now proved
  in `A343099/Uniqueness.lean`. The corollaries `existsUnique_reduced_of_normalized_pair`
  and `same_reduced_of_cyc` are also proved in `A343099/BasisChange.lean`. In particular, `fst_le_q` shows a reduced
  positive leading coefficient is the minimum, `fst_eq_of_pos` removes the
  leading-coefficient assumption, and `eq_of_mem_reducedPrimFormTriples`
  proves two members related by a determinant-one change of variables are equal.
  The earlier restricted `ReducedUnique` proposition and its negative-discriminant
  caveats are therefore no longer the remaining gap.
* The induced map from the already-proved 24-element representation families
  to reduced primitive form classes: its basis-change invariance, proper
  equivalence, coverage, and injectivity still have to be supplied. The mere
  existence of one normalized basis does not construct a global bijection.

The 24-element orbit proof, the repeated-coordinate identity, boundary lower
bound, root-pair count, and strict-interior form were already completed
separately. The present lattice and reduction results are additional algebraic
components, not a completed `OneSidedGauss` proof.

The analytic assumptions remain independent: the conditional Tatuzawa
application requires its pointwise theorem, the `hPrim` class-number formula,
and a near-one zero-free region. See `ANALYTIC_STATUS.md`.

Latest integration check: `make check` passed in 8.05 s; the new main
existence/basis declarations use only the standard foundational axioms.

## Finite bad-list count, proved separately

`A343099/ExceptionCounts.lean` proves the bounds $3a^2\le n$ and $3c\le n$ for
a reduced form of discriminant $-n$, making the original $[1,n]^2\times[-n,n]$
box redundant. It reduces `hPrim n`, for $n\le627$, to 406 candidate pairs and
`nCount n` to $17\cdot25$ candidate pairs. Ordinary kernel `decide` then proves
`hPrim n = nCount n` at all 13 listed exceptions, with values
$1,1,1,1,2,1,2,2,1,2,2,4$ above $n=3$.

This verifies the finite case only. Deriving the general bad-case identity from
it still needs the unresolved classification `Bad n → n ∈ exceptions`; taking
that implication as a hypothesis is not a solution to the bad-form/root goal.
The Halter–Koch classification likewise does not close this gap: its Corollary
1(c) explicitly leaves a possible exceptional `? ≥ 5·10^10`, whose existence is
not asserted. The Gauss/form-correspondence and analytic inputs remain open.

## Root lifting, proved separately

`A343099/RootLift.lean` supplies a general elementary ingredient independent of
`Bad`. If $n\equiv3\pmod8$ and $r^2+2=nm$, reduction theory sends $(n,2r,m)$ by
a determinant-one substitution to the unique reduced form $(1,0,2)$ of
discriminant $-8$. Evaluating the inverse substitution gives
$n=M.s^2+2M.r^2$. Determinant one makes the coordinates coprime; oddness and the
impossibility of $n$ being an odd square force both to be nonzero. Hence there
are positive coprime $a,b$ with $2a^2+b^2=n$.

The follow-up `A343099/RootCardinality.lean` proves that the reduction matrix
satisfies $M.s\equiv\pm rM.r\pmod n$, so the representation really recovers the
input root. Consequently `nCount` equals the canonical root-pair cardinality,
and twice `nCount` equals the full root cardinality. The same module derives
prime support from an explicitly assumed Legendre three-square existence
theorem, without `OneSidedGauss`. The resulting full check passed in 6.02 s
with only the standard foundational axioms.

These results still do **not** show that `Bad` supplies roots without the
Legendre input, nor prove $h(-n)\le2^{\omega(n)-1}$. The missing comparison
from reduced forms to `nCount` (or a direct boundary/genus proof) remains a
separate obligation; the general bad-form/root identity and universal upper
bound are still open.

The final `smx1onimc` run ended after two accepted partial ingredients (the
genus decomposition and this root-lifting theorem). Its finite-range route was
rejected as a solution of the unbounded goal. No report supplies the general
identity or the final unconditional A343099 theorem.

## Exact boundary/interior count

The general counting layer was subsequently completed in
`A343099/AmbiguousForms.lean`, `FactorPairCount.lean`, and
`InteriorCount.lean`. Every ambiguous reduced primitive form is now recovered
from a coprime factor pair, the boundary cardinality is exactly
$2^{\omega(n)-1}$, and
$h(n)=2^{\omega(n)-1}+i(n)$, where $i(n)$ counts strictly interior forms.
`Final.target_iff_no_interior` proves that the universal bad upper bound is
equivalent to vanishing interior counts for all bad $n>3$.

This reduces the direct research problem to constructing three pairwise
distinct positive odd squares from one strictly interior reduced form. It
does not prove that construction or the Gauss selection. Integrated
`make check` passed in 9.63 s with only the standard foundational axioms.

Finally, `A343099/InteriorReduction.lean` packages the still-open construction
as `BadUpper.InteriorRepWitness` and proves that this proposition implies the
universal bad upper bound. This is the final exact reduction, not a completed
universal theorem. `make check` passed again in 4.29 s.

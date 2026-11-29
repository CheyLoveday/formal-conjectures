# A343099 via an effective lower bound for the Jacobi series

The target is the unbounded equivalence in the [paper proof](PAPER_PROOF.md).
The native Lean derivation reduces it to structural information about bad
squarefree cores and a bound on the actual Jacobi series.

## Arithmetic contradiction

Assume that a bad squarefree core $d$ is at least $10^8$. Put
$m=\max(\omega(d)-6,0)$ and $y=(d/10^8)^{1/6}$. Prime support and the
upper form count give $10^8 8^m\le d$ and $h(d)\le32\cdot2^m$. These
imply $y\ge1$ and $h(d)\le32y^2$. From $\log 10<3$ and
$\log y\le y-1$ we get $\log d+16\le40y$. The two bounds on the same
real Jacobi value are

$$
\frac{1}{2(\log d+16)}\le L_d(1),\qquad
L_d(1)\sqrt{d}\le \frac{18}{5}h(d).
$$

Consequently $10000y^3\le (36/5)h(d)(\log d+16)\le9216y^3$,
a contradiction. This gives the same cutoff consumed by H3.
[A343099.PintzCutoff.lt_cutoff](odproof-handoff/candidate/PintzCutoff.lean)

## Exact Lean suppliers

- **Structure.** The seed starts from Legendre's theorem and yields
  $d=2a^2+b^2$ with $a,b$ odd and coprime. A prime dividing $d$ then
  sees $-2$ as a square. The remaining transport proof needs the norm-$p$
  eigenline lift, integral transport, the nonzero coefficient of the
  centralizer relation, and the implication that every reduced form lies
  on the boundary. The boundary count then supplies the required upper
  bound.
  [Seed and prime support](odproof-handoff/candidate/PrimeTransportSeed.lean)
  · [Boundary count](odproof-handoff/candidate/TransportBoundaryCount.lean)
  · [Transport derivation](source/prime-transport/PROOF.md)
- **Density.** The new consumer only requires
  $\sum_{n\le d^4}\sum_{m\mid n}\chi_d(m)\le\lvert\operatorname{roots}(d,d^4)\rvert$.
  The existing hyperbola estimate and the roster bound convert this
  one-sided inequality into the required density bound. The missing proof
  starts by applying the verified prime-power lift to both initial split
  residues of the actual polynomial. Combine those local counts with
  the ramified and 2-adic cases, CRT, and the sum over square divisors.
  [Prime-power lift](odproof-handoff/candidate/PrimePowerRoots.lean)
  · [A343099.PintzCutoff.density_of_root_lower](odproof-handoff/candidate/PintzJoin.lean)
- **Lower bound.** Instantiate the abstract Pintz estimate with
  $a(n)=\chi_d(n)$, $M=d$, and the ordered Jacobi value $L_d$. The
  coefficient assumptions concern the Dirichlet convolution $1*\chi_d$,
  which is nonnegative everywhere and at least one on positive squares.
  For the sign, quadratic reciprocity identifies the donor's odd
  coefficients with ours. Because $\chi_d(2)=-1$, their ordered value is
  $(1+2^{-s})L_d(s)$ for $s>0$. This positive factor transfers sign on
  $[19/20,1)$. A sign claim about a single nonzero value would supply
  neither the interval hypothesis nor the required sign.
  [Jacobi series bridge](odproof-handoff/candidate/JacobiOddSeries.lean)
  · [Pintz inputs](odproof-handoff/candidate/PintzInputs.lean)
  · [Donor lower bound](https://github.com/LW56e2/Idoneal-Completeness/blob/1d34517dcd0bf8c63b3def11d71023dd7de84953/Idoneal/Pintz.lean#L553)
- **Assembly.** `A343099.PintzCutoff.target_from_pintz` has the literal
  final conclusion. Its four supplier arguments are the structural
  obstructions, the upper form count, the lower root-roster bound, and
  the lower bound for the real Jacobi value. The final `A343099.solution`
  requires proofs of all four.
  [Conditional assembly](odproof-handoff/candidate/PintzJoin.lean)

## Hosted verification

odProof replayed the scalar contradiction and the conditional theorem's
literal conclusion. It compared their types to the separate witnesses
and found only `Classical.choice`, `Quot.sound`, and `propext` among
their transitive axioms. The primitive seed and prime-support statements
also passed exact type and axiom checks. The supplier run compiled the
coefficient inequalities, odd-series transfer, conditional Pintz input
assembly, boundary count, and the prime-power lift on Lean 4.35.0. The
final supplier replay passed all eight checks and confirmed VM shutdown.
[Focused results and source hashes](evidence/pintz/hosted-checks.json)

## External proof integration

The lower-bound repository pins Lean 4.34.1. Its source establishes a
generic version of the needed estimate, and the odd-series bridge uses
its exact coefficient convention. The repository identifies licences
for its vendored dependencies and copied definitions. The project
sources carrying the Pintz estimate have no explicit reuse licence in
the inspected revision. The new consumer states and applies the
mathematical interface. To discharge it, obtain a licensed compatible
supplier or write a new proof of the bound from the mathematical
argument. [Donor provenance](https://github.com/LW56e2/Idoneal-Completeness/blob/1d34517dcd0bf8c63b3def11d71023dd7de84953/README.md#provenance-and-licences)

The linked $7/8$ theorem is an existing proof on its native lock. A
static import traversal from the public theorem reached 2,924 OAI
modules and 25,009,201 source bytes. The closure imports modules
from `PrimeNumberTheoremAnd` and `RellichKondrachov` as well as
Mathlib and Lean. The native donor pins Lean 4.34.1 and the
A343099 runner selects Lean 4.35.0. This needs a compatible hosted
dependency environment, followed by a type and transitive axiom
check of the actual application.
[Import inventory](evidence/pintz/zero-free-inventory.json) · [OpenAI nonvanishing source](https://github.com/openai/math/blob/fd4aeeb2ee4fc729c18d98444fed42fd0529eeeb/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean)
· [Native runbook](odproof-handoff/RUNBOOK.md)

Repository placement follows the [2 October erdos-code owner direction](../../../plans/source-observations/OWNER_DIRECTION_2026-10-02_ERDOS_CODE_ONLY.md).

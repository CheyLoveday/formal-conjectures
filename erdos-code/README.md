# Robert Israel’s three-distinct-odd-squares conjecture

This branch gathers the MathCode and erdos-code work on the classification
conjecture recorded in the comments of OEIS A343099. Both projects formalize
the same target. For each natural number congruent to $3$ modulo $8$, a sum
of three distinct positive odd squares exists exactly outside the same set of
thirteen exceptions. The representation uses increasing natural indices of odd
squares. Both final statements use the same finset of exceptions. MathCode also
uses a list in its internal reduction. [OEIS source](https://oeis.org/A343099)

| Start here | Material |
| --- | --- |
| Paper | [Deduction using quadratic orders and nonvanishing](docs/research/2026-11-29-a343099-completion/PAPER_PROOF.md) and [finite readback](docs/research/2026-11-29-a343099-completion/evidence/pintz/paper-finite-readback.json) |
| MathCode | [Project overview](../README.md#status), [Gauss status](../GAUSS_STATUS.md), and [analytic status](../ANALYTIC_STATUS.md) |
| erdos-code | [Pintz route and remaining inputs](docs/research/2026-11-29-a343099-completion/PINTZ_CUTOFF.md), [native Lean package](docs/research/2026-11-29-a343099-completion/odproof-handoff/candidate/lakefile.toml), and [hosted verification summary](docs/research/2026-11-29-a343099-completion/evidence/pintz/hosted-checks.json) |
| Earlier erdos-code work | [H2 reconstruction](docs/research/2026-11-29-a343099-h2/README.md) and [H3 certificate and real-Abel bridge](docs/research/2026-11-29-a343099-h3/README.md) |

## Where the proofs meet

- **Final statement.** Match `A343099.Representable` to the literal predicate
  in the erdos-code `A343099.Target`. MathCode already proves equivalence
  between membership in its internal list and its final finset. Compare the
  types in separate Lean projects first because the packages share declaration
  and module names. [MathCode statement and bridges](../A343099/Oma.lean) ·
  [erdos-code target](docs/research/2026-11-29-a343099-completion/odproof-handoff/candidate/A343099/Target.lean)
- **Finite classification.** Both routes can consume the cutoff `d < 10^8`
  for bad squarefree cores and the structural prime obstructions. Use the
  selected project's checked sieve with its own predicates. MathCode includes
  the chunked certificate. The earlier erdos-code certificate weakens the
  squarefreeness guard to $9\nmid d$.
  [MathCode finite assembly](../A343099/Assembly.lean) ·
  [erdos-code certificate](docs/research/2026-11-29-a343099-h3/lean/A343099/H3Certificate.lean)
- **Structural input.** MathCode's two-premise reduction uses `OneSidedGauss`.
  The erdos-code Pintz route uses a primitive $d=2a^2+b^2$ seed and a boundary
  form count. Its norm-$p$ transport must still show that bad cores have only
  boundary forms. Before reusing an interior-form or counting result, match the
  form predicates and the squarefree and small-discriminant hypotheses.
  [MathCode conditional assembly](../A343099/Interior.lean) ·
  [erdos-code transport](docs/research/2026-11-29-a343099-completion/source/prime-transport/PROOF.md)
- **Local roots and density.** MathCode counts roots of $x^2=-2$ for repeated
  coordinates. Its prime-power and Chinese remainder arguments are useful
  references for the erdos-code count of roots of $r^2+r+(d+1)/4$ at each
  primitive norm. The latter needs its own split, ramified and $2$-adic local
  counts and their sum over square divisors to prove `RootLower`.
  [MathCode root count](../A343099/RootPair.lean) ·
  [erdos-code root roster](docs/research/2026-11-29-a343099-completion/odproof-handoff/candidate/RootDensity.lean) ·
  [Pintz consumer](docs/research/2026-11-29-a343099-completion/odproof-handoff/candidate/PintzJoin.lean)
- **Effective cutoff.** MathCode retains a class-number comparison or reduced-form
  lower bound. The Pintz route uses an effective lower bound for the actual
  Jacobi series value and a separate density upper bound to reach the common
  cutoff. It still needs a compatible, licensed Pintz supplier and a source-bound
  real-interval sign transfer. The real-Abel alternative retains the sign at
  $31/32$ and its analytical bridge. [MathCode analytic status](../ANALYTIC_STATUS.md) ·
  [Pintz proof map](docs/research/2026-11-29-a343099-completion/PINTZ_CUTOFF.md) ·
  [real-Abel source](docs/research/2026-11-29-a343099-h3/lean/A343099/RealAbelBridge.lean)

The unconditional Lean theorem remains open. The hosted records cover the
specific declarations and inputs listed there. This import compared the
statement and source bytes and did not run Lean. The erdos-code native package
pins Lean 4.35.0 and Mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679`. Its
recorded checks use hosted odProof. [Runbook](docs/research/2026-11-29-a343099-completion/odproof-handoff/RUNBOOK.md)

## Source record

The imported files are byte-identical to the selected paths in erdos-code
commit `f8e009ca111596f3fa6a61bbb241306d1d265b79` and are listed in the source manifest.
The MathCode baseline is `8224b3bdcd9b9732f3f8a1a3b195deb3b11ed257`. Historical notes may refer to private
intake records and older execution states at the source revision. Consult this
index and the linked status records for the scope of the work in this branch.
[Source snapshot](https://github.com/CheyLoveday/erdos-code/tree/f8e009ca111596f3fa6a61bbb241306d1d265b79) ·
[Source checksums](SOURCE_SHA256SUMS)

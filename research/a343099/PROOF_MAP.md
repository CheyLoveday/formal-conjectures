# A343099 — Lamport-Plus proof map after the Open Math scope correction

The later [prime-mass proof](../../verification/prime-mass/README.md) establishes
the unconditional registered target using the native transport and a different
cutoff argument. This map records the earlier reduction and its scoped open
obligations. The [prime-mass derivation](PRIME_MASS_SECOND_PASS_2026-12-01.md)
records the new route and its external proof suppliers.

## 0. Scope, status words, and revisions

This is the current dependency map, superseding the target and route summaries in
`CONTEXT_CHECKPOINT.md`, `GAPS.md`, `closure-routes.md`, and the chronological
`workstreams/STATUS.md` wherever they disagree.

**Registered target:** `OMA.S_oeis_a343099.main` from
[`lefttosolve2/open-math-agents/statements/oeis-a343099.lean`](https://github.com/lefttosolve2/open-math-agents/blob/67bdb5b869f286a4459acd597ccc87ab04a6f6de/statements/oeis-a343099.lean),
at `67bdb5b869f286a4459acd597ccc87ab04a6f6de` (local candidate comment
identifies statement blob `6dfed3675af86c6d6841a2676fbc66831d2e4665`). The
actual upstream source was fetched and read. The current source has the same
text, but the placeholder `by sorry` in the statement file is **not** a proof
supplier.

The frozen type is

```lean
∀ n : ℕ, n % 8 = 3 →
  (OMA.S_oeis_a343099.IsSumThreeDistinctOddSquares n ↔
    n ∉ OMA.S_oeis_a343099.exceptions)
```

with exactly

```lean
IsSumThreeDistinctOddSquares n :=
  ∃ a b c : ℕ, a < b ∧ b < c ∧
    n = (2*a+1)^2 + (2*b+1)^2 + (2*c+1)^2
exceptions := {3,11,19,27,43,51,67,99,123,163,187,267,627}
```

The `A343099.Target`/`A343099.RegisteredSpec.MainType` local reproductions
preserve this predicate and order of quantifiers. Their proof
`target_matches_registration = rfl` is a comparison **between local copies**,
not an import/replay of OMA `main`. Likewise, a proof of local `Target` is not
by itself an OMA admission receipt.

**Research objective shifted:** this is independent mathematics and reusable
extraction, not a race to recreate the registry's first proof. Conditional
interfaces are evidence about dependency and useful APIs only. They never
close the remaining mathematical obligation.

**Local baseline:** `845abc8887c59bc81e59d1f8143d8230c1092f5c` on
`codex/a343099-completion`, plus the subsequently verified `PointClosure` wrapper
and the moving-point attack outline recorded in `research/a343099-point-sign/`.
The scope-map base was `996c6a00…`; the earlier map-review base was `8752a458…`. Major source points: `PT5QuaternionTarget@717889d372dcbdd2fa5264554a20467fa6ba3214`,
`PintzCore`/`PintzExport`/`SubOneContinuation@7aa1fe8aec5cba2da7f7eebad0ac4eebcc2366ad`,
root equality `Main@d8fb6f789f98bb96e045c5ea555110fd148aae25`.
Lean `4.35.0`, commit `eb6cafb7290e8bd5f2937522d8d804f58f02bafc`;
Mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679`. Only the three
foundational axioms `propext`, `Classical.choice`, `Quot.sound` are accepted;
no `sorry`, custom axiom or `native_decide` as proof of an obligation.

**Status vocabulary:**
- **BANKED** — locally compiled/replayed term at a named source path, with a
  standard foundational-axiom audit. It may be a conditional interface.
- **EXTERNAL-SOURCE** — exact source inspected at an immutable revision; its
  acceptance/merge is recorded separately and it is not a local replay.
- **OPEN** — mathematical supplier absent locally. A name-only declaration of
  its proposition is not proof.
- **CONTROL** — an adverse test, weak interface or semantic comparison, useful
  for soundness but not a supplier.

### Declaration-inventory coverage

`DECLARATIONS.json` indexes **358 files and 3,118 declaration sites**: 390 in
the native candidate, 1,268 in the main `A343099` tree, and 1,460 in
`verification` (including `verification/prime-mass/`). `MODULES.tsv` records
each file's SHA-256. `inventory.py`
regenerates this index. The lanes are deliberately separate; source names are
not merged when their text coincides. This is a declaration index, not an
elaboration certificate. The target-facing exports and obligations are read
semantically below. Historical snapshots outside the canonical candidate,
`.scratch`, swarm workspaces and downloaded upstream copies are not counted as
current local proofs.

## 1. Naming collisions and target correspondence — **⟨1⟩**

**⟨2⟩1 — Registry namespace is not Formal Conjectures namespace.** The
registered declaration is `OMA.S_oeis_a343099.main`. The historical attachment
to `OeisA343099.israel_three_odd_squares_conjecture`
from `CheyLoveday/formal-conjectures@89664b0555f0eaeca45611bed2d2f78c454211fa`
has the same mathematical proposition but is another declaration in another
repository/toolchain history. Older reports calling that the exact namespace
of the OMA registration are corrected here. The connected repository's current
`main` is unrelated in history to the research branch; it does not supply a
new A343099 declaration or proof.

**⟨2⟩2 — The critical `.R1` collision.** Current upstream
`reductions/oeis-a343099.R1.lean` has

```lean
H1 := ∀ n, n % 16 = 3  → n ∉ exceptions → IsSumThreeDistinctOddSquares n
H2 := ∀ n, n % 16 = 11 → n ∉ exceptions → IsSumThreeDistinctOddSquares n
```

The local native `A343099/IssueReduction.lean` instead reuses the exact same
qualified namespace for its **older four-obligation reduction**: structural
`H1`, cutoff `H2`, bounded core `H3`, multiplier `H4`. These are not the same
`H1` or `H2`. Do not import both copies as interchangeable modules, do not
promote the merged upstream H1/H2 to structural or cutoff suppliers, and do
not use the old local definitions to interpret upstream H1/H2.

**⟨2⟩3 — Other collisions retained deliberately.** Main `A343099.Bad` uses
`A343099.Representable`; native `A343099.Bad` uses the OMA predicate directly.
They cannot be merged by import because their names coincide. `Candidate.r3`
counts signed ordered integer triples, whereas `A343099.r3prim` counts
primitive triples; only a squarefree bridge may identify them. Native
`chi d n = jacobiSym n d`, with Mathlib's non-Kronecker even-denominator caveat,
must not be exchanged for `LandauCoeffs.jacobiAF d n = jacobiSym d n`.
`WallRel` and `TransportRel` must not be conflated with source `WallAt` having
the stronger `q ∤ k` condition.

**⟨2⟩4 — Source duplication versus imported substance.** Two upstream
existence files both define `OMA.solution`, for different H1/H2 type goals;
they are alternative problem submission modules, not a valid pair of ordinary
imports sharing that name. They must be qualified/replayed separately.
`A343099.StatementAudit.target_matches_registration` compares local types,
not the two `OMA.solution` modules or an OMA verifier's admission state.

## 2. Externally merged proof sources — **⟨1⟩**

The following are **EXTERNAL-SOURCE**, not locally banked proofs. Reading these
files establishes no automatic authority to use upstream `OMA.solution` as a
closed local theorem; the separate source adapter and replay criteria govern
all subsequent work.

| source and immutable revision | exact mathematical item | status/use |
|---|---|---|
| `reductions/oeis-a343099.R1.lean` (#67671, merged `2026-11-29T09:51:00Z`, merge `c05d407be337b597a5ee90140cf06975971e7d2d`) | finite negative direction plus `H1 → H2 → type_of% @OMA.S_oeis_a343099.main`, with the mod-16 formulas above | source read; upstream registry reduction, not local H1/H2 |
| `proofs/oeis-a343099.R1.H1.lean` at `3c0572826088cfcf51f014fc5447dc205f229367` (#84653, `2026-11-29T16:39:58Z`) | `OMA.solution : OMA.R_oeis_a343099_R1.H1` | exact ending inspected; no local replay or clean axiom receipt here |
| `proofs/oeis-a343099.R1.H2.lean` at `61e7810eb74e531cb1e3de722da85b93f8d91b59` (#84668, `2026-11-29T16:40:22Z`) | `OMA.solution : OMA.R_oeis_a343099_R1.H2` | exact ending inspected; no local replay or clean axiom receipt here |
| `proofs/oeis-a004432.lean`, current path revision `f819bc658afbbdf8af8329decacc6335d1f13c9d` | `A004432Neighbors.primitive_norm_equation_of_bad_split`; Shallit's classification and the merged cofactor/transport argument | source inspected; only the bounded adapter may be attempted first, not a giant donor rebuild |

The two existence solutions reduce the 38 nonzero-square exceptional forms
to the 13 congruent odd-square exceptions, using Legendre's three-square
existence theorem and squares modulo eight. PR bodies state `tools/check.sh`
accepted them. That is externally reported verification, not evidence
substituting for local replay. Current Open Math `main` was observed at
`5fd8ba84dcd39deef106e3135f3d39f439cc561b` on 2026-11-30T00:32:29Z;
its HEAD concerns another task, not a frozen A343099 revision. References in
this map therefore use immutable paths above.

**Local related independent supplier.** The candidate's
`LegendreThreeSquares.lean` (first introduced locally at
`1a37fb2deac6328045eb943244f43185d40269b0`) has the independently replayed
`ThreeSquares.sum_three_squares_iff` and `sum_three_squares_nat_iff`.
Its source comment identifies the earlier public Legendre proof at commit
`ccba1781ee74fa51208fa0d3e0b99e8f82dffd6f`, blob
`3b95b082cbac580906725254b5d6bb800a6d1109`, Apache-2.0. Use this local result
instead of treating Legendre existence as a new analytic obligation.

**Exact Shallit premises now inspected.** For positive `n`, `¬4 ∣ n`, a sum of
three squares, no sum of three distinct nonzero squares, prime `p>2`, nonzero
`t : ZMod p` with `t²+n=0`, the theorem supplies integers `k,b` with
`(k:ZMod p) ≠ 0` and a disjunction

$$k^2n+b^2=p^2\ \lor\ k^2n+b^2=2p^2\ \lor\ k^2n+b^2=4p^2.$$

Local `WallEq.WallZ`/`PT5WallAdapter.WallEquation` demands exactly the same
witnesses for every split prime and nonzero root, with $q \nmid k$ plus no
fourth divisor c. Thus the outstanding wall issue is a **bounded source
adapter**, including nonzero-root/ZMod and local bad/sum-three-squares
translations (especially the nonzero-square versus positive-odd-square
predicate). Merged status alone supplies no such adapter. The independent
quaternion assembly below requires none of it.

## 3. Locally established suppliers — **⟨1⟩**

The source path is always part of the identity. All the following have prior
coordinator replay and standard-axiom receipts. The subsequent expanded
native/main replay completed exit 0 in **9:29.24 seconds**, producing **813**
reports restricted to the three permitted foundational axioms. Its consolidated
scan found no nonstandard axiom, `sorryAx`, `ofReduceBool`, `native_decide`,
Lean error or failed module; see `research/a343099-point-sign/checks/`.
That does not manufacture proof of `LOneLower`.

**⟨2⟩1 — Common finite/arithmetical reduction: BANKED.**

* `StatementAudit.h3_matches_reduction` and `h4_matches_reduction` supply
  the local finite-core and multiplier obligations. The documented assembly
  contains finite classification/lifting and the negative exception checks.
* `A343099.RootConsumerCheck.rootLower` in
  `verification/root-equality/RootLowerBridge.lean` proves native
  `PintzCutoff.RootLower` from
  `A343099.Recover.roots_card_eq_partialCoeff`. The latter covers all
  squarefree `d ≡ 3 (mod 8)` and arbitrary `X`, including the actual square
  divisor index and CRT/ramified prime-power accounting. It is not a guessed
  equality from the archive.
* `PT5` arithmetic, wall adapters and `WallCore/PT5/FactorPair/Sharp` are
  checked arithmetic under their explicit premises. `PT5NativeUpper` makes
  these available as native upper-count/obstruction arguments. No wall source
  appears inside them by supposition-free compilation alone.

**⟨2⟩2 — Independent quaternion structure: BANKED, with its actual domain.**

* `PrimeTransportSeed.support_of_bad` gives prime support from the seed.
* `PT21`/`PT22` supply finite-field eigenspace and boxed nonzero representative;
  `QuatAPI`, `PureNormForm` and the corrected non-pure layer supply the basic
  norm/parity mathematics. The failed pure-normalization draft is not banked.
* `PT2Lift.exists_norm_p_eigen` in `PT2Normalize.lean` supplies the normalized
  integral norm-$p$ eigenline representative; `Transport` supplies PT3;
  `PT4NonzeroCentralizer.pt4_relation_ne` supplies the nonzero centralizer
  coefficient and hence the nonzero-$k$ norm equation.
* `QuaternionTarget.transport_at_root`, `transportInt_of_squarefree_bad`,
  `upperCount_of_squarefree_bad` and
  `squarefreeObstructions_of_squarefree_bad` prove the native squarefree-bad
  structural suppliers with no premises beyond their declared arguments.
  No wall or OneSidedGauss premise is used.

**⟨2⟩3 — Quadratic-character/L-series infrastructure: BANKED.**

* `RealAbelSign.odd_ordered_limit` gives odd-support ordered convergence to
  $(1+2^{-s})\operatorname{Lreal}d(s)$; `Lreal_pos_one` and
  `Lreal_pos_of_one_le` give positivity at/above one.
* `SubOneContinuation.Lreal_eq_LFunction_re_of_pos` identifies native real
  Abel values with the real part of the continued `LFunction` for `s>0`.
  This is an identity, not a sign or zero-free theorem.
* `ZeroSymmetry.Lreal_zero_iff_one_sub`, now preserved in
  `verification/analytic/ZeroSymmetry.lean`, proves zero reflection on $(0,1)$
  using the primitive quadratic companion and the functional equation. It
  does not prove positivity or reflect an arbitrary nonnegative value.
* `PintzBound.generalPintzLower` in `PintzExport.lean`, implemented in
  `PintzCore.lean`, independently proves the original six-hypothesis
  `GeneralPintzLower`. The old unlicensed replay is not a supplier here.
* `ClassicalWindow`/`ExceptionalZero` preserve the checked shrinking-window
  controls. The latter's result requires both the odd interval sign and a
  separate sign-change/simplicity premise. It is not a proof of either.
* `OddIntervalAudit`, `OddSignInterface`, `OddIntervalPartialSums`,
  `IntervalSign`, `Controls` are useful semantic/adverse controls about exact
  character conventions, endpoints, zero multiplicity and finite Abel bounds.
  They are not new mathematical proofs of interval nonnegativity.

**⟨2⟩4 — Main Gauss/finite foundations: BANKED only on their real domains.**

* Primitive-existence and sign/cyclic 24-orbit lemmas, boundary lower bound,
  repeated-coordinate count, exact root-pair cardinality, finite candidate
  certificates at the 12 exceptions above three, and the finite kernel sieve
  are present in `A343099/` and `verification/main/`.
* `MinimalBadInterface.lean` and `SquarefreeBadCase.lean` reduce the minimal
  bad-case count to `BadBoundaryUpper ↔ no strictly interior reduced forms`.
  Such equivalences do not prove the count, Gauss, primitive existence or an
  effective lower bound. `NonSquarefreeBadUpper` is a separate global input,
  not obtained from squarefree descent.
* `Tatuzawa.lean` banks exact constants and the abstract step from
  `SiegelTatuzawaInput` to `ReducedFormLowerBound`. That input is a conjunction
  of a pointwise Tatuzawa theorem, the concrete class-number formula, and a
  near-one zero-free hypothesis. None is proved by the algebra wrapper.

## 4. Analytic priority: weakest current consumer versus stronger optional results — **⟨1⟩**

**⟨2⟩1 — The sole input of the existing independent quaternion assembly is**

```lean
A343099.PintzCutoff.LOneLower :=
  ∀ d, LargeBad d →
    1 / (2 * (Real.log d + 16)) ≤ JacobiAbel.Lreal d 1.
```

**This is OPEN.** Do not require on more, but do not “optimize” it to an
interval sign or zero-free theorem; it is the exact quantitative input of the
current structural consumer.

$$[\text{$LOneLower$}\;\text{remains OPEN}].$$

**⟨2⟩2 — New banked weaker sufficient input: a moving point.**

The independently replayed `PintzPoint.generalPintzLowerPoint` strengthens the
hyperbola argument: it needs `0 ≤ L (signPoint M)` for only the one selected
point

```lean
signPoint M :=
  1 - 1 / Real.log (1000 * ((⌈1000 * M * (Real.log M + 16)⌉₊ : ℕ) : ℝ))
```

rather than all $s\in[19/20,1)$. The sign is used exactly once at that
choice; the other coefficient, convolution, ordered-series and size premises
are preserved. The complete generic proof and native
`PintzPointExport.lOneLower_of_pintzPoint` were replayed. The native analytic
remaining input is therefore now exactly

```lean
∀ d, LargeBad d → 0 ≤ JacobiAbel.Lreal d
  (A343099.PintzPoint.signPoint (d : ℝ))
```

**This moving-point condition is also still OPEN**, and `LOneLower` itself is
still open. It is weaker than the old full-interval supply because for the
range the selected point lies in $[19/20,1)$, so the old
`OddIntervalSign` implies it. That implication is not turned into a claimed
equivalence or a proof of the point sign. No moving-point proof by fiat was
admitted; the sign really is consumed by the
kernel-checked head/upper-bound arguments. The complete conditional wrappers
`A343099.PointClosure.target_of_pintzPoint` and
`A343099.PointClosure.registered_of_pintzPoint` are also now verified. They
consume this same point sign and yield the corresponding target or registered
local OMA proposition. They retain the open hypothesis by construction and are
not unconditional OMA or L-one proofs. See the standalone receipt
`research/a343099-point-sign/README.md`.

**⟨2⟩2a — A strictly weaker one-sided allowance: BANKED conditional consumer.**

`verification/analytic/PintzMargin.lean` replaces the point hypothesis
`0 ≤ L β` by `-δ ≤ L β` with `0 ≤ δ` and adds exactly `δ/(1-β)` to the
generic upper estimate. At the frozen point this loss is `log X*δ`.
The numerical budget certifies the unchanged endpoint conclusion whenever
`log X*δ ≤ 0.008502`; in particular,
`pintzLowerBound_of_negative_allowance` uses only
`-0.008502/log X ≤ L(signPoint M)`. It has the same point, coefficients,
size condition and endpoint conclusion as before.

`verification/analytic/PintzMarginExport.lean` discharges all other native
coefficient hypotheses and obtains
`PintzCutoff.lOneLower_of_negative_allowance : NegativeAllowance → LOneLower`.
The new universal native `NegativeAllowance` remains **OPEN**. So do the
original nonnegative point and `LOneLower`; neither is supplied by weakening
the implication. Nonnegativity implies the allowance. No new target wrapper,
OMA admission, no-zero hypothesis or unconditional L-one result is claimed.

The current attack also banks real differentiability (`RealDifferentiability`),
the generic MVT gate (`RealMVT`, `RealMVTCorollaries`), and adverse
arithmetic/domain controls (`ClassNumberGap`, `PointCounterAudit`,
`TargetAudit08`). These establish regularity and the exact missing
inequalities, not a uniform derivative magnitude, a positive endpoint margin,
or a moving-point sign. `SourceEst03` and `PositiveCancel` are explicitly only
failure controls for the checked quadratic-log and cutoff estimates.

**⟨2⟩3 — Stronger optional zero results.**

* `NoRealZeroAbove(19/20)` excludes real native zeros for every $\beta\ge
  19/20$ (the $\beta\ge1$ branch is already proved positive). It implies
  nonnegativity through continuity and positivity at one. It is **stronger**:
  touching multiple zeros remain logically compatible with nonnegativity.
  Simplicity and endpoint conditions in `OddSignInterface` are not available
  as arithmetic inputs, and must not be inserted invisibly.
* `StripZeroFreeLFunction(19/20)` is the corresponding statement on real
  arguments of the continued function, not a whole complex half-plane.
* `A343099Pin.DonorSevenEighths` is a different, complex zero-free proposition
  ($7/8<\Re s$, with an explicit principal-character pole exclusion). It is
  optional and remains unqualified as a supplier. GRH/no-Siegel-zero inputs
  are stronger still and unproved; no donor/GRH admission is allowed solely
  by analogy.
* Shrinking `1-c/log d` regions cannot cover $[19/20,1)$ uniformly. Class
  positivity at $s=1$ cannot settle a sign earlier than one.

For this native chain, the raw analytic sign inputs now have the implications
$$\text{nonnegative interval}\Rightarrow\text{selected moving-point sign}
  \Rightarrow LOneLower,$$
with the middle implication supplied by `lOneLower_of_pintzPoint`. A real
nonvanishing strip still implies the whole-interval nonneg sign; the separate
Abel sign at $31/32$ is a different consumer, not the above moving point. These
are not a total order on arbitrary routes or global equivalences. L-one is the
**weakest accepted input of the existing quaternion consumer**, and the point
sign is the **weakest formally banked Pintz supply input**, not a globally
minimal theorem. Complex zero-free and GRH-style inputs are optional
strengthenings on different domains. No reverse implication is asserted here
without separately checked multiplicity/endpoint arithmetic.

## 5. Route reconciliation — **⟨1⟩**

| route/consumer | established components | exact remaining dependencies | not a current obligation / warning |
|---|---|---|---|
| **Independent quaternion + Pintz** (`PT5QuaternionTarget.target_of_pintz_lower`, native `registeredTarget_of_pintz_lower`) | quaternion `SquarefreeObstructions` and `UpperCount`; root `RootLower`; generic `GeneralPintzLower`; real positive-r continuation | **`LOneLower`.** `OddIntervalSign` is only its presently compiled Pintz supply route and is itself open | No wall, Gauss, or `AbelComparison` input. This is the shortest local structural route but remains conditional/open analytically |
| **Squarefree Gauss + real Abel** (`GaussCount.forms_le_repeatedPairs` plus `Consolidated.Cutoff.registered_from_revised_suppliers`) | concrete roots→divisor-coefficient density; finite hyperbola/scalar budget; boundary lower bound; exact 24-orbits and bad-case reduction interfaces | **`SquarefreeGauss`; actual `Density`—density consumer projection from the native root result must be checked; the `AbelComparison` with ordered eta; `CandidateSign Lreal`, a nonnegative value only at $31/32$** | Does not need full nonsquarefree Gauss, general Pintz, an L-one class-number formula or a zero-free theorem. The sign needed here is pointwise, much weaker than the Pintz interval. `OrderedEta`'s positivity is not the Abel comparison |
| **Classical all-order Gauss + Tatuzawa** (`Structural`, `ClassicalLowerBound`, `Tatuzawa`, `MinimalBadInterface`) | structural/finite-count arithmetic, comparison and scalar controls | **Full `OneSidedGauss` ($3<n$, including nonfundamental discriminants), concrete `ClassNumberFormula`, `Lemma2Pointwise`, plus an effective lower bound for the real reduced forms. For the stated lemma-3 supply route, a shrinking near-one zero-free premise is separately open** | Almost-effective “at most one exception” and the recorded Chen constant are numerically insufficient for the required 1/14 comparison; don't silently add badness or change the `C ≤ 14` convention. Minimal bad-case variants do not give full Gauss. Its existential `Lchi` has only the listed properties: the actual character correspondence to native `complexCharacter` must separately be proved before reusing that input |
| **Shallit wall + L-one** (`PT5ConditionalTarget.target_of_wall_and_pintz_lower`) | local norm-equation factor arithmetic, source-compatible `WallZ`, native upper count, proved RootLower | **A replayed wall supplier for each squarefree bad core—now a bounded adapter to the inspected external theorem plus local predicate translations—and `LOneLower`** | It is a hybrid. It is not needed by **independent quaternion**, not a proof of Gauss, and not an unconditional closure by itself. Stopping here is a partial-return source bridge, not solving L-one |
| **Merged OMA existence reduction** (upstream R1, H1/H2) | externally merged proof source; local finite negative direction | local independent replay/admission only if we choose to audit it; no further H1/H2 mathematics is demanded by this independent-math objective | `R1.H1/H2` cannot fill the local four-obligation H1/H2 slots; no use as a shortcut for the independent proof programme |

## 6. Exact obligation ledger — **⟨1⟩**

**⟨2⟩1 — BANKED structural/supporting mathematics:** target reproduction,
finite exception exclusion, local H3/H4 supplier, squarefree bad quaternion
obstructions and upper count, primitive seed/support, PT2/PT3/PT4/PT5,
root/Jacobi equality and `RootLower`, finite core/lifting machinery,
24-orbit/finite-Gauss results, native representation/sign ordering, positivity
at/above one, ordered series convergence, sub-one identity, primitive quadratic
functional-equation zero symmetry, generic Pintz bound, exact scalar controls,
generic wall/factor-pair arithmetic. Helpers under this map's inventory are
included by path, not promoted to alternative statements of the target.

**⟨2⟩2 — OPEN independent mathematical goals:** `LOneLower`; the selected
moving-point sign `∀d, LargeBad d → 0 ≤ Lreal d (signPoint d)` from the banked
weaker Pintz supply (the older full `OddIntervalSign` is sufficient but not
required by this new chain); `SquarefreeGauss` and full
`OneSidedGauss` at their stated distinct scopes; `AbelComparison`; concrete
`ClassNumberFormula`; `Lemma2Pointwise`; and any advertised effective lower
bound outside a no-Siegel hypothesis. Elsewhere, `AbelComparison` is not the
same as the point sign, and squarefree Gauss is not the same as unrestricted
OneSidedGauss.

**⟨2⟩3 — Qualified interface rather than finished proof:** the wall source
adapter; local replay of the two upstream existence solutions if desired;
native versus main-and-OMA submission comparators. These are bounded audit
jobs, not further analytic transformations.

**⟨2⟩4 — NO unconditional closure:** neither `OddIntervalSign`, `LOneLower`,
nor the large-bad classification follows from the existence of conditional
final assemblers, a clean axiom report, a numerical scan, a source merge or a
“swarm solved” administrative label.

## 7. Bounded attack cards and their scoped returns

No subsequent mathematical attempt is admitted without a card in
`attack-cards/` that names an exact mathematical leaf and mechanism, source
revisions, prior failed or rejected approaches, allowed instruments, success,
partial return, stopping rule and validation/axiom obligations.

The following cards were active under the recorded bounded run (see `SWARM.md` for its actual ID, accepted partial results and limits). Their status is **PARTIAL-RETURN, not closure of L-one, Gauss or the registered target:**

* `ATK-WALL-QUALIFY-01`: bounded source-compatible Shallit adapter and
  predicate tests; partial source qualification is success only for the wall,
  never for L-one or independent quaternion structure.
* `ATK-GAUSS-EMBEDDING-01`: independent optimal-embedding/representation-orbit
  mathematics, first squarefree then only optionally nonfundamental. No repeat
  of the rejected normalized-complement/Gram-surjectivity shortcut.
* `ATK-LONE-EFFECTIVE-01`: literature-first identification of an actual
  effective estimate or new mathematical mechanism that could yield
  `LOneLower`; stop if the output is merely another equivalent interval,
  zero-free premise or unsupported lower estimate.
* `ATK-DIAGONAL-DECOMPOSITION-01` (added during review, board direction d8):
  exact signed-triple/multiset decomposition and genus arithmetic, with
  stopping conditions ruling out a disguised repeat of the Gauss criterion or
  numerical-only classification.
* `ATK-MOVING-POINT-DERIVATIVE-01` (COMPLETED PARTIAL-RETURN in `smx44bych`):
  eight bounded, independently replayed directions establish real
  differentiability, the generic MVT gate, exact target/domain/counterexample
  controls, the generic and native negative allowance, and two explicit
  arithmetic/source obstructions. The near-one region omission, missing actual
  derivative/endpoint magnitudes and still-open negative allowance are recorded
  in `research/a343099-point-sign/notes.md`. None is called mathematical closure.
No numerical grid search, further equivalent analytic formulation, donor-wide rebuild,
or claim of proving the registered target by importing its existing upstream
solution will substitute for one of these objectives. One Lean build at a time
per worker on the shared VM; no mass download or full donor replay. Each card
must leave named partial mathematics only after actually checking it.

## 8. Failed or excluded routes kept out of future work

**⟨2⟩1 the invalid root-tied wall adapter** (witness `b=r`), rejected by the
$d=11,p=3,r=7$ control; **⟨2⟩2** treating $q\nmid k$ as proving nothing about
$k\ne0$; **⟨2⟩3** pure-normalized norm-$p$ quaternion lift or importing the
uncompleted `PT2Complete-draft.lean`; **⟨2⟩4** hardcoded $1-2^{-s}$ when
Mathlib's `jacobiSym` even-second-argument convention does not supply it;
**⟨2⟩5** calling `ZeroSymmetry` a positive functional-equation factor or a
zero-free-region theorem; **⟨2⟩6** proving closure by generic nonnegative
functions, touching/endpoint simple-zero examples or finite-sum equivalence;
**⟨2⟩7** extrapolating finite L-value tables or the exact negative theta-kernel
example to or against universal sign nonnegativity; **⟨2⟩8** assuming the
reversed Jacobi convention, primitive-only Gauss counts at nonsquarefree $n$,
or that the field ideal class number is automatically a nonfundamental order
class number; **⟨2⟩9** silently admitting empty classification, unqualified
7/8 donors, GRH or no-Siegel-zero premises; **⟨2⟩10** treating accepted
conditional swarm packages as closure.

The old reports remain for provenance and technique; their stale source pins,
open lists and naming collisions must be read through this map.

## 10. Subsequent finite primitive/root-type arithmetic

The [exception-arithmetic package](../a343099-arithmetic-structure/README.md)
adds finite positive root-type enumerations and a primitive binary-norm/Rset
bridge for the thirteen exceptions and the nontrivial controls at 35 and 59.
It does not assume a general Gauss/genus or order-class-field theorem. The
form/group interpretation is classical commentary awaiting any desired separate
formal correspondence; no such supplier is invented by finite enumeration.

# Universal bad-case upper bound: Lamport-style lemma plan

## 0. Status and the exact proposition

**This is a proof plan, not a completed proof.** The target is the universal
statement

```lean
∀ {n : ℕ}, A343099.Bad n → 3 < n →
  A343099.hPrim n ≤ 2 ^ (n.primeFactors.card - 1).
```

Write, for a fixed `n`,

```text
H(n) = hPrim n
S(n) = Orbit.nCount n
R(n) = r3prim n
G(n) = 2^(n.primeFactors.card - 1).
```

`G` means “genus lower-bound count”, not a newly defined Lean constant. All
theorems below refer to the existing definitions. There is no intended
hypothesis that `Bad n` is decidable globally, that `n` lies below a cutoff, or
that `Bad n → n ∈ exceptions`.

The requested inequality is **weaker** than the earlier goal `H(n) = S(n)`.
The existing inequality `S(n) ≤ G(n)` cannot be applied to `H(n)` unless a
comparison `H(n) ≤ S(n)` has first been proved. In particular, `RootLift`
does not make the following argument valid:

```text
S(n) ≤ G(n), therefore H(n) ≤ G(n).       -- invalid: H and S are unconnected here
```

That distinction controls the whole plan.

## 1. The proved quantitative infrastructure

### Lemma Q1. Root-pair upper bound — PROVED

Exact project result: `A343099.rootPairCountBound`.

```lean
n % 8 = 3 → S(n) ≤ G(n).
```

Mathematical content: positive coprime solutions of `2a²+b²=n` determine
disjoint pairs `{r,-r}` of roots of `-2` modulo `n`; each odd prime-power
component has at most two roots; CRT and division by the `r ↔ -r` pairing give
the bound.

### Lemma Q2. Boundary-form lower bound — PROVED

Exact project result: `A343099.boundaryFormLowerBound`.

```lean
n % 8 = 3 → 1 < n → G(n) ≤ H(n).
```

The boundary forms are indexed by coprime factor pairs. This bound is not used
to prove the requested upper bound by itself. It becomes important only after
the upper bound is established, when it yields `H(n) = G(n)`.

### Lemma Q3. Repeated-coordinate count in the bad case — PROVED

Exact project result: `A343099.Orbit.r3prim_eq_24_mul_nCount`.

```lean
Bad n → 3 < n → R(n) = 24 * S(n).
```

Every primitive representation is a signed ordered orbit of a repeated-
coordinate representation. For `n > 3`, each such orbit has exactly 24
triples. The three equal-coordinate case would contradict primitivity unless
`n=3`.

### Lemma Q4. Free sign/cyclic-rotation families — PROVED

Exact project results: `A343099Audit.famSet_card` and
`A343099.oneSidedGauss_of_gaussFormSelection`.

Every primitive representation has a 24-element family. A choice of one
primitive representation per reduced form, with pairwise disjoint families,
already implies `24*H(n) ≤ R(n)`. The selection is the open mathematical
ingredient; the finite-set accounting is complete.

### Lemma Q5. Pointwise root lifting — PROVED

Exact project results in `A343099/RootLift.lean`:

```lean
A343099Red.root_form_reduces
A343099Red.exists_coprime_solution
```

For `n % 8 = 3`, if integers `r,m` satisfy `r²+2=n*m`, then there are positive
coprime naturals `a,b` with `2a²+b²=n`.

Proof receipt, in Lamport form:

```text
<1>1. Put F=(n,2r,m). Then disc F=-8, by r²+2=nm.
<1>2. F is positive definite, since n>0 and disc F<0.
<1>3. Reduce F by a determinant-one integral substitution. The reduced form
      satisfies 3a²≤8, |b|≤a, and discriminant -8, hence equals (1,0,2).
<1>4. Read the inverse substitution at (1,0). This gives n=M.s²+2M.r².
<1>5. det M=1 makes M.s and M.r coprime.
<1>6. Neither coordinate vanishes: one would make n even, the other would make
      n an odd square, while n % 8 = 3 is not an odd square.
<1>7. Take absolute values. QED, with no Bad or class-number premise.
```

This is a representation theorem for roots of `-2`, **not** for the reduced
forms counted by `H(n)`.

### Lemma Q6. Assembly from one-sided Gauss — PROVED

Exact project result: `A343099.hPrim_upper_of_bad`.

```lean
OneSidedGauss → Bad n → 3 < n → H(n) ≤ G(n).
```

A fully expanded proof, useful for checking what the existing module really
uses:

```text
<1>1. Assume OneSidedGauss, Bad n, and 3<n.
<1>2. By OneSidedGauss, 24*H(n)≤R(n).
<1>3. By Q3, R(n)=24*S(n).
<1>4. Cancelling 24 gives H(n)≤S(n).
<1>5. By Q1, S(n)≤G(n).
<1>6. Transitivity of ≤ proves H(n)≤G(n). QED.
```

Only the bad arguments of `OneSidedGauss` are needed. A convenient bad-only
form is therefore:

```lean
(hbadGauss : ∀ {n : ℕ}, Bad n → 3 < n → 24 * hPrim n ≤ r3prim n)
```

No use of the exception classification or the analytic comparison occurs in
Q6.

## 2. Main direct route: boundary completeness for bad discriminants

This route seeks the upper bound directly, without first proving `H(n)=S(n)`.

Define the existing boundary image informally by

```text
BImage(n) = (Boundary.factorPairs n).image
              (fun p => Boundary.gForm p.1 p.2).
```

Its actual Lean expression should be reused, not replaced by a new kind of
form or a list of selected examples.

### Lemma B1. Upper count for coprime factor pairs — PROVED

Target:

```lean
n % 8 = 3 → (A343099.Boundary.factorPairs n).card ≤ G(n).
```

Mathematical plan:

```text
<1>1. Every p=(u,v) in factorPairs n satisfies uv=n, u<v, and coprime u v.
<1>2. Coprimality forces every prime-power factor p^e || n to lie wholly in u
      or wholly in v.
<1>3. Map p to the set of prime divisors of u. The complementary prime powers
      determine v.
<1>4. The map is injective: u,v are recovered from the prime-power partition,
      and u<v eliminates the swap ambiguity.
<1>5. Omit one chosen prime divisor of n to index unordered complementary
      partitions. Hence the cardinality is at most 2^(ω(n)-1). QED.
```

`Boundary.factorPairs_lower` already proves the opposite inequality. Together
they would give the exact cardinality, rather than merely the lower bound used
by `boundaryFormLowerBound`. The implementation should reuse `fpart` and the
partition bookkeeping already present in `BoundaryLower.lean`; a second,
independently designed factorization API is unnecessary unless the existing
one lacks the needed reconstruction lemma.

### Lemma B2. Boundary image has the same count — PROVED

Target, using B1 and the existing `Boundary.gForm_inj`:

```lean
n % 8 = 3 → BImage(n).card ≤ G(n).
```

Proof plan:

```text
<1>1. `gForm_inj` says the map from factorPairs to BImage is injective.
<1>2. The image cardinality therefore equals the factorPairs cardinality.
<1>3. Apply B1. QED.
```

No badness is needed in B1 or B2. They are now compiled in
`A343099/FactorPairCount.lean` and `A343099/AmbiguousForms.lean` as
`AmbigCount.factorPairs_card` and `Ambig.card_ambig`.

### Lemma B3. Boundary coverage implies the universal upper bound — PROVED

State coverage as

```lean
∀ F ∈ reducedPrimFormTriples n, F ∈ BImage(n).
```

Then:

```text
<1>1. Coverage gives reducedPrimFormTriples n ⊆ BImage(n).
<1>2. Finset.card_le_card gives H(n)≤BImage(n).card.
<1>3. B2 gives BImage(n).card≤G(n).
<1>4. Transitivity gives H(n)≤G(n). This step needs no Bad at all.
```

Thus the whole mathematical difficulty can be isolated in one proposition:

```lean
Bad n → 3 < n →
  ∀ F ∈ reducedPrimFormTriples n, F ∈ BImage(n).
```

### Counting checkpoint: exact boundary/interior decomposition — PROVED

`A343099/InteriorCount.lean` now proves the stronger decomposition

```lean
hPrim n = 2^(n.primeFactors.card-1)
  + ((reducedPrimFormTriples n).filter Ambig.StrictInt).card
```

for `n % 8 = 3`. `Final.target_iff_no_interior` therefore proves the exact
universal equivalence between the bad-case upper bound and absence of strictly
interior forms. This completes B1–B3. Observe that, after this decomposition,
the remaining direct lemma can be stated simply as `StrictInt F →
Representable n`; the factor-pair count no longer has to be carried through
that final argument.

### Lemma B4. An off-boundary form gives three distinct squares — MAIN OPEN LEMMA

Target, in the exact language already used by `Bad`:

```lean
∀ {n : ℕ}, n % 8 = 3 → 3 < n →
  ∀ {F : ℤ × ℤ × ℤ},
    F ∈ reducedPrimFormTriples n →
    F ∉ BImage(n) →
    ∃ a b c : ℕ, a < b ∧ b < c ∧
      n = (2*a+1)^2 + (2*b+1)^2 + (2*c+1)^2.
```

For `Bad n`, this conclusion contradicts `hbad.2`, so no off-boundary form can
exist. B4 is unconditional in its intended form; it does not hide `Bad` in its
premises.

The proposed mathematical construction is the Gauss completion of the binary
class, **not** the refuted normalized-pair coverage claim:

```text
<1>1. Start with an arbitrary reduced primitive binary class F of discriminant
      -n. Do not assume that F arose from an already constructed representation.
<1>2. Realize F as a primitive rank-two integral quadratic lattice.
<1>3. Apply the ternary adjoint/completion theorem to realize that class in the
      complementary binary lattice of a primitive vector v with |v|²=n.
      Supply the actual integral matrix/equivalence, rather than merely
      invoking the word “adjoint”.
<1>4. Prove that the resulting reduced representative is F under proper
      determinant-one equivalence. Reduced-representative uniqueness then
      identifies it with the exact triple F already in the finite set.
<1>5. If F is off the boundary of the reduced-form region, prove that the three
      absolute coordinates of v are pairwise distinct.
<1>6. Sort the positive odd coordinates and convert them to 2a+1,2b+1,2c+1,
      producing exactly `Representable n`. QED for B4.
```

Steps <1>1–<1>4 are the actual research burden. They cannot be replaced by
`HalvedReduced`: that theorem starts with a representation and constructs a
form, the opposite direction. Nor can they use
`BasisChange.no_pair_realizes_335` as a counterexample to B4. That theorem
refutes one global normalized-pair map from **one selected representation**
`(1,1,7)`; it does not refute the existence of a different representation or a
different completion construction for the same form class.

A useful implementation discipline is to separate B4 into two independently
checkable declarations:

```text
B4a. Every reduced primitive class F has some primitive representation v whose
     complementary halved class is F.
B4b. If a primitive representation v has a repeated absolute coordinate, its
     complementary reduced class lies in BImage(n).
```

B4a and B4b immediately imply B4: an off-boundary F would otherwise force all
three absolute coordinates to be distinct. B4b is the smaller algebraic target;
B4a is the deep Gauss completion.

### Lemma B5. Badness excludes an off-boundary form — CONDITIONAL ASSEMBLY

Proof:

```text
<1>1. Assume Bad n and 3<n.
<1>2. Suppose F belongs to reducedPrimFormTriples n but not BImage(n).
<1>3. B4 produces a three-distinct-odd-square representation.
<1>4. This contradicts Bad n, whose second component is ¬Representable n.
<1>5. Therefore every reduced primitive F lies in BImage(n). QED, given B4.
```

### Theorem B. The direct-bound conclusion — PROVED CONDITIONAL REDUCTION

```text
<1>1. B5 supplies boundary coverage.
<1>2. B3 turns coverage into H(n)≤BImage(n).card.
<1>3. B2 bounds BImage(n).card by G(n).
<1>4. Hence H(n)≤G(n).
<1>5. Q2 further gives G(n)≤H(n), so H(n)=G(n).
```

Only the upper inequality is the present goal. The last equality must not be
used as an assumed shortcut anywhere in the plan.

### Final reduction module — COMPILED

`A343099/InteriorReduction.lean` now packages the remaining construction as
`A343099.BadUpper.InteriorRepWitness`. Its theorem
`target_of_interior_witness` is exactly the universal bad upper bound from that
one constructive proposition. The full project check passed in 4.29 s and the
axiom list has only `propext`, `Classical.choice`, and `Quot.sound`.
`InteriorRepWitness` itself remains unproved; it is not a new axiom.

## 3. Alternative route A: one-sided Gauss completion

This is the closest route to the already completed representation-orbit code.

### Lemma A1. Gauss completion for every form class — OPEN

Prove B4a above, in whichever matrix/lattice/API formulation makes its content
checkable. The primitive vector and the proper binary equivalence must be
constructed for every reduced class, not only `(1,1,(n+1)/4)` or boundary
families.

### Lemma A2. Disjointness of the 24-families — OPEN

If two completed representations have overlapping sign/cyclic families, show
that their associated binary forms are properly equivalent. Proper reduced
representative uniqueness, already proved in `Uniqueness.lean`, then shows the
original reduced triples coincide.

The necessary arithmetic is:

```text
<1>1. Cyclic rotation preserves the proper halved class. Proved in
      `same_reduced_of_cyc`.
<1>2. A sign change is generated by cyclic rotation and one reflection.
<1>3. Reflection changes the basis by determinant -1 and acts by the mirror
      involution on the halved form. Existing mirror bookkeeping in
      `BasisChange.lean` is the starting point.
<1>4. Reduced uniqueness concerns determinant-one classes; therefore the
      determinant-sign bookkeeping cannot be silently discarded.
```

Disjointness is not a consequence of `famSet_card=24`: freeness of each orbit
does not say that two different orbits do not overlap.

### Lemma A3. Count the selected families — PROVED CONDITIONALLY

Use the existing `GaussFormSelection` and
`oneSidedGauss_of_gaussFormSelection`. No new finite-cardinality proof is
needed after A1 and A2.

### Theorem A. One-sided Gauss implies the bad upper bound — PROVED REDUCTION

Apply Q6. Then Q1 and Q3 already give the required inequality. `RootLift` is
not needed for this assembly; it offers a way to analyze the resulting `S(n)`,
not a way to create the missing selection.

## 4. Alternative route B: genera and ambiguous classes

This route avoids selecting representation vectors if one can prove the
form-class statement directly.

### Lemma G1. Identify the boundary image with ambiguous classes — OPEN

For discriminant `-n`, show that the explicit forms `gForm` represent precisely
the ambiguous proper classes in the principal genus. The expected count is
`G(n)` for odd `n ≡ 3 (mod 8)`, with the-order/primitivity conventions matched
to `reducedPrimFormTriples`.

### Lemma G2. Badness forces every class to be ambiguous — MAIN GENUS GAP

Given a nonambiguous binary class, use composition/duplication to construct a
primitive representation of `n` by three distinct squares. This is the genus-
theoretic counterpart of B4, not an alternative assumption that can be entered
as a Lean axiom.

### Lemma G3. Convert a principal-genus-only class group to the bound — OPEN

Use G1 and G2 to show that all reduced classes are among the `G(n)` explicit
forms, then finish by B3.

Halter–Koch supplies relevant classical class-number formulas, but its
Corollary 1(c) also has an explicitly uncertain exceptional integer. The plan
must not turn that finite-list corollary into the universal theorem. The useful
question for this route is whether the underlying **main-genus condition**
`h₀=1` already follows from `Bad` and suffices for `H≤G`, including at that
possible exceptional integer. This must be checked from the primary
statement, not inferred from the finite exception list.

## 5. The exact role of `RootLift`

`RootLift` is useful on the root/solution side. It is not a substitute for B4,
A1, or G2.

### Lemma R1. Root compatibility and cardinality transfer — PROVED

`A343099/RootCardinality.lean` now supplies the compatibility statement which
was missing from the original existence-only version of `RootLift`.

The new `A343099Track.root_tracking` theorem proves that, for any reduction
`M` of `(n,2r,m)` to `(1,0,2)` with determinant one,

```text
n ∣ M.s - r*M.r   or   n ∣ M.s + r*M.r.
```

Its Lamport-style proof is:

```text
<1>1. q_act at (1,0) gives n*M.p²+2r*M.p*M.r+m*M.r²=1.
<1>2. Multiplying by n and using r²+2=nm gives
      (n*M.p+r*M.r)²+2M.r²=n.
<1>3. q_act at (M.s,-M.r) and det M=1 give M.s²+2M.r²=n.
<1>4. Hence (n*M.p+r*M.r)²=M.s², and the desired divisibility follows up to sign.
```

`A343099Track.exists_rep_with_root` preserves this congruence under absolute
values. It yields a positive coprime solution of `2a²+b²=n` with
`b ≡ ± x*a (mod n)`. Together with the already proved solution-to-root
injection, the canonical-representative sign argument proves

```lean
A343099Track.card_rootReps_eq_nCount
A343099Track.two_mul_nCount_eq_card_rootSet
A343099Track.nCount_pos_iff_exists_root
```

This fully closes the root-attachment and cardinality gap described in earlier
versions of this plan. It still does not prove any inequality involving `hPrim`.

### Lemma R2. Separate prime support from one-sided Gauss — PROVED CONDITIONAL REDUCTION

Use the modular argument in `Structural.primeSupport_of_interface`, replacing
its positivity input `0<nCount` by an explicit premise. A clean target is:

```lean
(∀ {n : ℕ}, Bad n → 3 < n → 0 < nCount n) → PrimeSupportObstruction.
```

The module now proves the stronger packaged reductions
`A343099Track.primeSupport_of_badHasSolution` and
`A343099Track.primeSupport_of_three_squares`. Their exceptional input is
explicitly Legendre's primitive three-square existence theorem for
`n ≡ 3 (mod 8)`. Together with badness, this forces a repeated coordinate and
therefore a positive `nCount`. The Legendre existence theorem itself remains
unformalized here; no use of `OneSidedGauss` occurs in these reductions.

### Lemma R3. Exact root/solution count under prime support — CONDITIONAL

If every prime divisor of `n` is `1` or `3` modulo `8`, Hensel lifting and CRT
yield `2^ω(n)` roots of `-2`, hence `G(n)` root pairs. R1 then gives
`G(n)≤S(n)` and Q1 gives equality.

### Non-lemma warning

None of R1–R3 states or implies `H(n)≤G(n)`. They must never be inserted into
Q6 as though they established `H(n)≤S(n)`. Their value is an independent prime-
support/classification component and a sharper understanding of `S(n)`.

## 6. Ordered implementation plan and gates

1. **Boundary upper count, completed.** `FactorPairCount` proves B1/B2 for
   every `n ≡ 3 (mod 8)`, including the full prime-power partition argument.
2. **Boundary-coverage reduction, completed.** `AmbiguousForms` proves every
   ambiguous reduced class is a `gForm`, and `InteriorCount` proves B3 and the
   exact boundary/interior decomposition. The semantic checkpoint is now
   explicit: only B4/B5 remain on the direct route; B4 is unproved.
3. **Form-to-representation completion.** Attack B4a, recording the explicit
   ternary matrix, primitive vector, determinant, halved-form equation, and
   proper equivalence at each stage. Do not start with a global `choose` on all
   forms; establish the local statement first.
4. **Repeated-coordinate classification.** Prove B4b. If B4b fails, record the
   smallest counterexample and revise the off-boundary formulation rather than
   adding a vague primitivity condition after the fact.
5. **Alternative in parallel.** Continue A1/A2 and G1–G3 independently. A
   successful one-sided Gauss proof makes the direct boundary-coverage route
   unnecessary; a direct genus proof avoids the24-family bookkeeping.
6. **RootLift support work, completed at this layer.** `RootCardinality`
   proves R1 and R2. Do not count them as progress on `H≤G` unless a separately
   proved comparison to `H` is supplied. The local Hensel/CRT calculation in R3
   remains available separately.
7. **Assembly, conditional portion completed.** `InteriorReduction` proves
   the universal theorem from B4's exact witness with no cutoff or
   classification premise. An unconditional universal theorem can be assembled
   only after a gap-free B4, A1/A2, or G2 is compiled.
8. **Review.** Run `make check`, inspect `#print axioms` for every new theorem,
   and compare every statement to `Bad`, `hPrim`, `factorPairs`, and `gForm`
   rather than to convenient copies with different primitivity or reduction
   conventions.

Suggested small semantic controls, not substitutes for proof:

```text
n=11: one reduced class and one root/solution class; the selected family has 24.
n=35: not Bad; any alleged Bad-only conclusion is irrelevant, but normalized
      coverage and off-boundary consequences must remain semantically correct.
n=51: two reduced classes; the particular map from v=(1,1,7) misses (3,3,5),
      proving that construction choice matters in B4a.
n=59: nonboundary reduced classes and distinct representations provide a test
      case for B4b that cannot be dismissed as another listed exception.
```

## 7. Bottom line

The shortest correct dependency chain is either

```text
Gauss form completion + disjoint 24-families
  → 24H≤R = 24S (Bad) → H≤S≤G,
```

or, more directly,

```text
off-boundary form ⇒ three distinct odd squares
  + Bad ⇒ no such representation
  + exact boundary-image cardinality ≤ G
  → H≤G.
```

The second chain states the genuine research problem with fewer moving parts.
Its elementary counting steps are now compiled; an off-boundary (equivalently,
strictly interior) form producing distinct odd squares is the live gap.
`RootLift` and `RootCardinality` are exact and valuable supporting arithmetic,
but they belong to a separate root/solution branch; using them as the missing
Gauss completion would be a category error.

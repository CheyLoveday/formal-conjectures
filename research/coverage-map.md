# A343099 coverage and dependency map

This is a status map of the current repository, not a proof. Labels:

## Provenance

This package was assembled in Open Math OS and pushed as commit `8224b3b`.
The separate archived run identified by `f8e009ca…` has not been recovered:
that commit is not present in `CheyLoveday/formal-conjectures`, and the earlier
public link returned 404. Main's expected `FormalConjectures/OEIS/343099.lean`
was absent on inspection. Thus this map records the local development's exact
premises and build status, not what the original archived Open Conjectures run
proved or admitted. Replay on Lean 4.35 used Mathlib
`56a005855ea17e0b0958f73ec801ae140b0a1679`.



- **DONE** = an actual Lean theorem was checked in this project.
- **OPEN** = the mathematical result has not yet been proved here.
- **COND** = a proved reduction whose named premise remains OPEN.
- **FAILED ROUTE** = a proposed approach was falsified, not merely left for later.

Current `make check` passes. Printed axiom reports for the inspected modules are
`propext`, `Classical.choice`, and `Quot.sound`. The forbidden-declaration
scan found only the English word "axiom" in a comment; no `sorry`,
`native_decide`, or custom axiom was introduced. OMA admission has not been
run.

## 1. The final target

Let

```text
Bad(n)         := n % 8 = 3 and no three increasing positive odd-index squares sum to n
E              := {3,11,19,27,43,51,67,99,123,163,187,267,627}
H(n)           := hPrim n
S(n)           := Orbit.nCount n
R(n)           := r3prim n
G(n)           := 2^(ω(n)-1)
I(n)           := #strictly interior reduced primitive forms of discriminant -n.
```

The final goal is the exact registered equivalence

```text
∀ n, Bad n ↔ n ∈ E.                                      [OPEN globally]
```

In particular, closing the present `OneSidedGauss` goal alone is **not** a
completed unconditional A343099 proof. One analytic ingredient is also open.

## 2. Final assembly: which dependencies are left?

The strongest currently compiled exact reduction is

```text
                               OneSidedGauss [OPEN]
                                      |
                  H(n) ≤ R(n)/24, restricted to bad n [COND]
                                      |
                    S(n) ≤ G(n) and G(n) ≤ H(n) [DONE]
                                      |
                 H(n) ≤ G(n) on bad n > 3 [OPEN now, COND on Gauss]
                                      |
     PrimeSupportObstruction and SmallSplitPrimeObstruction [COND]
                                      |
StrictInteriorSplitPrimeForm [DONE] --+
                                      |
           squarefree-core classification, then multiplier elimination [ready]
                                      |
                BadSquarefreeClassNumberComparison [OPEN]
                                      |
              squarefree bad d < 100,000,000 [COND]
                                      |
                   142 chunks + low-range finite core [DONE]
                                      |
             reverse implication, every exception is bad [DONE]
                                      |
                            Bad n ↔ n ∈ E [COND]
```

The compiled public theorem is
`OMA.S_oeis_a343099.main_of_gauss_and_comparison` (**COND**). Of its explicit
inputs, `StrictInteriorSplitPrimeForm` is already discharged by
`A343099.Interior.strictInteriorSplitPrimeForm`, leaving exactly
`OneSidedGauss` and `BadSquarefreeClassNumberComparison` unproved.

An alternative compiled reduction is
`main_of_gauss_and_reducedFormLowerBound` (**COND**). Its second input is the
Bad-free interface:

```lean
∀ squarefree d, d % 4 = 3 → 100000000 ≤ d →
  √d/(14 log d) ≤ hPrim d.
```

Any bound with `0 < C ≤ 14` can be transported to this interface. This upper-
form analytic comparison remains OPEN. The older three-input reduction is
still conditional on the original two structural obstructions and the same
analytic comparison and is not a certification of them.

### What is actually DONE inside that assembly

- Squarefree descent and multiplier cases, including explicit representations.
- Reverse direction: all 13 listed exceptions are bad.
- Low finite component plus 142 residue-chunk components and their assembly.
- Proper reduction existence, proper reduced-representative uniqueness, and
  finite-box completeness.
- Repeated-coordinate bad-orbit count: `R(n) = 24*S(n)` for bad `n > 3`.
- Boundary lower bound and root bound:
  `S(n) ≤ G(n)` and `G(n) ≤ H(n)`.
- `hPrim_pos_of_three_mod_eight: 0 < H(n)` for the residue class.
- Strict-interior split-prime construction.

All these make the final theorem a reduction, not a completed unconditional
theorem.

## 3. Direct `OneSidedGauss` branch

Target:

```lean
∀ n, n % 8 = 3 → 3 < n → 24 * H(n) ≤ R(n).               [OPEN]
```

Dependency and status, separated carefully:

```text
Primitive representation exists for every such n [OPEN: first necessary gap]
       |
       +--> one representation gives exactly its 24 signed/cyclic images [DONE]
       |    (GaussPrimitiveExistence.lean; only a unit, not the full inequality)
       |
       +--> optimal quadratic-order embeddings, counted freely by Pic S [OPEN]
       |    (source route: optimal-embedding trace formula and free Pic action)
       |
       +--> match Picard/class-count conventions to reducedPrimFormTriples [OPEN]
       |
       +--> at least 24 primitive representations PER reduced proper class [OPEN]
       |
                       24*H(n) ≤ R(n) [OPEN]
```

The smallest *necessary* existence lemma is exactly:

```lean
∀ n, n % 8 = 3 → 3 < n → (primRepTriples n).Nonempty.
```

That is **not** the full lemma needed for one-sided Gauss. Optimal embedding,
the free `Pic S` action on these embeddings, and the form/class identification
are the substantive remaining bridge. The source was checked; none of these
is present as the needed theorem in installed Mathlib.

The classical statement in Voight's *Quaternion Algebras*, v1.0.7u,
Theorem 30.1.3 is `R(n) = 8h(-4n) = 24h(-n)` for `n ≠ 3` in this residue
class. It is stronger than the requested inequality. The self-contained
Venkov proof in §30.2 handles `n ≡ 1,2 (mod 4)`, not this `3 (mod 8)` branch.
For the current case one needs the optimal-embedding/ideal-class proof, not a
citation or the normalized-complement map.

## 4. Interior-witness branch: equivalent to the upper bound, not independent

Define the open proposition

```text
InteriorRepWitness: for every n % 8 = 3 and every strictly interior reduced
primitive form, there are three pairwise distinct positive odd squares summing to n.
```

The compiled **equivalences** are

```text
InteriorRepWitness                                   [OPEN]
  ⟺ for every bad n > 3, H(n) ≤ G(n)                  [OPEN]
  ⟺ for every bad n > 3, H(n) = G(n)                  [OPEN]
  ⟺ for every bad n > 3, there are no strict interior forms [OPEN].
```

These are genuinely proved reductions, but none is a proof of any proposition
inside the box. It would be misleading to list them as four independent goals
completed separately: proving one suitable formulation discharges the others.

Useful ingredients already DONE:

- Exact decomposition `H(n) = G(n) + I(n)` for `n % 8 = 3`.
- Every ambiguous reduced primitive form is a Boundary.gForm, and the boundary
  factor-pair count is exactly `G(n)`.
- `I(n)` is even; strict interior forms form mirror pairs and cannot be one alone.
- A strict interior form forces `n > 3`.
- If there are no strict interior forms, then `H(n)=G(n)`.
- One positive form exists, so `H(n)>0` in the residue class.

The CountingReduction application shows, given `OneSidedGauss`, that
`H(n) ≤ 2*Dset(n) + S(n)` and yields the bad upper bound. Its Gauss input is
identical to the open one above.

## 5. Root/representation arithmetic: DONE, but does not replace Gauss

```text
root r of -2 modulo n [provided, not created here]
       |
       v
RootLift root_form_reduces / exists_coprime_solution [DONE]
       |
       v
root tracking: M.s ≡ ± r*M.r (mod n) [DONE]
       |
       v
root-attached primitive solution 2a²+b²=n [DONE]
       |
       v
S(n) = #canonical root pairs, and 2*S(n) = #roots [DONE]
       |
       +--> positivity iff some root exists [DONE]
       +--> prime support from Legendre three-square existence [COND hL only]
```

Crucially, exact root-pair cardinality supplies no comparison `H(n) ≤ S(n)`.
That inequality still requires Gauss or a distinct boundary/genus argument.
`n=35` is the known example of why arbitrary root counts cannot bound `H`.

`Legendre → BadHasSolution → PrimeSupportObstruction` is a proved *conditional*
result. The required Legendre primitive three-square existence is still OPEN.

Separately, `RootCardinality` also helps isolate primality constraints, but it
does not prove either `InteriorRepWitness` or `OneSidedGauss`.

## 6. Completed counting and lattice sublemmas

These are DONE and useful, but are not the final inequality:

- **Representation patterns**: sign-fibre bound `R(n) ≤ 8*#Pos(n)`.
- **Nine pattern classes**: `#Pos(n) ≤ 6*Dset(n) + 3*Rset(n)`.
- Hence the unconditional **upper** count
  `R(n) ≤ 48*Dset(n) + 24*Rset(n)`.
- **Repeated reflection**: repeated absolute coordinates yield an
  orientation-reversing improper self-equivalence, so their reduced class is
  ambiguous. Strict interior realization therefore requires pairwise distinct
  absolute coordinates.
- **Primitive Gram lift conditional construction**: if an actual primitive
  Gram lift exists, it yields the required three distinct odd squares. Its
  existence is precisely what is missing in examples, so it is not universal.
- **Exact 24-family bookkeeping**: representation classes can be counted with
  no further group-theory gaps.
- **Repeat/value-one dictionary** under saturation: repeated coordinates ↔
  the form represents one.
- **Two-square arithmetic**: for this residue class, the witness conclusion is
  equivalent to finding `X²+2s²+2t²=n` with suitable positivity/distinctness;
  this is an exact equivalence, not an existence proof.
- **Finite exception counts**: for the explicit 13 values, `H(n)=S(n)` is
  proved with ordinary kernel computation. It is a finite case only.

## 7. What's left, ordered by dependency

### A. First primitive existence, then one-sided Gauss counting

For the direct primary target, prove `PrimitiveThreeSquareExistence`; then
supply the global optimal-embedding and free Picard-class count, identify the
class count with reduced proper classes, and obtain `24*H(n) ≤ R(n)`.

### B. Equivalent bad upper bound / InteriorRepWitness

Prove `InteriorRepWitness`, `H(n) ≤ G(n)` for bad `n`, or the equivalent genus/
ambiguous-class formulation. These are alternatives, not independent items
to count as separate completed phases. `OneSidedGauss` already gives the bound;
a direct genus or appropriate global-count proof could also give it.

The stronger earlier target `H(n)=S(n)` for bad `n` follows immediately once
one-sided Gauss and the proved root bound are available. No independent root-
cardinality shortcut has established this.

### C. Effective analytic class-number estimate

Supply `BadSquarefreeClassNumberComparison` or `ReducedFormLowerBound` with
constant `≤14`. This includes (depending on implementation choice):

- the concrete reduced-form count versus fundamental ideal class number;
- the analytic class-number formula for the relevant real quadratic character;
- nonvanishing in the near-one interval needed by the effective lower bound.

The external announcement of a `Re(s)>7/8` zero-free theorem was source-checked
previously, but it is not imported and verified in this project. The installed
Mathlib only exposes an `Re(s) ≥ 1` nonvanishing result, not this near-one
region. OMA import admission for that external dependency was never resolved.

### D. Final exact assembly and admission

After A/B and C are actually proved, use `main_of_gauss_and_comparison` (or the
alternative reduced-form-lower-bound theorem), rerun the complete build,
inspect transitive axioms, and only then attempt any required OMA admission.

## 8. Refuted or unsuitable shortcuts — do not count as pending lemmas

- **Normalized reverse coverage**: fixed normalized-pair maps miss reduced
  forms at `n=35,51`. Reusing that same global bijection is wrong.
- **Universal primitive Gram lifts**: at `n=171`, the `(5,±3,9)` Gram lifts all
  have nonprimitive cross products; at `n=219`, `(5,1,11)` has no Gram pair.
  A conditional saturated lift is valid, but universal lift existence is false.
- **Modular modular-family obstruction**: `a≡2`, `b≡c≡0 (mod 3)` makes every
  cross product divisible by 3, explaining the `n=171` primitive-frame barrier.
- **Polynomial construction**: no single or finitely piecewise-polynomial
  formula for the three roots in terms of `(a,b,c)` exists.
- **Dropping Bad**: false at `n=59` (three reduced forms but `G(59)=1`).
  Badness or equivalent global class-number content is genuinely required.
- **Finite-range wrappers**: `n<628` proves only a finite case, not the
  universal form upper bound used by A343099.
- **Halter–Koch finite-list shortcut**: its Corollary 1(c) expressly allows a
  possible additional `? ≥ 5·10^10` whose existence is unassured. It cannot
  alone produce the unconditional 13-value classification.
- **Fixed coefficient choices in two-square reduction**: `77` and `57` show
  that `X=|B|` and `X=A` do not work universally. The equivalence itself is
  still true.

Broad scans up to 20000, 30000, or 100000 in agent reports are useful negative
evidence only unless a kernel-verified certificate for exactly those ranges is
provided. They are **not** proofs of the universal target.

## 9. Bottom line

There **are no new assumptions** that would complete the final theorem simply
by adding them to `make check`. The current true dependency is:

```text
primitive/global representation theory and optimal embeddings [OPEN]
                     ↓
                 OneSidedGauss [OPEN]
                     ↓
      bad form-count upper bound / interior witness [OPEN]
                     +
   effective class-number lower bound near one [OPEN]
                     ↓
 exact registered A343099 equivalence [OPEN; finite parts are DONE]
```

No theorem in this chain should be relabelled DONE just because an equivalence
to it has been compiled.

Verification notes: `research/gauss-primary/notes.md`,
`research/bad-form-root/work/interior-count.md`,
`research/bad-form-root/work/representation-counting.md`,
`research/bad-form-root/work/root-cardinality.md`, and
`research/bad-form-root/work/gram-witness.md`. Both current research ledgers
report `NOT YET: the goal #1 is open`.

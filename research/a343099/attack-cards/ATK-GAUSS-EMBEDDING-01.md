# ATK-GAUSS-EMBEDDING-01 — independent class/representation count

**State: PARTIAL-RETURN (accepted scoped output; no closure claim). Budget: at most 180 model calls, 180 minutes;
one Lean build per worker at a time. Literature first, no broad numeric scans.**

## Exact objective

Prove an independently derived structural count, initially squarefree Gauss:

```lean
∀ d, Squarefree d → d % 8 = 3 → 3 < d →
  24 * A343099.Consolidated.Cutoff.h d ≤ GaussCount.r3 d
```

(or the precisely corresponding local `Gauss Count` predicate) and, only if the
map extends without new assumptions, the exact `OneSidedGauss` including
nonfundamental discriminants. Do not weaken this to bad-case equivalence or
presence of just one representation.

## Mechanism

Establish the optimal-embedding/class-to-signed-representation orbit map, with
actual local form representatives and proper stabilizers, then show disjoint
24-element orbits. Check Voight's quaternion-algebra theorem 30.1.3 before
choosing hypotheses (orientation, conductor, local condition at two, units).
Optionally exploit the checked independent quaternion boundary machinery if it
can prove an inside/outside shift at bad forms **without assuming the target
classification**. This is a structural correspondence, not a conditional
cutoff/class-number estimate.

Controls: `n=3` (special orbit), `d=11,27,35,59,99`, primitive versus signed
counts, `r3` versus `r3prim` under squarefree, and nonfundamental-at-99 order
versus field class count.

## Success

The stated count compiled and independently replayed, standard axioms only,
with the main-to-native semantic bridge checked—not names alone. A collection
of twelve exceptional case theorems or a universal one-sided primitive rep is
not success. Proof may reuse banked, correctly typed orbit laws but not the
upstream A343099 solution as a hidden assumption.

## Partial return

One independently proved injection, orbit disjointness theorem, embedding-class
canonicalization, or modern-form/Picard correspondence, with exact hypotheses
and verification; or a specific lap in the reference's hypotheses invalidating
the proposed map. No unconditional count from numeric tests.

## Stop conditions

Stop immediately if the map again relies on rejected normalized-complement or
Gram-surjectivity constructions; on requiring non-squarefree primitive descent;
on a counterexample to count, units or orientation; when only the old
`BadBoundaryUpper ↔ classification` equivalence reappears; or at the budget.
No second attack card until the exact missing embedding fact is written.
First review existing `A343099/Gauss*`, `Interior*`, `RootCardinality*`,
`verification/main` and candidate `GaussCount` declarations to avoid porting
what is already measured and proved.

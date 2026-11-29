# Direct OneSidedGauss route

## Smallest missing necessary lemma

`A343099.GaussPrimary.PrimitiveThreeSquareExistence` means every `n % 8 = 3`
with `3 < n` has a primitive integer triple of squared norm `n`. This is the
first necessary existence statement missing from the direct attack. It is now
isolated explicitly, not assumed.

`Nat.sum_four_squares` is the only nearby theorem located in Mathlib's current
snapshot: no `Nat.sum_three_squares`, Gauss class-number identity, Hurwitz
optimal-embedding count, or `Pic S` action is available off the shelf there.
The local scan did not find these deeper declarations.

## Completed elementary unit

`A343099/GaussPrimitiveExistence.lean` proves
`GaussPrimary.twentyfour_le_r3prim_of_primitive_rep` and its packaged version:
one given primitive representation gives 24 distinct signed/cyclic primitive
images, using the already-proved `A343099Audit.famSet_card` and membership of
the family. Thus primitive existence gives `24 ≤ r3prim n`. It is not the full
`24*hPrim n ≤ r3prim n`, since the reduced-form count need not be one.

The first draft had a source-copy membership mismatch and a reversed
`Finset.card_pos` implication. Both were fixed and the module was recompiled;
a later `#print axioms` check contains no `sorryAx`, only
`propext`, `Classical.choice`, and `Quot.sound`. Integrated `make check` passed
in 2.20 s.

## The substantive bridge after that small lemma

John Voight's *Quaternion Algebras*, v1.0.7u, Theorem 30.1.3 states the exact
`r3prim = 8h(-4n) = 24h(-n)` for `n ≡ 3 (mod 8)`, `n ≠ 3`. Section 30.2's
self-contained Venkov proof treats `n ≡ 1,2 (mod 4)` and cannot simply be
transported. In the intended `n ≡ 3 (mod 8)` setting the proof goes through
optimal embeddings (Theorem 30.4.7), and Corollary 30.4.23 supplies the free
`Pic S` action on global embeddings. These are exact source statements, not
existing Lean theorems in this project.

The next actual obligations are therefore:

1. prove the first primitive representation existence above;
2. describe the corresponding optimal quadratic-order embedding and its
   quaternion conjugates;
3. prove the `Pic S` action gives at least one distinct representation family
   per Picard class;
4. identify that class count with the project's reduced primitive form count.

Do not substitute `ClassRealization` for item 2. Independently checked examples
show that every interior reduced class need not have a normalized Gram lift
(n=171) or even a Gram pair (n=219), so those stronger per-form statements are
false. The optimal-embedding count avoids that failed route.

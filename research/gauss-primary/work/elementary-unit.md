# Verified small unit and source boundary

`A343099/GaussPrimitiveExistence.lean` proves that a primitive integer triple
`t` with squared norm `n > 3`, `n % 8 = 3`, gives 24 distinct primitive signed
/cyclic images. The existing `famSet_card = 24` and family membership APIs are
applied directly; no class-number assumption occurs. Axiom list: `propext`,
`Classical.choice`, `Quot.sound`. Full `make check` passed in 2.20 s.

`GaussPrimary.PrimitiveThreeSquareExistence` itself remains an OPEN proposition:
it asserts precisely primitive representation existence for all such `n`.
The new module does not prove it, and the single resulting family does not
prove the full `24 * hPrim ≤ r3prim` bound.

Source checked: John Voight, *Quaternion Algebras*, v1.0.7u (5 Aug 2026),
Theorem 30.1.3, optimal-embedding Theorem 30.4.7 and free Picard action
Corollary 30.4.23. Primary source URL: https://jvoight.github.io/quat-book.pdf.
Venkov's self-contained proof in Section 30.2 concerns `n ≡ 1,2 (mod 4)`, not
our `n ≡ 3 (mod 8)` case. No quaternion proof of our target was located in the
installed Mathlib snapshot.

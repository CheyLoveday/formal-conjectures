# Independent semantic checklist (frozen before primary/candidate inspection)

This checklist was written from the task statement alone, before reading the frozen brief, canonical Lean, journals, reviews, or candidate bytes.

## Exact target

The only acceptable target is definitional/elaborated equality with

```lean
∀ r ≥ 6, (Erdos939Sums r).Nonempty
```

with the existing canonical `Erdos939Sums`, not a replacement definition, weaker theorem, finite list of instances, or theorem with extra hypotheses.

## Semantics that a witness must establish

1. **Type:** a witness is a `Finset Nat` (natural-number finite set), not a list/multiset, integer set, or set with a separate duplicate-suppression step left unjustified.
2. **Cardinality:** its cardinality is exactly `r - 2` in `Nat` (with the canonical expression elaborated as written), for every quantified `r`.
3. **Positivity:** every member is positive (`0` is excluded).
4. **Distinctness:** all `r - 2` elements are distinct. Since the witness is a `Finset`, this also requires checking every construction/conversion and the cardinality proof; a list of length `r - 2` alone is insufficient.
5. **Coprimality:** canonical `Finset.Coprime` is joint coprimality of all elements (the finset gcd is `1`), not pairwise coprimality. A pairwise proof is stronger only if a valid implication to the exact joint predicate is supplied; a joint proof must not be misreported as pairwise.
6. **Full summands:** every summand satisfies the existing canonical `r.Full` predicate (or `Nat.Full r`, according to actual namespace/elaboration), not merely positivity or a numeric bound.
7. **Full sum:** the sum of all summands also satisfies the same canonical `r.Full` predicate. It is not enough for each element individually to be full.
8. **Universality:** the proof covers all `r ≥ 6`, including `r = 6`, both parities, and arbitrarily large `r`. Separate even/odd formulas must have complete overlap/gap and guard analysis at the boundary.
9. **Guard derivations:** every denominator, quotient `q`, base `B`, gcd, divisibility, inequality, parity split, and `Full` side condition is checked under exactly the hypotheses available; no inverse verification from a smaller or altered statement.
10. **Kernel/dependencies:** the exact target elaborates in the pinned Lean environment with no `sorry`, `admit`, added axioms, unsafe shortcuts, or dependence on canonical sorry-backed declarations. Compilation/import of `939.lean` alone is not an axiom audit: inspect the target's transitive axioms.
11. **Independent replays:** independently elaborate candidate code and exact target; replay claimed `r = 6`, even and odd checks; compare elaborated pretty-printed type to the frozen statement; run duplicate-list and wrong-cardinality adverse controls.

## Required evidence and disposition

- Preserve actual commands, logs, candidate hashes, target/type output, `#print axioms` output, and diffs.
- Do not accept merely compiling alternate names/statements or examples.
- If no complete candidate arrives, deliver these semantic controls and precise unresolved checks, marked `NOT_RUN` where applicable.
- No admission/release, `r = 4`, or infinitude claim is in scope.

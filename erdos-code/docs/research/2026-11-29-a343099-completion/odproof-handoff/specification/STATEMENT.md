# Frozen mathematical specification

Original source: [OEIS A343099](https://oeis.org/A343099). Exact registration witness (statement only): [source blob at 57d1b9d](https://github.com/lefttosolve2/open-math-agents/blob/57d1b9debcd37f347f1087770b622272add71bfa/statements/oeis-a343099.lean), blob 6dfed3675af86c6d6841a2676fbc66831d2e4665.

For every natural n with n mod 8 = 3, n is the sum of three distinct positive odd squares if and only if n is not in E = {3, 11, 19, 27, 43, 51, 67, 99, 123, 163, 187, 267, 627}. The Lean proposition, with literal definitions, is:

```lean
∀ n : ℕ, n % 8 = 3 →
      ((∃ a b c : ℕ, a < b ∧ b < c ∧
      n = (2 * a + 1)^2 + (2 * b + 1)^2 + (2 * c + 1)^2) ↔ n ∉ ({3, 11, 19, 27, 43, 51, 67, 99, 123, 163, 187, 267, 627} : Finset ℕ))
```

No extra squarefree or size hypothesis is allowed at the final target. No reference to an upstream placeholder proof is permitted. Historical internal namespace names containing OMA are preserved solely to replay existing bytes; they do not impose platform rules. The intended new terminal declaration is A343099.solution, not yet written. The full formal-conjectures fork is not a verifier dependency.

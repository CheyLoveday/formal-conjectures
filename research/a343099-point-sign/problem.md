# Moving-point sign: exact goal and final-condition wrapper

The frozen target of the next bounded attack is

```lean
∀ d : ℕ, A343099.Consolidated.Cutoff.LargeBad d →
  0 ≤ A343099.JacobiAbel.Lreal d (A343099.PintzPoint.signPoint (d : ℝ))
```

where, exactly as in the banked generic proof,

```lean
signPoint M :=
  1 - 1 / Real.log (1000 *
    ((⌈1000 * M * (Real.log M + 16)⌉₊ : ℕ) : ℝ)).
```

No extra premise, no interval sign, no imported no-Siegel-zero result, no
custom axiom, `sorry`, or `native_decide`. Foundational axioms permitted:
`propext`, `Classical.choice`, `Quot.sound`. The target and the moving point must
not be weakened or replaced.

For comparison, the final wrapper verified locally in this stage takes exactly that
same hypothesis and returns both `A343099.Target` and
`A343099.RegisteredSpec.MainType`. It is a conditional closure wrapper, not a
proof of the moving-point sign or an independent proof of OMA `main`.

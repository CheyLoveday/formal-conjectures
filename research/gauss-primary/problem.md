# OneSidedGauss

Prove `A343099.OneSidedGauss`:

```lean
∀ n : ℕ, n % 8 = 3 → 3 < n → 24 * A343099.hPrim n ≤ A343099.r3prim n
```

No weakening to bad integers, finite ranges, exception lists, custom axioms,
`native_decide`, or assumed Gauss/class-number formula. The task is the direct
primary route, with no new broad Ultramath run.

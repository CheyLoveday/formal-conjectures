# Moving-point sign — conditional closure wrapper and verification receipt

## Outcome

The exact native moving-point sign hypothesis has been connected to the complete
local OMA-shaped target. The two new declarations in
`verification/native/InterfaceAudit.lean` are

```lean
A343099.PointClosure.target_of_pintzPoint
A343099.PointClosure.registered_of_pintzPoint
```

Each takes exactly this single actual analytic input:

```lean
∀ d : ℕ, A343099.Consolidated.Cutoff.LargeBad d →
  0 ≤ A343099.JacobiAbel.Lreal d (A343099.PintzPoint.signPoint (d : ℝ))
```

The conclusion is respectively `A343099.Target` and the local reproduction
`A343099.RegisteredSpec.MainType`. The native/Pintz/quaternion structural proof
is consumed, not repeated as a list of hidden assumptions. The moving-point sign
remains open. No unconditional proof of the OMA `main` or admission of an upstream
merged donor was asserted. The sign is not relaxed into an interval sign or a
stronger zero-free hypothesis.

## Checks actually completed

1. `lean verification/native/InterfaceAudit.lean`, project import paths:
   exit 0. Both new theorems print only
   `propext`, `Classical.choice`, `Quot.sound`. See `checks/wrapper-lean.log`.
2. `python3 verification/build_native_additions.py` (no command-line override):
   **exit 0 in 449.33 seconds**, peak RSS **7,174,920 KiB**.
   Both separate native and main replays reached completion. The collected log
   contains **764 axiom reports** with only those foundational axioms. Search of
   the completed log found no `sorryAx`, `ofReduceBool`, `native_decide`,
   `error:` or `FAILED`. See `checks/final-replay.log`.
3. The external statement audit of the two wrappers and their exact quantifiers:
   `checks/2-read.md`. This was a self-review, not an independent review.
4. Siege ledger: the main goal is **NOT YET** (`#1` open), while the two checked
   conditional suppliers are separately recorded. The interrupted first replay
   is not counted as successful; it was rerun to completion.

The replay confirms the derivative attack was outlined only and has not been
executed here. Its exact source-first plan and stopping criteria are in `notes.md`
and `attack-cards/ATK-MOVING-POINT-DERIVATIVE-01.md`.

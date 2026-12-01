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

That original wrapper replay confirms only the conditional connection; the later
source-first plan and stopping criteria are in `notes.md` and the moving-point
attack card. The current stage's outcomes and final replay command are summarized
in [proof.md](proof.md).

## Later moving-point work

`smx44bych` completed eight checked partial directions, reviewed independently
and accepted only at their scoped claims. The most substantive new result is the
generic and native negative allowance at the *same* frozen point:
`PintzCutoff.lOneLower_of_negative_allowance` derives `LOneLower` when the
selected native value is at least `-0.008502/log X(d)` on every `LargeBad d`.
The old nonnegative condition implies this allowance, but **neither condition is
proved for the native function**. Real differentiability, the real MVT gate and
exact adverse source/cutoff controls are also preserved; none supplies the actual
sign, derivative magnitude and positive endpoint margin. The swarm's solved
administrative status means only that all eight partial directions were accepted.

The expanded inventory has **348 files and 3,017 declaration sites**, including
zero declared axiom sites. `PintzMargin.lean`, `PintzMarginExport.lean`,
`SourceEst03.lean`, `PositiveCancel.lean` and the earlier six checked attack
sources are registered in `verification/build_native_additions.py`. Detailed
focused timings, hashes and the adapter repair are in `work/INTEGRATION-09.md`.

The complete expanded replay `python3 verification/build_native_additions.py`
finished **exit 0 in 9:29.24 seconds**, peak RSS **7,216,136 KiB**. Both native and
separate main lanes completed. The saved axiom scan reports **813 axiom reports**
and **zero nonstandard reports**, with zero occurrences of `sorryAx`,
`ofReduceBool`, `native_decide`, Lean errors or failed modules. Raw log, timing
and scan receipts are `checks/expanded-replay.log`, `expanded-replay.time`, and
`expanded-axioms.log`. The Siege gate nevertheless remains **NOT YET**, because
the selected-point sign and the new native allowance are still analytic inputs.

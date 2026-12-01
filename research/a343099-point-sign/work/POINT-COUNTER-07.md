# POINT-COUNTER-07 — moving-point adversarial audit

## Proved and replayed

Source: `PointCounterAudit.lean`; output: `PointCounterAudit.log`.
The file imports only the existing `PintzPointExport` and `RealAbelSign` modules.
All three new declarations print exactly `[propext, Classical.choice, Quot.sound]`.

1. `exists_zero_right_of_signPoint_neg`:

   ```lean
   LargeBad d → Lreal d (signPoint (d : ℝ)) < 0 →
     ∃ γ : ℝ, signPoint (d : ℝ) < γ ∧ γ < 1 ∧ Lreal d γ = 0
   ```

   The proof uses continuity on `[signPoint d,1]`, strict positivity at `1`, and
   the intermediate value theorem. Thus an actual violation requires a real zero
   strictly to the right of the selected point. Merely finding a zero at the
   selected point does **not** refute the frozen nonstrict inequality, whether
   that zero is simple or multiple. This is a necessary condition for a
   counterexample, not an alleged equivalence with interval zero-freeness.

2. `log_signPointScale_le`: for `M ≥ 1000000`, with
   `X(M) = 1000 * ceil(1000*M*(log M+16))`, proves
   `log X(M) ≤ 1.05*(log M+16)`. This exposes, as a reusable lemma, the scale
   estimate otherwise local to the banked Pintz proof.

3. `signPoint_lt_classical_threshold`: for every actual `LargeBad d` and every
   `c ≤ 1/2`, proves

   ```lean
   signPoint (d : ℝ) < 1 - c / Real.log (d : ℝ)
   ```

   The quantitative steps are `18 ≤ log d`, `log X(d) < 2*log d`, and hence
   `1/(2*log d) < 1/log X(d) = 1-signPoint d`. Consequently a classical
   zero-free assertion covering only `s > 1-c/log d`, for any such `c`, does not
   cover the selected argument. This arithmetic obstruction is exact; it does
   not assert that a zero exists.

The focused Lean 4.35.0 replay exited 0 in 3.03 seconds, with maximum resident
memory 6,922,332 KB. `#print axioms` reported only the three permitted axioms
for all three theorems.

## Scope checks / negative findings

- The existing banked range lemmas were used, not restated as progress:
  `LargeBad d` gives `19/20 ≤ signPoint d < 1`.
- The frozen target and the conditional `registered_of_pintzPoint` wrapper were
  not modified or reproved.
- The point is strictly left of the usual shape of shrinking classical
  zero-free threshold for `c ≤ 1/2`; therefore the standard near-one tail alone
  cannot determine either its sign or its vanishing.
- Zero reflection about `1/2` likewise does not decide a sign. A reflected zero
  is still only a zero, while the frozen condition permits zero at the point.
- No derivative magnitude, class-number formula, no-Siegel-zero hypothesis, GRH,
  imported OMA solution, `sorry`, custom axiom, or `native_decide` was used.

## Still open

The native moving-point nonnegativity itself remains open. No concrete native
`LargeBad` counterexample was found. A numerical search was not promoted to
evidence and no bounded scan was run: `LargeBad` starts at `d ≥ 100000000`, so
small-character examples would not test the actual domain. Finding a real zero
is insufficient unless one also proves a negative value at `signPoint d`; by the
compiled necessary condition, such a negative value entails another zero in
`(signPoint d,1)`. Continuity, zero multiplicity alone, and the above classical
zero-free region cannot rule that configuration in or out.

## Replay command

Run from `.ultramath/smx44bych/m5/`, with `ROOT` the coordinator repository root:

```bash
CAND="$ROOT/erdos-code/docs/research/2026-11-29-a343099-completion/odproof-handoff/candidate"
export LEAN_PATH="$ROOT/.scratch/a343099-additions/native:$ROOT/verification/analytic:$ROOT/verification/root-equality:$CAND:$PWD:$LEAN_PATH"
lean PointCounterAudit.lean
```

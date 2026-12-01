# REAL-DERIV-01 result

## Proved

`RealDifferentiability.lean` imports the existing `SubOneContinuation` module and exports, in namespace `A343099.SubOneContinuation`:

```lean
hasDerivAt_Lreal_of_pos (d : ℕ) [NeZero d] (hd : d % 8 = 3) {s : ℝ}
    (hs : 0 < s) :
    HasDerivAt (JacobiAbel.Lreal d)
      (deriv (complexCharacter d).LFunction (s : ℂ)).re s

differentiableAt_Lreal_of_pos (d : ℕ) [NeZero d] (hd : d % 8 = 3) {s : ℝ}
    (hs : 0 < s) : DifferentiableAt ℝ (JacobiAbel.Lreal d) s
```

It also exports `differentiableAt_Lreal_of_pos'`, which derives `NeZero d` from `hd`, and `differentiableOn_Lreal_Ioi` on `(0,∞)`.

The proof applies `HasDerivAt.real_of_complex` to the globally complex-differentiable continued `L`-function, then transports differentiability through `Lreal_eq_LFunction_re_of_pos` on the neighborhood `Set.Ioi 0`. This is the correct real-axis construction: `Complex.ofReal : ℝ → ℂ` is real-differentiable, not complex-differentiable, so one must not apply complex `DifferentiableAt.comp` directly to it. The pinned `HasDerivAt.real_of_complex` performs restriction of scalars, composition with `Complex.ofRealCLM`, and composition with `Complex.reCLM`.

## Focused replay

At HEAD `b3726e7de6594ac11662a3d9eea1d0ae673d80c1`, from `.ultramath/smx44bych/m7`:

```bash
ROOT=$(git rev-parse --show-toplevel)
export LEAN_PATH="$ROOT/.scratch/a343099-additions/native:$ROOT/verification/analytic:$ROOT/verification/root-equality:$ROOT/erdos-code/docs/research/2026-11-29-a343099-completion/odproof-handoff/candidate:$PWD:$LEAN_PATH"
lean RealDifferentiability.lean
```

The run exited 0 in 2.59 s. Its complete output is `RealDifferentiability.log`; measured maximum RSS was 6,886,376 KiB. Each of the four `#print axioms` commands reported exactly:

```text
[propext, Classical.choice, Quot.sound]
```

No custom axiom, `sorry`, `native_decide`, sign assertion, zero-free assertion, or change to coordinator sources is used. This result supplies regularity only; it does not supply a derivative magnitude bound or the frozen moving-point sign.

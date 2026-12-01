import RealMVT
import RealDifferentiability

/-!
# Consequences of the independently checked real differentiability theorem

`RealDifferentiability` is the REAL-DERIV-01 supplier from member m7.  Its exact
statement was inspected before this import: for `d % 8 = 3` and `s > 0` it proves
`DifferentiableAt ℝ (Lreal d) s`, and its `hasDerivAt_Lreal_of_pos` identifies the
real derivative with the real part of the continued complex `L`-derivative.
-/

namespace A343099.PointMVT

open Set
open A343099.JacobiAbel
open A343099.PintzPoint
open A343099.JacobiCharacter (complexCharacter)

/-- At the large Pintz parameters, real differentiability on the whole selected
segment follows from the native residue condition.  The only remaining analytic
input in this variation estimate is the derivative magnitude bound. -/
theorem Lreal_average_variation_le_of_mod (d : ℕ) (M B : ℝ)
    (hd : d % 8 = 3) (hM : 1000000 ≤ M)
    (hbound : ∀ t ∈ Ico (signPoint M) 1, ‖deriv (Lreal d) t‖ ≤ B) :
    |Lreal d 1 - Lreal d (signPoint M)| / (1 - signPoint M) ≤ B := by
  have hβlower : 19 / 20 ≤ signPoint M := signPoint_ge_nineteen_twentieths hM
  have hβpos : 0 < signPoint M := by norm_num at hβlower ⊢; linarith
  apply Lreal_average_variation_le d M B (by linarith) _ hbound
  intro t ht
  exact SubOneContinuation.differentiableAt_Lreal_of_pos' d hd (hβpos.trans_le ht.1)

/-- The same variation bound with the magnitude measured on the continued
complex `L`-derivative.  The equality of derivatives is proved, not asserted. -/
theorem Lreal_average_variation_le_of_complex_bound (d : ℕ) [NeZero d] (M B : ℝ)
    (hd : d % 8 = 3) (hM : 1000000 ≤ M)
    (hbound : ∀ t ∈ Ico (signPoint M) 1,
      ‖(deriv (complexCharacter d).LFunction (t : ℂ)).re‖ ≤ B) :
    |Lreal d 1 - Lreal d (signPoint M)| / (1 - signPoint M) ≤ B := by
  apply Lreal_average_variation_le_of_mod d M B hd hM
  intro t ht
  have hβlower : 19 / 20 ≤ signPoint M := signPoint_ge_nineteen_twentieths hM
  have htpos : 0 < t := by
    have hβpos : 0 < signPoint M := by norm_num at hβlower ⊢; linarith
    exact hβpos.trans_le ht.1
  rw [(SubOneContinuation.hasDerivAt_Lreal_of_pos d hd htpos).deriv]
  exact hbound t ht

/-- Exact nonnegativity gate using only a complex-derivative magnitude and a
separate endpoint lower bound.  Neither analytic premise is supplied here. -/
theorem Lreal_signPoint_nonneg_of_complex_margin (d : ℕ) [NeZero d] {M A B : ℝ}
    (hd : d % 8 = 3) (hM : 1000000 ≤ M)
    (hbound : ∀ t ∈ Ico (signPoint M) 1,
      ‖(deriv (complexCharacter d).LFunction (t : ℂ)).re‖ ≤ B)
    (hendpoint : A ≤ Lreal d 1)
    (hmargin : B * (1 - signPoint M) ≤ A) :
    0 ≤ Lreal d (signPoint M) := by
  have hβlower : 19 / 20 ≤ signPoint M := signPoint_ge_nineteen_twentieths hM
  have hβpos : 0 < signPoint M := by norm_num at hβlower ⊢; linarith
  apply Lreal_signPoint_nonneg_of_margin d (by linarith) _ _ hendpoint hmargin
  · intro t ht
    exact SubOneContinuation.differentiableAt_Lreal_of_pos' d hd (hβpos.trans_le ht.1)
  · intro t ht
    rw [(SubOneContinuation.hasDerivAt_Lreal_of_pos d hd (hβpos.trans_le ht.1)).deriv]
    exact hbound t ht

#print axioms A343099.PointMVT.Lreal_average_variation_le_of_mod
#print axioms A343099.PointMVT.Lreal_average_variation_le_of_complex_bound
#print axioms A343099.PointMVT.Lreal_signPoint_nonneg_of_complex_margin

end A343099.PointMVT

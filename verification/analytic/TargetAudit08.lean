import InterfaceAudit
import ZeroSymmetry

open A343099

namespace A343099.TargetAudit08

open A343099.Consolidated.Cutoff (LargeBad)
open A343099.JacobiAbel (Lreal)

/-- Definitional expansion, including the natural ceiling and its real cast. -/
theorem signPoint_expand (M : ℝ) :
    A343099.PintzPoint.signPoint M =
      1 - 1 / Real.log ((1000 : ℝ) *
        ((⌈1000 * M * (Real.log M + 16)⌉₊ : ℕ) : ℝ)) := rfl

/-- The gap to one is exactly reciprocal-log, with no approximation or cast change. -/
theorem one_sub_signPoint (M : ℝ) :
    1 - A343099.PintzPoint.signPoint M =
      1 / Real.log ((1000 : ℝ) *
        ((⌈1000 * M * (Real.log M + 16)⌉₊ : ℕ) : ℝ)) := by
  rw [signPoint_expand]
  ring

/-- The native large-bad predicate really supplies the frozen residue modulo eight. -/
theorem largeBad_mod_eight {d : ℕ} (hd : LargeBad d) : d % 8 = 3 := hd.2.1.1

/-- On the native domain, the selected point lies in the advertised interval. -/
theorem largeBad_signPoint_range {d : ℕ} (hd : LargeBad d) :
    19 / 20 ≤ A343099.PintzPoint.signPoint (d : ℝ) ∧
      A343099.PintzPoint.signPoint (d : ℝ) < 1 := by
  have hMnat : 1000000 ≤ d := le_trans (by decide) hd.2.2.2
  have hM : (1000000 : ℝ) ≤ (d : ℝ) := by exact_mod_cast hMnat
  exact ⟨A343099.PintzPoint.signPoint_ge_nineteen_twentieths hM,
    A343099.PintzPoint.signPoint_lt_one (by linarith)⟩

#print axioms signPoint_expand
#print axioms one_sub_signPoint
#print axioms largeBad_mod_eight
#print axioms largeBad_signPoint_range

-- Exact native conditional interfaces; these are checks, not new wrappers or sign proofs.
#check @A343099.PintzCutoff.lOneLower_of_pintzPoint
#check @A343099.PointClosure.target_of_pintzPoint
#check @A343099.PointClosure.registered_of_pintzPoint
#check @A343099.StatementAudit.target_matches_registration
#check @A343099.StatementAudit.representation_implies_domain
#print axioms A343099.PintzCutoff.lOneLower_of_pintzPoint
#print axioms A343099.PointClosure.target_of_pintzPoint
#print axioms A343099.PointClosure.registered_of_pintzPoint
#print axioms A343099.StatementAudit.target_matches_registration
#print axioms A343099.StatementAudit.representation_implies_domain

-- The committed analytic object is complex differentiable; only real continuity of Lreal
-- and its positive-real identity are presently declared in the native continuation module.
#check @DirichletCharacter.differentiable_LFunction
#check @A343099.JacobiCharacter.continuous_real_line
#check @A343099.SubOneContinuation.Lreal_eq_LFunction_complex_of_pos
#check @A343099.SubOneContinuation.continuousOn_Lreal_Ioi
#print axioms A343099.SubOneContinuation.Lreal_eq_LFunction_complex_of_pos
#print axioms A343099.SubOneContinuation.continuousOn_Lreal_Ioi

-- Primitive self-duality and the functional-equation zero reflection have distinct scopes.
#check @A343099.ZeroSymmetry.isQuadratic_primitiveCharacter
#check @A343099.ZeroSymmetry.inv_primitiveCharacter
#check @A343099.ZeroSymmetry.LFunction_zero_one_sub
#check @A343099.ZeroSymmetry.LFunction_zero_iff_one_sub
#check @A343099.ZeroSymmetry.Lreal_zero_iff_one_sub
#print axioms A343099.ZeroSymmetry.inv_primitiveCharacter
#print axioms A343099.ZeroSymmetry.LFunction_zero_one_sub
#print axioms A343099.ZeroSymmetry.Lreal_zero_iff_one_sub

-- The local reduction names are the four-obligation versions, not upstream mod-16 H1/H2.
#check @OMA.R_oeis_a343099_R1.H1
#check @OMA.R_oeis_a343099_R1.H2
#check @OMA.R_oeis_a343099_R1.H3
#check @OMA.R_oeis_a343099_R1.H4

end A343099.TargetAudit08

import PT5WallAdapter
import PT5NativeUpper
import PT5ConditionalTarget

namespace A343099.PT5.WallPremiseAudit

/-- The retired interface, retained only to certify its failure: it incorrectly
identifies the independent coordinate witness with the selected modular root.
This is NOT the interface used by the wall/Pintz assembly. -/
def RootTiedWallEquation (d : ℕ) : Prop :=
  ∀ (p r : ℕ), p.Prime → p % 2 = 1 → ¬ p ∣ r → p ∣ r ^ 2 + d →
    ∃ k c : ℤ, (c = 1 ∨ c = 2 ∨ c = 4) ∧
      (d : ℤ) * k ^ 2 + (r : ℤ) ^ 2 = c * (p : ℤ) ^ 2

/-- Exact regression: the old root-tied definition is false at the known valid
squarefree bad core `11`. All antecedents hold at `p=3, r=7`, but the integral
witness equation would require `11*k^2+49` to be both at least 49 and at most 36. -/
theorem not_rootTiedWallEquation_eleven : ¬ RootTiedWallEquation 11 := by
  intro h
  obtain ⟨k, c, hc, heq⟩ := h 3 7 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have hk : 0 ≤ (11 : ℤ) * k ^ 2 := by positivity
  rcases hc with rfl | rfl | rfl <;> norm_num at heq <;> nlinarith

/-- The corrected independent-witness source shape already existed as
`WallEq.WallAtZ`. Here `b=5` is not the selected modular representative `r=7`,
nor need it be. The equation is `11*1^2+5^2=4*3^2=36`. -/
theorem independent_witness_eleven_three : A343099.WallEq.WallAtZ 11 3 := by
  refine ⟨5, 1, by norm_num, by norm_num, 4, by norm_num, by norm_num⟩

/-- The repaired native `WallEquation` is definitionally the established
independent-witness interface, not a fresh substitutable target. -/
theorem wallEquation_eq_WallZ (d : ℕ) :
    WallAdapter.WallEquation d = A343099.WallEq.WallZ d := rfl

example : ¬ (3 : ℤ) ∣ (1 : ℤ) := by norm_num

#print axioms A343099.PT5.WallPremiseAudit.not_rootTiedWallEquation_eleven
#print axioms A343099.PT5.WallPremiseAudit.independent_witness_eleven_three
#print axioms A343099.PT5.WallAdapter.k_nonzero_of_not_dvd
#print axioms A343099.PT5.WallAdapter.transportInt_of_wall
#print axioms A343099.PT5.NativeUpper.upperCount_of_wall
#print axioms A343099.PT5.ConditionalTarget.target_of_wall_and_pintz_lower

end A343099.PT5.WallPremiseAudit

import StatementAudit
import Mathlib.Data.Nat.ModEq
import Mathlib.Tactic.NormNum

namespace A343099.Consolidated

open OMA.S_oeis_a343099

private theorem odd_coordinates {a b c : ℕ}
    (h : (a^2 + b^2 + c^2) % 8 = 3) :
    a % 2 = 1 ∧ b % 2 = 1 ∧ c % 2 = 1 := by
  have checked : ∀ x y z : Fin 8,
      (x.val^2 + y.val^2 + z.val^2) % 8 = 3 →
      x.val % 2 = 1 ∧ y.val % 2 = 1 ∧ z.val % 2 = 1 := by decide +kernel
  have modEight (n : ℕ) : Nat.ModEq 8 (n % 8) n := by simp [Nat.ModEq]
  have sumMod := (((modEight a).pow 2).add ((modEight b).pow 2)).add ((modEight c).pow 2)
  have hsum : ((a % 8)^2 + (b % 8)^2 + (c % 8)^2) % 8 = 3 :=
    (show ((a % 8)^2 + (b % 8)^2 + (c % 8)^2) % 8 = (a^2 + b^2 + c^2) % 8 from sumMod).trans h
  have hresult := checked ⟨a % 8, by omega⟩ ⟨b % 8, by omega⟩ ⟨c % 8, by omega⟩ hsum
  exact (by simpa only [Nat.mod_mod_of_dvd _ (by decide : 2 ∣ 8)] using hresult)

private theorem representation_of_sorted_odds {n a b c : ℕ}
    (ha : a % 2 = 1) (hb : b % 2 = 1) (hc : c % 2 = 1)
    (hab : a < b) (hbc : b < c) (hn : n = a^2 + b^2 + c^2) :
    IsSumThreeDistinctOddSquares n := by
  have ha' : a = 2 * (a / 2) + 1 := by omega
  have hb' : b = 2 * (b / 2) + 1 := by omega
  have hc' : c = 2 * (c / 2) + 1 := by omega
  refine ⟨a / 2, b / 2, c / 2, by omega, by omega, ?_⟩
  rwa [← ha', ← hb', ← hc']

/-- Integer witnesses with unequal squares give the exact registered predicate. -/
theorem representation_of_signed_squares {n : ℕ} {u v w : ℤ}
    (hmod : n % 8 = 3) (hn : (n : ℤ) = u^2 + v^2 + w^2)
    (huv : u^2 ≠ v^2) (huw : u^2 ≠ w^2) (hvw : v^2 ≠ w^2) :
    IsSumThreeDistinctOddSquares n := by
  set a := u.natAbs
  set b := v.natAbs
  set c := w.natAbs
  have square_cast (x : ℤ) : ((x.natAbs^2 : ℕ) : ℤ) = x^2 := by
    simp [sq_abs]
  have aSq : ((a^2 : ℕ) : ℤ) = u^2 := square_cast u
  have bSq : ((b^2 : ℕ) : ℤ) = v^2 := square_cast v
  have cSq : ((c^2 : ℕ) : ℤ) = w^2 := square_cast w
  have hnNat : n = a^2 + b^2 + c^2 := by
    exact_mod_cast (show (n : ℤ) = ((a^2 : ℕ) : ℤ) + ((b^2 : ℕ) : ℤ) + ((c^2 : ℕ) : ℤ) by
      rw [aSq, bSq, cSq, hn])
  obtain ⟨ha, hb, hc⟩ := odd_coordinates (hnNat ▸ hmod)
  have hab : a ≠ b := fun he => huv (by rw [← aSq, ← bSq, he])
  have hac : a ≠ c := fun he => huw (by rw [← aSq, ← cSq, he])
  have hbc : b ≠ c := fun he => hvw (by rw [← bSq, ← cSq, he])
  rcases lt_or_gt_of_ne hab with hab' | hba
  · rcases lt_or_gt_of_ne hbc with hbc' | hcb
    · exact representation_of_sorted_odds ha hb hc hab' hbc' hnNat
    · rcases lt_or_gt_of_ne hac with hac' | hca
      · exact representation_of_sorted_odds ha hc hb hac' hcb (by omega)
      · exact representation_of_sorted_odds hc ha hb hca hab' (by omega)
  · rcases lt_or_gt_of_ne hac with hac' | hca
    · exact representation_of_sorted_odds hb ha hc hba hac' (by omega)
    · rcases lt_or_gt_of_ne hbc with hbc' | hcb
      · exact representation_of_sorted_odds hb hc ha hbc' hca (by omega)
      · exact representation_of_sorted_odds hc hb ha hcb hba (by omega)

#print axioms representation_of_signed_squares

end A343099.Consolidated

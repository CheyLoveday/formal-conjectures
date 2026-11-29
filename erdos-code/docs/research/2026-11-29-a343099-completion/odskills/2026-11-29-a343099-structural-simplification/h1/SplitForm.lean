import Mathlib.Data.Nat.ModEq
import Mathlib.Data.Nat.Prime.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

namespace A343099.H1SplitForm

/-- A nonzero root strictly below the split-prime threshold gives a primitive
    form `[q,b,c]` of discriminant `-d` in the strict reduced region. -/
theorem strict_form_of_split_root (d q r : ℕ) (hd : d % 8 = 3)
    (hq : q.Prime) (hqOdd : q % 2 = 1) (hsize : 4 * q^2 < d)
    (hr0 : 0 < r) (hrq : r < q) (hroot : (r^2 + d) % q = 0) :
    ∃ b c : ℕ, 0 < b ∧ b < q ∧ q < c ∧ b % 2 = 1 ∧
      b^2 + d = 4 * q * c ∧ Nat.gcd q (Nat.gcd b c) = 1 := by
  let b := if r % 2 = 1 then r else q - r
  have bProperties : 0 < b ∧ b < q ∧ b % 2 = 1 := by
    by_cases hrOdd : r % 2 = 1
    · simp [b, hrOdd, hr0, hrq]
    · simp only [b, hrOdd, ite_false]
      omega
  obtain ⟨hb0, hbq, hbOdd⟩ := bProperties
  have rootOfB : (b^2 + d) % q = 0 := by
    have hmod : Nat.ModEq q (b^2) (r^2) := by
      by_cases hrOdd : r % 2 = 1
      · rw [show b = r by simp [b, hrOdd]]
      · simp only [b, hrOdd, ite_false]
        apply Nat.modEq_iff_dvd.mpr
        refine ⟨2 * (r : ℤ) - q, ?_⟩
        push_cast [Nat.cast_sub hrq.le]
        ring
    exact (show (b^2 + d) % q = (r^2 + d) % q from hmod.add_right d).trans hroot
  have formMod4 : (b^2 + d) % 4 = 0 := by
    have hd4 : d % 4 = 3 := by omega
    have hb4 : b % 4 = 1 ∨ b % 4 = 3 := by omega
    rw [Nat.add_mod, Nat.pow_mod, hd4]
    rcases hb4 with hb4 | hb4 <;> norm_num [hb4]
  have hcop : Nat.Coprime 4 q := by
    have h2 : Nat.Coprime 2 q := Nat.prime_two.coprime_iff_not_dvd.mpr (by omega)
    exact h2.pow_left 2
  obtain ⟨c, hc⟩ := hcop.mul_dvd_of_dvd_of_dvd
    (Nat.dvd_of_mod_eq_zero formMod4) (Nat.dvd_of_mod_eq_zero rootOfB)
  have hqc : q < c := by
    by_contra! h
    have hmul := Nat.mul_le_mul_left (4 * q) h
    nlinarith only [hsize, hmul, hc, Nat.zero_le (b^2)]
  have hqb : Nat.Coprime q b :=
    hq.coprime_iff_not_dvd.mpr (fun h => (not_le_of_gt hbq) (Nat.le_of_dvd hb0 h))
  have hprimitive := hqb.coprime_dvd_right (Nat.gcd_dvd_left b c)
  exact ⟨b, c, hb0, hbq, hqc, hbOdd, hc, hprimitive⟩

#print axioms strict_form_of_split_root

end A343099.H1SplitForm

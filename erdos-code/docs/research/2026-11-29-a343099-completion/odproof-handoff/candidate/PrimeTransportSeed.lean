import LegendreThreeSquares
import SignedRepresentation
import Mathlib.NumberTheory.LegendreSymbol.QuadraticReciprocity

namespace A343099.PrimeTransport

/-- The squarefree bad case yields a primitive repeated-coordinate seed. -/
theorem repeated_seed {d : ℕ} (hsf : Squarefree d) (hbad : Bad d) :
    ∃ a b : ℕ, a % 2 = 1 ∧ b % 2 = 1 ∧ a.Coprime b ∧ d = 2 * a ^ 2 + b ^ 2 := by
  obtain ⟨x, y, z, hsum⟩ :=
    (ThreeSquares.sum_three_squares_nat_iff d).2 (by
      rintro ⟨a, b, rfl⟩
      cases a with
      | zero =>
        have hmod := hbad.1
        simp at hmod
      | succ a =>
        have hfour : 4 ∣ 4 ^ (a + 1) * (8 * b + 7) := by
          exact dvd_mul_of_dvd_left (dvd_pow_self 4 (by omega)) _
        obtain ⟨k, hk⟩ := hfour
        have hmod := hbad.1
        omega)
  have hrepeat : ∃ a b : ℕ, d = 2 * a ^ 2 + b ^ 2 := by
    by_cases hxy : x ^ 2 = y ^ 2
    · exact ⟨x, z, by omega⟩
    by_cases hxz : x ^ 2 = z ^ 2
    · exact ⟨x, y, by omega⟩
    by_cases hyz : y ^ 2 = z ^ 2
    · exact ⟨y, x, by omega⟩
    exact False.elim (hbad.2 (Consolidated.representation_of_signed_squares hbad.1
      (u := (x : ℤ)) (v := (y : ℤ)) (w := (z : ℤ)) (by exact_mod_cast hsum.symm)
      (by exact_mod_cast hxy) (by exact_mod_cast hxz) (by exact_mod_cast hyz)))
  obtain ⟨a, b, hab⟩ := hrepeat
  have table : ∀ u v : Fin 8, (2 * u.val ^ 2 + v.val ^ 2) % 8 = 3 →
      u.val % 2 = 1 ∧ v.val % 2 = 1 := by decide
  have hm (n : ℕ) : Nat.ModEq 8 (n % 8) n := by simp [Nat.ModEq]
  have hh := ((Nat.ModEq.refl 2).mul ((hm a).pow 2)).add ((hm b).pow 2)
  have hreduced : (2 * (a % 8) ^ 2 + (b % 8) ^ 2) % 8 = 3 :=
    (show _ = (2 * a ^ 2 + b ^ 2) % 8 from hh).trans (hab ▸ hbad.1)
  have hparity := table ⟨a % 8, by omega⟩ ⟨b % 8, by omega⟩ hreduced
  have hodd : a % 2 = 1 ∧ b % 2 = 1 := by
    simpa only [Nat.mod_mod_of_dvd _ (by decide : 2 ∣ 8)] using hparity
  have ha : (Nat.gcd a b) ^ 2 ∣ a ^ 2 := pow_dvd_pow_of_dvd (Nat.gcd_dvd_left a b) 2
  have hb : (Nat.gcd a b) ^ 2 ∣ b ^ 2 := pow_dvd_pow_of_dvd (Nat.gcd_dvd_right a b) 2
  have hdiv : (Nat.gcd a b) * (Nat.gcd a b) ∣ d := by
    rw [hab, ← pow_two]
    exact dvd_add (dvd_mul_of_dvd_right ha _) hb
  have hp : a.Coprime b := Nat.isUnit_iff.mp (hsf _ hdiv)
  exact ⟨a, b, hodd.1, hodd.2, hp, hab⟩

/-- Every prime factor of a squarefree bad core is 1 or 3 modulo eight. -/
theorem support_of_bad {d : ℕ} (hsf : Squarefree d) (hbad : Bad d) :
    ∀ p : ℕ, p.Prime → p ∣ d → p % 8 = 1 ∨ p % 8 = 3 := by
  obtain ⟨a, b, _, _, hab, hsum⟩ := repeated_seed hsf hbad
  intro p hp hpd
  have hp2 : p ≠ 2 := by
    intro he
    subst p
    have hd2 := Nat.mod_eq_zero_of_dvd hpd
    have hm := hbad.1
    omega
  letI : Fact p.Prime := ⟨hp⟩
  have hd : (d : ZMod p) = 0 := (ZMod.natCast_eq_zero_iff d p).mpr hpd
  have hsumZ : 2 * (a : ZMod p) ^ 2 + (b : ZMod p) ^ 2 = 0 := by
    have hcast := congrArg (fun n : ℕ => (n : ZMod p)) hsum
    push_cast at hcast
    rw [hd] at hcast
    exact hcast.symm
  have ha : (a : ZMod p) ≠ 0 := by
    intro ha
    have hb2 : (b : ZMod p) ^ 2 = 0 := by simpa [ha] using hsumZ
    have hb : (b : ZMod p) = 0 := by simpa using hb2
    have hpa := (ZMod.natCast_eq_zero_iff a p).mp ha
    have hpb := (ZMod.natCast_eq_zero_iff b p).mp hb
    exact hp.not_dvd_one (hab.gcd_eq_one ▸ Nat.dvd_gcd hpa hpb)
  apply (ZMod.exists_sq_eq_neg_two_iff hp2).mp
  refine ⟨(b : ZMod p) / (a : ZMod p), ?_⟩
  rw [← pow_two, div_pow, eq_comm, div_eq_iff (pow_ne_zero _ ha)]
  linear_combination hsumZ

end A343099.PrimeTransport

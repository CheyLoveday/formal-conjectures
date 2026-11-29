/-
A343099.RootDensity: prime and prime-power root counts (the archive's `LocalRootCounts`).
-/
import LocalRoots
import PrimePowerRoots

namespace A343099.RootDensity

open scoped BigOperators

/-! ### Polynomials respect congruences -/

theorem poly_modEq {d m r a : ℕ} (h : r ≡ a [MOD m]) : poly d r ≡ poly d a [MOD m] := by
  have h2 : r ^ 2 ≡ a ^ 2 [MOD m] := h.pow 2
  have hsum : r ^ 2 + r ≡ a ^ 2 + a [MOD m] := h2.add h
  have hc : (d + 1) / 4 ≡ (d + 1) / 4 [MOD m] := Nat.ModEq.refl _
  unfold poly
  exact hsum.add hc

theorem dvd_of_modEq {m x y : ℕ} (h : x ≡ y [MOD m]) : m ∣ x ↔ m ∣ y := by
  rw [Nat.dvd_iff_mod_eq_zero, Nat.dvd_iff_mod_eq_zero, ← h]

/-! ### No roots modulo an even modulus, and at ramified prime powers -/

theorem residues_card_eq_zero_of_even (d m : ℕ) (hd : d % 8 = 3) (hm : 2 ∣ m) :
    (residues d m).card = 0 := by
  rw [residues_eq_poly, Finset.card_eq_zero, Finset.filter_eq_empty_iff]
  intro r _ hdiv
  have h2 : 2 ∣ poly d r := hm.trans hdiv
  have hodd := poly_odd d hd r
  omega

theorem residues_card_two_pow (d k : ℕ) (hd : d % 8 = 3) (hk : 0 < k) :
    (residues d (2 ^ k)).card = 0 :=
  residues_card_eq_zero_of_even d _ hd (dvd_pow_self 2 hk.ne')

theorem residues_card_ramified_pow (d p k : ℕ) (hsf : Squarefree d) (hd : d % 8 = 3)
    (hp : p.Prime) (hodd : p % 2 = 1) (hpd : p ∣ d) (hk : 2 ≤ k) :
    (residues d (p ^ k)).card = 0 := by
  rw [residues_eq_poly, Finset.card_eq_zero, Finset.filter_eq_empty_iff]
  intro r _ hdiv
  exact no_root_at_ramified_square hsf hd hp hpd r (dvd_trans (pow_dvd_pow p hk) hdiv)

/-! ### The prime root count: `rho(p) = 1 + chi(p)` -/

theorem isSquare_cast_iff (d p : ℕ) :
    IsSquare ((↑(-(d : ℤ)) : ZMod p)) ↔ IsSquare (-(d : ZMod p)) := by
  have h : ((↑(-(d : ℤ)) : ZMod p)) = -(d : ZMod p) := by push_cast; ring
  rw [h]

theorem if_isSquare_cast (d p : ℕ) [hp : Fact p.Prime] (hpd : ¬ p ∣ d) :
    ((if IsSquare (-(d : ZMod p)) then 2 else 0 : ℕ) : ℤ) = 1 + legendreSym p (-(d : ℤ)) := by
  have hcast : ((↑(-(d : ℤ)) : ZMod p)) = -(d : ZMod p) := by push_cast; ring
  have hd0 : (d : ZMod p) ≠ 0 := by
    intro h
    apply hpd
    have h' : ((d : ℤ) : ZMod p) = 0 := by push_cast; exact h
    exact_mod_cast (ZMod.intCast_zmod_eq_zero_iff_dvd (d : ℤ) p).mp h'
  by_cases hs : IsSquare (-(d : ZMod p))
  · have hone : legendreSym p (-(d : ℤ)) = 1 := by
      refine (legendreSym.eq_one_iff p ?_).2 ?_
      · rw [hcast]; intro h; exact hd0 (neg_eq_zero.mp h)
      · rw [hcast]; exact hs
    rw [if_pos hs, hone]; norm_num
  · have hneg : legendreSym p (-(d : ℤ)) = -1 := by
      refine (legendreSym.eq_neg_one_iff p).2 ?_
      rw [hcast]; exact hs
    rw [if_neg hs, hneg]; norm_num

theorem residues_card_prime (d p : ℕ) (hd : d % 8 = 3) [hp : Fact p.Prime] (hodd : p % 2 = 1) :
    ((residues d p).card : ℤ) = 1 + jacobiSym (p : ℤ) d := by
  have hp2 : p ≠ 2 := by rintro rfl; norm_num at hodd
  haveI : NeZero p := ⟨hp.out.ne_zero⟩
  by_cases hpd : p ∣ d
  · rw [ramified_residues hd hp.out hodd hpd, Finset.card_singleton]
    have hchi : jacobiSym (p : ℤ) d = 0 := by
      refine jacobiSym.eq_zero_iff.mpr ⟨by omega, ?_⟩
      have h : (p : ℤ).gcd (d : ℤ) = (Nat.gcd p d : ℕ) := by
        rw [Int.gcd_eq_natAbs, Int.natAbs_natCast, Int.natAbs_natCast]
      rw [h, Nat.gcd_eq_left hpd]
      exact hp.out.ne_one
    rw [hchi]; norm_num
  · have hcount : (residues d p).card = (if IsSquare (-(d : ZMod p)) then 2 else 0) := by
      rw [card_residues_eq_sq_roots d p hd hodd]
      exact card_sq_roots_field (a := -(d : ZMod p)) hp2 (by
        intro h
        exact hpd (by
          have h' : ((d : ℤ) : ZMod p) = 0 := by push_cast at h ⊢; linear_combination -h
          exact_mod_cast (ZMod.intCast_zmod_eq_zero_iff_dvd (d : ℤ) p).mp h'))
    rw [hcount, if_isSquare_cast d p hpd, jacobiSym_eq_legendreSym_neg d p hd hp2]

end A343099.RootDensity

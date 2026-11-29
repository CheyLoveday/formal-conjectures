/-
A343099.RootDensity: local root counts and the CRT/multiplicativity substrate.
-/
import RootDensityCore
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol

namespace A343099.RootDensity

open scoped BigOperators

theorem two_mul_inv_two (m : ℕ) [NeZero m] (hodd : m % 2 = 1) :
    (2 : ZMod m) * (↑((m + 1) / 2) : ZMod m) = 1 := by
  have hnat : 2 * ((m + 1) / 2) = m + 1 := by omega
  have h : ((2 * ((m + 1) / 2) : ℕ) : ZMod m) = 1 := by
    rw [hnat, Nat.cast_add, Nat.cast_one, ZMod.natCast_self, zero_add]
  push_cast at h
  exact h

theorem isUnit_two_zmod (m : ℕ) [NeZero m] (hodd : m % 2 = 1) : IsUnit (2 : ZMod m) := by
  have h1 := two_mul_inv_two m hodd
  have h2 : (↑((m + 1) / 2) : ZMod m) * 2 = 1 := by rw [mul_comm, h1]
  exact ⟨⟨2, (↑((m + 1) / 2) : ZMod m), h1, h2⟩, rfl⟩

theorem isUnit_four_zmod (m : ℕ) [NeZero m] (hodd : m % 2 = 1) : IsUnit (4 : ZMod m) := by
  have h := (isUnit_two_zmod m hodd).mul (isUnit_two_zmod m hodd)
  have h24 : (2 : ZMod m) * 2 = 4 := by norm_num
  rwa [h24] at h

theorem four_mul_eq_zero (m : ℕ) [NeZero m] (hodd : m % 2 = 1) (x : ZMod m) :
    (4 : ZMod m) * x = 0 ↔ x = 0 := by
  constructor
  · intro h
    obtain ⟨u, hu⟩ := isUnit_four_zmod m hodd
    have h' : (u : ZMod m) * x = 0 := by rw [hu]; exact h
    have hc := congrArg (fun z => (↑u⁻¹ : ZMod m) * z) h'
    simp only [mul_zero] at hc
    rwa [← mul_assoc, Units.inv_mul, one_mul] at hc
  · intro h; rw [h, mul_zero]

theorem poly_cast_eq (d r m : ℕ) (hd : d % 8 = 3) :
    (4 : ZMod m) * (poly d r : ZMod m) = (2 * (r : ZMod m) + 1) ^ 2 + (d : ZMod m) := by
  have h := four_mul_poly d r hd
  have hcast := congrArg (fun x : ℕ => (x : ZMod m)) h
  push_cast at hcast
  exact hcast

theorem card_residues_eq_sq_roots (d m : ℕ) [NeZero m] (hd : d % 8 = 3) (hodd : m % 2 = 1) :
    (residues d m).card =
      ((Finset.univ : Finset (ZMod m)).filter (fun y => y ^ 2 = -(d : ZMod m))).card := by
  rw [residues_eq_poly]
  refine Finset.card_bij
    (fun (r : ℕ) (_ : r ∈ (Finset.range m).filter (fun r => m ∣ poly d r)) =>
      2 * (r : ZMod m) + 1) ?_ ?_ ?_
  · intro r hr
    obtain ⟨hrm, hdiv⟩ := Finset.mem_filter.mp hr
    simp only [Finset.mem_filter, Finset.mem_univ, true_and]
    have hz : (poly d r : ZMod m) = 0 := by
      have h1 : ((poly d r : ℤ) : ZMod m) = 0 := by
        rw [ZMod.intCast_zmod_eq_zero_iff_dvd]
        exact_mod_cast hdiv
      simpa using h1
    have hsq := poly_cast_eq d r m hd
    rw [hz, mul_zero] at hsq
    linear_combination -hsq
  · intro r hr r' hr' heq
    obtain ⟨hrm, -⟩ := Finset.mem_filter.mp hr
    obtain ⟨hr'm, -⟩ := Finset.mem_filter.mp hr'
    have h2 : (2 : ZMod m) * ((r : ZMod m) - (r' : ZMod m)) = 0 := by
      linear_combination heq
    have hinv := two_mul_inv_two m hodd
    have hzero : (r : ZMod m) - (r' : ZMod m) = 0 := by
      have hc := congrArg (fun z => (↑((m + 1) / 2) : ZMod m) * z) h2
      simp only [mul_zero] at hc
      rw [← mul_assoc, mul_comm (↑((m + 1) / 2) : ZMod m) (2 : ZMod m), hinv, one_mul] at hc
      exact hc
    have hcast : (r : ZMod m) = (r' : ZMod m) := sub_eq_zero.mp hzero
    have hv := congrArg ZMod.val hcast
    rw [ZMod.val_natCast_of_lt (Finset.mem_range.mp hrm),
      ZMod.val_natCast_of_lt (Finset.mem_range.mp hr'm)] at hv
    exact hv
  · intro y hy
    simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hy
    have hinv := two_mul_inv_two m hodd
    let r : ℕ := ((↑((m + 1) / 2) : ZMod m) * (y - 1)).val
    have hval : (r : ZMod m) = (↑((m + 1) / 2) : ZMod m) * (y - 1) := ZMod.natCast_zmod_val _
    have hshift : 2 * ((↑((m + 1) / 2) : ZMod m) * (y - 1)) + 1 = y := by
      calc 2 * ((↑((m + 1) / 2) : ZMod m) * (y - 1)) + 1
          = ((2 : ZMod m) * (↑((m + 1) / 2) : ZMod m)) * (y - 1) + 1 := by ring
        _ = 1 * (y - 1) + 1 := by rw [hinv]
        _ = y := by ring
    refine ⟨r, ?_, ?_⟩
    · refine Finset.mem_filter.mpr ⟨Finset.mem_range.mpr (ZMod.val_lt _), ?_⟩
      have hpoly : (4 : ZMod m) * (poly d r : ZMod m) = 0 := by
        rw [poly_cast_eq d r m hd, hval, hshift, hy]
        ring
      have hz := (four_mul_eq_zero m hodd _).mp hpoly
      have h1 : ((poly d r : ℤ) : ZMod m) = 0 := by simpa using hz
      rw [ZMod.intCast_zmod_eq_zero_iff_dvd] at h1
      exact_mod_cast h1
    · rw [hval]
      exact hshift

theorem card_sq_roots_field {p : ℕ} [hp : Fact p.Prime] (hp2 : p ≠ 2) {a : ZMod p}
    (ha : a ≠ 0) :
    ((Finset.univ : Finset (ZMod p)).filter (fun y => y ^ 2 = a)).card =
      if IsSquare a then 2 else 0 := by
  classical
  have h2ne : (2 : ZMod p) ≠ 0 := by
    intro hzero
    have hzero' : (((2 : ℤ)) : ZMod p) = 0 := by push_cast; exact hzero
    have hdvd : (p : ℤ) ∣ 2 := (ZMod.intCast_zmod_eq_zero_iff_dvd (2 : ℤ) p).mp hzero'
    have hle : p ≤ 2 := by exact_mod_cast Int.le_of_dvd (by norm_num) hdvd
    have := hp.out.two_le
    omega
  by_cases hs : IsSquare a
  · rw [if_pos hs]
    obtain ⟨y₀, hy₀⟩ := hs
    have hy02 : y₀ ^ 2 = a := by rw [pow_two]; exact hy₀.symm
    have hy0 : y₀ ≠ 0 := by
      rintro rfl
      rw [pow_two, mul_zero] at hy02
      exact ha hy02.symm
    have hne : y₀ ≠ -y₀ := by
      intro h
      have hh : y₀ + y₀ = 0 := by nth_rewrite 1 [h]; exact neg_add_cancel y₀
      have h2 : (2 : ZMod p) * y₀ = 0 := by
        calc (2 : ZMod p) * y₀ = y₀ + y₀ := by ring
          _ = 0 := hh
      rcases mul_eq_zero.mp h2 with h' | h'
      · exact h2ne h'
      · exact hy0 h'
    have hset : (Finset.univ.filter (fun y : ZMod p => y ^ 2 = a)) = {y₀, -y₀} := by
      ext y
      simp only [Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_insert,
        Finset.mem_singleton]
      constructor
      · intro hy
        have h : (y - y₀) * (y + y₀) = 0 := by linear_combination hy - hy02
        rcases mul_eq_zero.mp h with h' | h'
        · left; linear_combination h'
        · right; linear_combination h'
      · rintro (rfl | h)
        · exact hy02
        · rw [h, neg_sq]; exact hy02
    rw [hset, Finset.card_eq_two]
    exact ⟨y₀, -y₀, hne, rfl⟩
  · rw [if_neg hs]
    have hempty : (Finset.univ.filter (fun y : ZMod p => y ^ 2 = a)) = ∅ := by
      rw [Finset.filter_eq_empty_iff]
      intro y _ hy
      exact hs ⟨y, by rw [pow_two] at hy; exact hy.symm⟩
    rw [hempty, Finset.card_empty]

theorem jacobiSym_eq_legendreSym_neg (d p : ℕ) (hd : d % 8 = 3) [hp : Fact p.Prime] (hp2 : p ≠ 2) :
    jacobiSym (p : ℤ) d = legendreSym p (-(d : ℤ)) := by
  have hdodd : Odd d := by rw [Nat.odd_iff]; omega
  have hpodd : Odd p := hp.out.odd_of_ne_two hp2
  have hd4 : d % 4 = 3 := by omega
  have hbridge : jacobiSym (d : ℤ) p = legendreSym p (d : ℤ) :=
    (jacobiSym.legendreSym.to_jacobiSym p (d : ℤ)).symm
  have hneg : legendreSym p (-(d : ℤ)) = ZMod.χ₄ p * legendreSym p (d : ℤ) :=
    legendreSym.at_neg hp2 (d : ℤ)
  rw [hneg, ← hbridge]
  rcases Nat.odd_mod_four_iff.mp (Nat.odd_iff.mp hpodd) with h | h
  · rw [ZMod.χ₄_nat_one_mod_four h, one_mul]
    exact jacobiSym.quadratic_reciprocity_one_mod_four h hdodd
  · rw [ZMod.χ₄_nat_three_mod_four h, neg_one_mul]
    exact jacobiSym.quadratic_reciprocity_three_mod_four h hd4

end A343099.RootDensity

/-
A343099.RootDensity: lifting simple roots to prime powers (Hensel step).
-/
import LocalRoots2

namespace A343099.RootDensity

open scoped BigOperators

theorem two_mul_add_one_not_dvd {d p r : ℕ} (hd : d % 8 = 3) (hpd : ¬ p ∣ d) {k : ℕ}
    (hk : 0 < k) (hdiv : p ^ k ∣ poly d r) : ¬ p ∣ 2 * r + 1 := by
  intro h
  apply hpd
  have hpk : p ∣ poly d r := dvd_trans (dvd_pow_self p hk.ne') hdiv
  have h4 : p ∣ 4 * poly d r := dvd_mul_of_dvd_right hpk 4
  have hsq : p ∣ (2 * r + 1) ^ 2 := by rw [pow_two]; exact h.mul_right _
  have hsum : p ∣ (2 * r + 1) ^ 2 + d := by
    rw [← four_mul_poly d r hd]; exact h4
  exact (Nat.dvd_add_iff_right hsq).mpr hsum

/-- Two roots of `poly d` modulo `p^k` that agree modulo `p` are equal. -/
theorem poly_root_inj {d p k r r' : ℕ} (hd : d % 8 = 3) (hp : p.Prime) (hodd : p % 2 = 1)
    (hpd : ¬ p ∣ d) (hk : 0 < k) (hr : r < p ^ k) (hr' : r' < p ^ k)
    (hdvd : p ^ k ∣ poly d r) (hdvd' : p ^ k ∣ poly d r') (hmod : r % p = r' % p) : r = r' := by
  have hpz : p ≠ 0 := hp.ne_zero
  haveI : NeZero (p ^ k) := ⟨pow_ne_zero k hpz⟩
  haveI : NeZero p := ⟨hpz⟩
  -- squares of the shifts are `-d` in `ZMod (p^k)`
  have hsq : ∀ x : ℕ, p ^ k ∣ poly d x → (2 * (x : ZMod (p ^ k)) + 1) ^ 2 = -(d : ZMod (p ^ k)) := by
    intro x hx
    have hz : (poly d x : ZMod (p ^ k)) = 0 := by
      have h1 : ((poly d x : ℤ) : ZMod (p ^ k)) = 0 := by
        rw [ZMod.intCast_zmod_eq_zero_iff_dvd]; exact_mod_cast hx
      simpa using h1
    have h2 := poly_cast_eq d x (p ^ k) hd
    rw [hz, mul_zero] at h2
    linear_combination -h2
  have h4 : (4 : ZMod (p ^ k)) * ((r : ZMod (p ^ k)) - r') * ((r : ZMod (p ^ k)) + r' + 1) = 0 := by
    have h1 := hsq r hdvd
    have h2 := hsq r' hdvd'
    linear_combination h1 - h2
  -- the shift sum is a unit
  have hsimple := two_mul_add_one_not_dvd hd hpd hk hdvd
  have hmodEq : r ≡ r' [MOD p] := hmod
  have hshift : ¬ p ∣ r + r' + 1 := by
    have h2 : r + r' + 1 ≡ 2 * r + 1 [MOD p] := by
      have h' : r' ≡ r [MOD p] := hmodEq.symm
      have := h'.add (Nat.ModEq.refl (r + 1))
      calc r + r' + 1 = r' + (r + 1) := by ring
        _ ≡ r + (r + 1) [MOD p] := this
        _ = 2 * r + 1 := by ring
    exact fun h => hsimple ((dvd_of_modEq h2).mp h)
  have hunit : IsUnit ((r : ZMod (p ^ k)) + r' + 1) := by
    have hcast : ((r : ZMod (p ^ k)) + r' + 1) = ((r + r' + 1 : ℕ) : ZMod (p ^ k)) := by
      push_cast; ring
    rw [hcast, ZMod.isUnit_iff_coprime]
    exact ((hp.coprime_iff_not_dvd.mpr hshift).pow_left k).symm
  have hoddk : p ^ k % 2 = 1 := by rw [Nat.pow_mod, hodd, one_pow]; norm_num
  have h4u : IsUnit (4 : ZMod (p ^ k)) := isUnit_four_zmod _ hoddk
  have hzero : (r : ZMod (p ^ k)) - (r' : ZMod (p ^ k)) = 0 := by
    obtain ⟨u, hu⟩ := hunit
    obtain ⟨v, hv⟩ := h4u
    have h1 : ((v : ZMod (p ^ k)) * (u : ZMod (p ^ k))) * ((r : ZMod (p ^ k)) - r') = 0 := by
      calc ((v : ZMod (p ^ k)) * (u : ZMod (p ^ k))) * ((r : ZMod (p ^ k)) - r')
          = (4 : ZMod (p ^ k)) * ((r : ZMod (p ^ k)) - r') * ((r : ZMod (p ^ k)) + r' + 1) := by
            rw [hv, hu]; ring
        _ = 0 := h4
    obtain ⟨w, hw⟩ := v.isUnit.mul u.isUnit
    have h2 := congrArg (fun z => (↑w⁻¹ : ZMod (p ^ k)) * z) h1
    simp only [mul_zero] at h2
    rw [← hw, ← mul_assoc, Units.inv_mul, one_mul] at h2
    exact h2
  have heq : (r : ZMod (p ^ k)) = (r' : ZMod (p ^ k)) := sub_eq_zero.mp hzero
  have hv := congrArg ZMod.val heq
  rw [ZMod.val_natCast_of_lt hr, ZMod.val_natCast_of_lt hr'] at hv
  exact hv


theorem poly_cast_int {d x : ℕ} : (poly d x : ℤ) = (x : ℤ) ^ 2 + (x : ℤ) + ((d + 1) / 4 : ℤ) := by
  unfold poly
  push_cast
  ring

/-- Every root modulo `p` lifts to a root modulo `p^k` (`k > 0`), because the roots are simple
when `p ∤ d`. -/
theorem exists_root_lift {d p k a : ℕ} (hd : d % 8 = 3) (hp : p.Prime) (hodd : p % 2 = 1)
    (hpd : ¬ p ∣ d) (hk : 0 < k) (ha : p ∣ poly d a) :
    ∃ r : ℕ, r < p ^ k ∧ p ^ k ∣ poly d r ∧ r % p = a % p := by
  have hp2 : ¬ ((p : ℤ) ∣ 2 * (a : ℤ) + 1) := by
    intro h
    apply hpd
    have h4 : (p : ℤ) ∣ 4 * (poly d a : ℤ) := by
      have : (p : ℤ) ∣ (poly d a : ℤ) := by exact_mod_cast ha
      exact dvd_mul_of_dvd_right this 4
    have hsq : (p : ℤ) ∣ (2 * (a : ℤ) + 1) ^ 2 := by rw [pow_two]; exact h.mul_right _
    have h4eq : 4 * (poly d a : ℤ) = (2 * (a : ℤ) + 1) ^ 2 + (d : ℤ) := by
      have h := four_mul_poly d a hd
      have hc := congrArg (fun x : ℕ => (x : ℤ)) h
      push_cast at hc
      exact hc
    have hsum : (p : ℤ) ∣ (2 * (a : ℤ) + 1) ^ 2 + (d : ℤ) := by
      rw [← h4eq]; exact h4
    have hdvd : (p : ℤ) ∣ ((2 * (a : ℤ) + 1) ^ 2 + (d : ℤ)) - (2 * (a : ℤ) + 1) ^ 2 :=
      dvd_sub hsum hsq
    have : (p : ℤ) ∣ (d : ℤ) := by simpa using hdvd
    exact_mod_cast this
  have hroot : (p : ℤ) ∣ (a : ℤ) ^ 2 + (a : ℤ) + ((d + 1) / 4 : ℤ) := by
    rw [← poly_cast_int (d := d) (x := a)]
    exact_mod_cast ha
  obtain ⟨s, hsa, hsdiv⟩ := lift_root_to_prime_power hp ((d + 1) / 4 : ℤ) (a : ℤ) hroot hp2 k hk
  set m : ℤ := (p : ℤ) ^ k with hm
  have hmpos : 0 < m := by rw [hm]; exact pow_pos (by exact_mod_cast hp.pos) k
  have hs2nonneg : 0 ≤ s % m := Int.emod_nonneg s (ne_of_gt hmpos)
  have hcong : (s % m) ≡ s [ZMOD m] := by
    rw [Int.ModEq, Int.emod_emod]
  refine ⟨(s % m).toNat, ?_, ?_, ?_⟩
  · -- bound
    have hlt : s % m < m := Int.emod_lt_of_pos s hmpos
    have hmt : ((s % m).toNat : ℤ) = s % m := Int.toNat_of_nonneg hs2nonneg
    have : ((s % m).toNat : ℤ) < ((p ^ k : ℕ) : ℤ) := by
      rw [hmt]
      calc s % m < m := hlt
        _ = ((p ^ k : ℕ) : ℤ) := by rw [hm]; push_cast; ring
    exact_mod_cast this
  · -- divisibility
    have hrcong : (((s % m).toNat : ℤ)) ≡ s [ZMOD m] := by
      have hmt : (((s % m).toNat : ℤ)) = s % m := Int.toNat_of_nonneg hs2nonneg
      rw [hmt]; exact hcong
    have hzero : s ^ 2 + s + ((d + 1) / 4 : ℤ) ≡ 0 [ZMOD m] := by
      rw [Int.modEq_zero_iff_dvd]; exact hsdiv
    have hpoly : ((poly d (s % m).toNat : ℤ)) ≡ 0 [ZMOD m] := by
      have h1 : (((s % m).toNat : ℤ)) ^ 2 + (((s % m).toNat : ℤ)) + ((d + 1) / 4 : ℤ)
          ≡ s ^ 2 + s + ((d + 1) / 4 : ℤ) [ZMOD m] :=
        ((hrcong.pow 2).add hrcong).add (Int.ModEq.refl _)
      rw [poly_cast_int]
      exact h1.trans hzero
    rw [Int.modEq_zero_iff_dvd] at hpoly
    have h2 : ((p ^ k : ℕ) : ℤ) ∣ (poly d (s % m).toNat : ℤ) := by
      have hpk : ((p : ℤ)) ^ k = ((p ^ k : ℕ) : ℤ) := by push_cast; ring
      rwa [← hpk, ← hm]
    exact_mod_cast h2
  · -- residue class
    have hpk : p ∣ p ^ k := dvd_pow_self p hk.ne'
    have h1 : (s % m) ≡ s [ZMOD (p : ℤ)] := by
      have : ((p : ℤ)) ∣ m := by rw [hm]; exact dvd_pow_self (p : ℤ) hk.ne'
      exact hcong.of_dvd this
    have h2 : s ≡ (a : ℤ) [ZMOD (p : ℤ)] := by
      obtain ⟨c, hc⟩ := hsa
      rw [Int.modEq_iff_dvd]
      exact ⟨-c, by linear_combination -hc⟩
    have h3 : (((s % m).toNat : ℤ)) ≡ (a : ℤ) [ZMOD (p : ℤ)] := by
      have hmt : (((s % m).toNat : ℤ)) = s % m := Int.toNat_of_nonneg hs2nonneg
      rw [hmt]; exact h1.trans h2
    have := Int.natCast_modEq_iff.mp h3
    simpa [Nat.ModEq] using this

/-- **Hensel step.** For an odd prime `p` with `p ∤ d`, the number of roots of `poly d`
modulo `p` is the same as modulo every positive power `p^k`. -/
theorem residues_card_prime_pow_of_not_dvd (d p k : ℕ) (hd : d % 8 = 3) [hp : Fact p.Prime]
    (hodd : p % 2 = 1) (hpd : ¬ p ∣ d) (hk : 0 < k) :
    (residues d (p ^ k)).card = (residues d p).card := by
  rw [residues_eq_poly, residues_eq_poly]
  refine Finset.card_bij (fun r _ => r % p) ?_ ?_ ?_
  · intro r hr
    obtain ⟨hrm, hdiv⟩ := Finset.mem_filter.mp hr
    have hp_dvd : p ∣ poly d r := dvd_trans (dvd_pow_self p hk.ne') hdiv
    exact Finset.mem_filter.mpr ⟨Finset.mem_range.mpr (Nat.mod_lt _ hp.out.pos),
      (dvd_of_modEq (poly_modEq (Nat.mod_modEq r p).symm)).mp hp_dvd⟩
  · intro r hr r' hr' heq
    exact poly_root_inj hd hp.out hodd hpd hk (Finset.mem_range.mp (Finset.mem_filter.mp hr).1)
      (Finset.mem_range.mp (Finset.mem_filter.mp hr').1) (Finset.mem_filter.mp hr).2
      (Finset.mem_filter.mp hr').2 heq
  · intro a ha
    obtain ⟨ham, hdiv⟩ := Finset.mem_filter.mp ha
    obtain ⟨r, hrlt, hrdvd, hrres⟩ := exists_root_lift hd hp.out hodd hpd hk hdiv
    exact ⟨r, Finset.mem_filter.mpr ⟨Finset.mem_range.mpr hrlt, hrdvd⟩,
      by rw [hrres, Nat.mod_eq_of_lt (Finset.mem_range.mp ham)]⟩

#print axioms residues_card_prime
#print axioms residues_card_prime_pow_of_not_dvd
#print axioms residues_card_two_pow
#print axioms residues_card_ramified_pow
#print axioms card_residues_eq_sq_roots
#print axioms card_sq_roots_field
#print axioms jacobiSym_eq_legendreSym_neg

end A343099.RootDensity

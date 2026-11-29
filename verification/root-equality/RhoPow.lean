import RhoPrime

namespace A343099.Recover
open scoped BigOperators

/-! ## `rho` at an odd unramified prime -/

lemma rho_prime {d p : ℕ} (hd : d % 8 = 3) (hp : p.Prime) (hp2 : p ≠ 2) (hpd : ¬ p ∣ d) :
    (rho d p : ℤ) = 1 + A343099.JacobiCharacter.chi d p := by
  letI : Fact p.Prime := ⟨hp⟩
  haveI : NeZero p := ⟨hp.ne_zero⟩
  have hnonzero : ((d : ℕ) : ZMod p) ≠ 0 := fun h => hpd ((ZMod.natCast_eq_zero_iff d p).mp h)
  have hnat : rho d p =
      (Finset.univ.filter (fun y : ZMod p => y*y = -((d:ℕ) : ZMod p))).card := by
    unfold rho
    rw [(rootSet_card d p).symm]
    exact rootSet_card_eq_sq_roots hd hp2
  have h3 : ((Finset.univ.filter (fun y : ZMod p => y*y = -((d:ℕ) : ZMod p))).card : ℤ)
      = 1 + legendreSym p (-(d:ℤ)) := by
    have hh := card_sq_roots_eq hp2 (a := -(d:ℤ)) (by
      push_cast
      exact neg_ne_zero.mpr hnonzero)
    simpa using hh
  have h4 : (1:ℤ) + legendreSym p (-(d:ℤ)) = 1 + A343099.JacobiCharacter.chi d p := by
    rw [jacobiSym.legendreSym.to_jacobiSym, chi_eq_jacobi_neg hd hp hp2]
  rw [hnat, h3, h4]

/-! ## elementary identities for the polynomial -/

lemma four_poly (d r : ℕ) (hd : d % 8 = 3) : 4 * poly d r = (2*r+1)^2 + d := by
  set c : ℕ := (d+1)/4 with hc
  have h4 : 4 * c = d + 1 := by rw [hc]; exact four_mul_c hd
  have hpoly : poly d r = r^2 + r + c := by rw [poly, hc]
  rw [hpoly]
  have key : (4 * (r^2 + r + c) : ℕ) = ((2*r+1)^2 + d : ℕ) := by
    apply Nat.cast_injective (R := ℤ)
    have h4Z : (4:ℤ) * (c:ℤ) = (d:ℤ) + 1 := by exact_mod_cast h4
    push_cast
    linear_combination h4Z
  exact key

lemma poly_intCast (d r : ℕ) :
    ((poly d r : ℕ) : ℤ) = (r:ℤ)^2 + (r:ℤ) + (((d+1)/4 : ℕ) : ℤ) := by
  unfold poly
  rw [Nat.cast_add, Nat.cast_add, Nat.cast_pow]
  try ring

lemma poly_add_sub (d : ℕ) {r s : ℕ} (h : s ≤ r) :
    poly d r = poly d s + (r - s) * (r + s + 1) := by
  have hZ : ((poly d r : ℕ) : ℤ) =
      ((poly d s : ℕ) : ℤ) + ((r:ℤ) - (s:ℤ)) * ((r:ℤ) + (s:ℤ) + 1) := by
    unfold poly; push_cast; ring
  have hcast : ((poly d s + (r - s) * (r + s + 1) : ℕ) : ℤ) =
      ((poly d s : ℕ) : ℤ) + ((r:ℤ) - (s:ℤ)) * ((r:ℤ) + (s:ℤ) + 1) := by
    rw [Nat.cast_add, Nat.cast_mul, Nat.cast_sub h]
    push_cast
    ring
  rw [← hcast] at hZ
  exact Nat.cast_injective hZ

lemma dvd_poly_sub (d : ℕ) {m r s : ℕ} (h : s ≤ r) (hr : m ∣ poly d r) (hs : m ∣ poly d s) :
    m ∣ (r - s) * (r + s + 1) := by
  rw [poly_add_sub d h] at hr
  exact (Nat.dvd_add_iff_right hs).mpr hr

lemma not_dvd_two_mul_add_one {d p r : ℕ} (hd : d % 8 = 3) (hp : p.Prime) (hpd : ¬ p ∣ d)
    (hr : p ∣ poly d r) : ¬ p ∣ 2*r + 1 := by
  intro h
  apply hpd
  have h1 : p ∣ 4 * poly d r := dvd_mul_of_dvd_right hr 4
  have h2 : p ∣ (2*r+1)^2 := by
    have hh := dvd_mul_of_dvd_left h (2*r+1)
    rwa [pow_two]
  have h3 : p ∣ (2*r+1)^2 + d := by rw [← four_poly d r hd]; exact h1
  exact (Nat.dvd_add_iff_right h2).mpr h3

lemma dvd_poly_mod {d p r : ℕ} (h : p ∣ poly d r) : p ∣ poly d (r % p) := by
  have hle : r % p ≤ r := Nat.mod_le r p
  have hsplit := poly_add_sub d hle
  have hsub : p ∣ r - r % p := by
    have hh : r - r % p = p * (r / p) := by
      have h' := Nat.div_add_mod r p
      omega
    rw [hh]; exact dvd_mul_right p _
  have hX : p ∣ (r - r % p) * (r + r % p + 1) := dvd_mul_of_dvd_left hsub _
  rw [hsplit] at h
  exact (Nat.dvd_add_iff_left hX).mpr h

lemma not_dvd_add_add_one {d p r s : ℕ} (hd : d % 8 = 3) (hp : p.Prime) (hpd : ¬ p ∣ d)
    (hr : p ∣ poly d r) (hmod : r % p = s % p) : ¬ p ∣ r + s + 1 := by
  intro hc
  have hrp : p ∣ poly d (r % p) := dvd_poly_mod hr
  have hsimple : ¬ p ∣ 2*(r % p) + 1 := not_dvd_two_mul_add_one hd hp hpd hrp
  apply hsimple
  have hrm : r % p ≤ r := Nat.mod_le r p
  have hsm : s % p ≤ s := Nat.mod_le s p
  have h1 : p ∣ (r - r % p) + (s - s % p) := by
    apply Nat.dvd_add
    · have hh : r - r % p = p * (r / p) := by
        have h' := Nat.div_add_mod r p
        omega
      rw [hh]; exact dvd_mul_right p _
    · have hh : s - s % p = p * (s / p) := by
        have h' := Nat.div_add_mod s p
        omega
      rw [hh]; exact dvd_mul_right p _
  have hsum : r + s + 1 = (2*(r % p) + 1) + ((r - r % p) + (s - s % p)) := by omega
  rw [hsum] at hc
  exact (Nat.dvd_add_iff_left h1).mpr hc

/-! ## Hensel: `rho` is constant along odd unramified prime powers -/

lemma residues_pow_card {d p k : ℕ} (hd : d % 8 = 3) (hp : p.Prime) (hp2 : p ≠ 2)
    (hpd : ¬ p ∣ d) (hk : 0 < k) :
    (A343099.RootDensity.residues d (p^k)).card = (A343099.RootDensity.residues d p).card := by
  classical
  have hp0 : 0 < p := hp.pos
  have hpk0 : 0 < p^k := pow_pos hp0 k
  refine Finset.card_bij (fun r (_ : r ∈ A343099.RootDensity.residues d (p^k)) => r % p)
    ?_ ?_ ?_
  · intro r hr
    rw [residues_eq, Finset.mem_filter, Finset.mem_range] at hr ⊢
    exact ⟨Nat.mod_lt _ hp0, dvd_poly_mod ((dvd_pow_self p hk.ne').trans hr.2)⟩
  · intro r hr s hs hmod
    rw [residues_eq, Finset.mem_filter, Finset.mem_range] at hr hs
    have hpr : p ∣ poly d r := (dvd_pow_self p hk.ne').trans hr.2
    have hcop1 : (p^k).Coprime (r + s + 1) :=
      Nat.Coprime.pow_left k (hp.coprime_iff_not_dvd.mpr (not_dvd_add_add_one hd hp hpd hpr hmod))
    have hcop2 : (p^k).Coprime (s + r + 1) := by
      rw [Nat.add_comm r s] at hcop1; exact hcop1
    rcases le_total s r with hle | hle
    · have hdiff := dvd_poly_sub d hle hr.2 hs.2
      have hdvd : p^k ∣ r - s := hcop1.dvd_of_dvd_mul_right hdiff
      have hlt : r - s < p^k := lt_of_le_of_lt (Nat.sub_le r s) hr.1
      have h0 : r - s = 0 := Nat.eq_zero_of_dvd_of_lt hdvd hlt
      omega
    · have hdiff : p^k ∣ (s - r) * (s + r + 1) := dvd_poly_sub d hle hs.2 hr.2
      have hdvd : p^k ∣ s - r := hcop2.dvd_of_dvd_mul_right hdiff
      have hlt : s - r < p^k := lt_of_le_of_lt (Nat.sub_le s r) hs.1
      have h0 : s - r = 0 := Nat.eq_zero_of_dvd_of_lt hdvd hlt
      omega
  · intro y hy
    rw [residues_eq, Finset.mem_filter, Finset.mem_range] at hy
    obtain ⟨hy_lt, hy_dvd⟩ := hy
    have hpos : (0:ℤ) < ((p^k : ℕ) : ℤ) := by exact_mod_cast hpk0
    have hroot : (p:ℤ) ∣ (y:ℤ)^2 + (y:ℤ) + (((d+1)/4 : ℕ) : ℤ) := by
      have h1 : ((p:ℤ)) ∣ ((poly d y : ℕ) : ℤ) := by exact_mod_cast hy_dvd
      rwa [poly_intCast d y] at h1
    have hsimple : ¬ ((p:ℤ)) ∣ 2*(y:ℤ) + 1 := by
      intro h
      apply not_dvd_two_mul_add_one hd hp hpd hy_dvd
      exact_mod_cast h
    obtain ⟨s, hsy, hs⟩ := A343099.RootDensity.lift_root_to_prime_power hp
      (((d+1)/4 : ℕ) : ℤ) (y:ℤ) hroot hsimple k hk
    have hnonneg : 0 ≤ s % ((p^k : ℕ) : ℤ) := Int.emod_nonneg s hpos.ne'
    have hltn : s % ((p^k : ℕ) : ℤ) < ((p^k : ℕ) : ℤ) := Int.emod_lt_of_pos s hpos
    set r : ℕ := (s % ((p^k : ℕ) : ℤ)).toNat with hrdef
    have hval : ((r : ℕ) : ℤ) = s % ((p^k : ℕ) : ℤ) := Int.toNat_of_nonneg hnonneg
    have hrlt : r < p^k := by
      have h1 : ((r:ℕ) : ℤ) < ((p^k : ℕ) : ℤ) := by rw [hval]; exact hltn
      exact_mod_cast h1
    have hmodn : ((p^k : ℕ) : ℤ) ∣ ((r:ℤ) - s) := by
      have h1 : ((p^k : ℕ) : ℤ) ∣ (s % ((p^k : ℕ) : ℤ)) - s := by
        have h2 : (s % ((p^k : ℕ) : ℤ)) - s =
            -(((p^k : ℕ) : ℤ) * (s / ((p^k : ℕ) : ℤ))) := by
          have h3 : s % ((p^k : ℕ) : ℤ) + ((p^k : ℕ) : ℤ) * (s / ((p^k : ℕ) : ℤ)) = s :=
            Int.emod_add_mul_ediv s _
          linarith [h3]
        rw [h2]
        exact dvd_neg.mpr (dvd_mul_right _ _)
      simpa [hval] using h1
    refine ⟨r, ?_, ?_⟩
    · rw [residues_eq, Finset.mem_filter, Finset.mem_range]
      refine ⟨hrlt, ?_⟩
      have hdvdZ : ((p^k : ℕ) : ℤ) ∣ (r:ℤ)^2 + (r:ℤ) + (((d+1)/4 : ℕ) : ℤ) := by
        have hdiff : ((p^k : ℕ) : ℤ) ∣
            ((r:ℤ)^2 + (r:ℤ) + (((d+1)/4 : ℕ) : ℤ)) -
              ((s:ℤ)^2 + (s:ℤ) + (((d+1)/4 : ℕ) : ℤ)) := by
          have hfac : ((r:ℤ)^2 + (r:ℤ) + (((d+1)/4 : ℕ) : ℤ)) -
              ((s:ℤ)^2 + (s:ℤ) + (((d+1)/4 : ℕ) : ℤ)) =
              ((r:ℤ) - (s:ℤ)) * ((r:ℤ) + (s:ℤ) + 1) := by ring
          rw [hfac]
          exact dvd_mul_of_dvd_left hmodn _
        have h := Int.dvd_add hs hdiff
        rwa [show ((s:ℤ)^2 + (s:ℤ) + (((d+1)/4 : ℕ) : ℤ)) +
            (((r:ℤ)^2 + (r:ℤ) + (((d+1)/4 : ℕ) : ℤ)) -
              ((s:ℤ)^2 + (s:ℤ) + (((d+1)/4 : ℕ) : ℤ))) =
            ((r:ℤ)^2 + (r:ℤ) + (((d+1)/4 : ℕ) : ℤ)) from by ring] at h
      rw [← poly_intCast d r] at hdvdZ
      exact_mod_cast hdvdZ
    · have hpk_dvd : (p:ℤ) ∣ ((p^k : ℕ) : ℤ) := by
        have h1 : p ∣ p^k := dvd_pow_self p hk.ne'
        exact_mod_cast h1
      have hpy : (p:ℤ) ∣ ((r:ℤ) - (y:ℤ)) := by
        have h2 : (p:ℤ) ∣ ((r:ℤ) - s) := hpk_dvd.trans hmodn
        have h3 := Int.dvd_add h2 hsy
        rwa [show ((r:ℤ) - s) + (s - (y:ℤ)) = (r:ℤ) - (y:ℤ) from by ring] at h3
      rcases le_total y r with hle | hle
      · have hcast : (p:ℤ) ∣ ((r - y : ℕ) : ℤ) := by
          rw [Nat.cast_sub hle]; exact hpy
        obtain ⟨c, hc⟩ := (by exact_mod_cast hcast : p ∣ r - y)
        have hc' : r - y = c * p := by rw [hc, Nat.mul_comm]
        have hr : r = y + c * p := by rw [← hc']; omega
        rw [hr, Nat.add_mul_mod_self_right, Nat.mod_eq_of_lt hy_lt]
      · have hcast : (p:ℤ) ∣ ((y - r : ℕ) : ℤ) := by
          rw [Nat.cast_sub hle, show ((y:ℤ) - (r:ℤ)) = -((r:ℤ) - (y:ℤ)) from by ring]
          exact dvd_neg.mpr hpy
        obtain ⟨c, hc⟩ := (by exact_mod_cast hcast : p ∣ y - r)
        have hc' : y - r = c * p := by rw [hc, Nat.mul_comm]
        have hyn : y = r + c * p := by rw [← hc']; omega
        rw [← Nat.mod_eq_of_lt hy_lt, hyn, Nat.add_mul_mod_self_right]

lemma rho_prime_pow {d p k : ℕ} (hd : d % 8 = 3) (hp : p.Prime) (hp2 : p ≠ 2)
    (hpd : ¬ p ∣ d) (hk : 0 < k) :
    (rho d (p^k) : ℤ) = 1 + A343099.JacobiCharacter.chi d p := by
  unfold rho
  rw [residues_pow_card hd hp hp2 hpd hk]
  exact rho_prime hd hp hp2 hpd

end A343099.Recover

/-
A343099: the normalized norm-`p` eigenline lift (PT2 with PT2.3 normalisation
discharged), assembled from the accepted components only:

* `PT22.exists_box_eigen`  : the box pigeonhole; keeps the floor bound
  `N B <= 4 * (Nat.sqrt p)^2` that resolves the `p = 3` corner of the norm-`3p`
  branch;
* `PT2Support.exists_eigen_delta` : the integral residual of the congruence;
* `PureNormForm.eigen_norm_eq_one_two_three` : `N B in {p, 2p, 3p}`;
* `M6.normalize_two` / `M6.normalize_three` : `B * conj e = k * beta` with
  `N beta = p` for `k = 2`, `k = 3`.

The only new ingredient is the integral cancellation lemma `isDiv_of_coe_mul`:
in `k * Q = p • D` with `p` prime and `p` not dividing `k`, the prime can be
cancelled coordinatewise over `Z` (no division in the quaternion algebra, no
norm inverse, no `ZMod p` cancellation -- see `M6.mod3_zero_divisor`).

Cast convention: `Quaternion.coe k` (integer cast), the natural cast
`(p : Quaternion Z)` and the scalar action `p • x` are bridged only through the
explicit lemmas `coe_mul_eq_zsmul`, `natCast_mul_eq_zsmul` below.

No `sorry`, no `native_decide`, no axioms beyond `propext`, `Classical.choice`,
`Quot.sound`.
-/
import PT22
import QuatAPI
import PureNormForm

set_option maxHeartbeats 2000000
set_option linter.unusedSimpArgs false

namespace A343099.PT2Lift

open scoped Quaternion
open Quaternion

/-! ### 0. Cast bridges (`Quaternion.coe` vs `Int.cast` vs the scalar action) -/

/-- `Quaternion.coe z` is the integer cast `(z : Quaternion Z)`. -/
theorem coe_eq_intCast (z : ℤ) : (Quaternion.coe z : Quaternion ℤ) = (z : Quaternion ℤ) :=
  (Quaternion.coe_intCast z).symm

/-- `Quaternion.coe (p : Z)` is the natural cast `(p : Quaternion Z)`. -/
theorem coe_eq_natCast (p : ℕ) : (Quaternion.coe (p : ℤ) : Quaternion ℤ) = (p : Quaternion ℤ) := by
  rw [coe_eq_intCast]
  push_cast
  rfl

/-- The left multiplication by the central integer `z` is the scalar action. -/
theorem coe_mul_eq_zsmul (z : ℤ) (q : Quaternion ℤ) : Quaternion.coe z * q = z • q := by
  rw [coe_eq_intCast, ← zsmul_eq_mul]

/-- Same for a natural cast. -/
theorem natCast_mul_eq_zsmul (p : ℕ) (q : Quaternion ℤ) :
    (p : Quaternion ℤ) * q = (p : ℤ) • q := by
  rw [← coe_eq_natCast, coe_mul_eq_zsmul]

/-! ### 1. The integral cancellation lemma

`k * Q = p • D` with `p` prime, `p ∤ k` forces `p ∣ Q.re`, `p ∣ Q.imI`,
`p ∣ Q.imJ`, `p ∣ Q.imK`, i.e. `p` divides every coordinate of `Q`. -/

theorem isDiv_of_coe_mul {p : ℕ} [Fact p.Prime] {k : ℤ} (hk : ¬ (p : ℤ) ∣ k)
    {Q D : Quaternion ℤ} (h : Quaternion.coe k * Q = (p : ℤ) • D) : M6.IsDiv (p : ℤ) Q := by
  have hP : Prime ((p : ℤ)) := Nat.prime_iff_prime_int.mp Fact.out
  have hdiv : ∀ x y : ℤ, k * x = (p : ℤ) * y → (p : ℤ) ∣ x := by
    intro x y hxy
    exact (hP.dvd_mul.mp ⟨y, hxy⟩).resolve_left hk
  have hre : (p : ℤ) ∣ Q.re := hdiv _ _ (by
    have hc := congrArg (fun q : Quaternion ℤ => q.re) h
    simpa [Quaternion.re_mul, Quaternion.re_smul, Quaternion.re_coe, smul_eq_mul] using hc)
  have hiI : (p : ℤ) ∣ Q.imI := hdiv _ _ (by
    have hc := congrArg (fun q : Quaternion ℤ => q.imI) h
    simpa [Quaternion.imI_mul, Quaternion.imI_smul, Quaternion.imI_coe, smul_eq_mul] using hc)
  have hiJ : (p : ℤ) ∣ Q.imJ := hdiv _ _ (by
    have hc := congrArg (fun q : Quaternion ℤ => q.imJ) h
    simpa [Quaternion.imJ_mul, Quaternion.imJ_smul, Quaternion.imJ_coe, smul_eq_mul] using hc)
  have hiK : (p : ℤ) ∣ Q.imK := hdiv _ _ (by
    have hc := congrArg (fun q : Quaternion ℤ => q.imK) h
    simpa [Quaternion.imK_mul, Quaternion.imK_smul, Quaternion.imK_coe, smul_eq_mul] using hc)
  obtain ⟨a0, ha0⟩ := hre
  obtain ⟨a1, ha1⟩ := hiI
  obtain ⟨a2, ha2⟩ := hiJ
  obtain ⟨a3, ha3⟩ := hiK
  refine ⟨⟨a0, a1, a2, a3⟩, ?_⟩
  ext <;>
    simp only [Quaternion.re_mul, Quaternion.imI_mul, Quaternion.imJ_mul, Quaternion.imK_mul,
      Quaternion.re_coe, Quaternion.imI_coe, Quaternion.imJ_coe, Quaternion.imK_coe,
      mul_zero, mul_one, sub_zero, zero_mul, sub_self, zero_add, add_zero] <;>
    assumption

/-! ### 2. The eigenline survives right multiplication by a normalizer

If `k • beta = B * conj e` and `al * B = p • D` then `al * beta` is still
coordinatewise divisible by `p`; the factor `k` is removed by
`isDiv_of_coe_mul` because `p ∤ k`.  This is the identity that makes the
*right* multiplication legitimate: only the central integer `k` commutes, the
quaternions `al`, `B`, `e` are never commuted with each other. -/

theorem isDiv_eigen_of_normalized {p : ℕ} [Fact p.Prime] {k : ℤ} (hk : ¬ (p : ℤ) ∣ k)
    {al B β D e : Quaternion ℤ} (hβ : B * star e = Quaternion.coe k * β)
    (h : al * B = (p : ℤ) • D) : M6.IsDiv (p : ℤ) (al * β) := by
  refine isDiv_of_coe_mul (Q := al * β) (D := D * star e) hk ?_
  calc Quaternion.coe k * (al * β)
      = al * (Quaternion.coe k * β) := by
        rw [← mul_assoc, Quaternion.coe_commutes k al, mul_assoc]
    _ = al * (B * star e) := by rw [← hβ]
    _ = (al * B) * star e := by rw [mul_assoc]
    _ = ((p : ℤ) • D) * star e := by rw [h]
    _ = (p : ℤ) • (D * star e) := by rw [smul_mul_assoc]

/-- Turning `(alpha - r) * beta = p * delta'` into the target shape
`alpha * beta = r • beta + p • delta'`. -/
theorem eigen_shape {p : ℕ} {a b r : ℤ} {β δ' : Quaternion ℤ}
    (h : (PT22.seedZ a b - (r : Quaternion ℤ)) * β = Quaternion.coe (p : ℤ) * δ') :
    PT22.seedZ a b * β = r • β + (p : ℤ) • δ' := by
  have h1 : PT22.seedZ a b * β - (r : Quaternion ℤ) * β = Quaternion.coe (p : ℤ) * δ' := by
    rwa [sub_mul] at h
  rw [← zsmul_eq_mul β r, coe_mul_eq_zsmul] at h1
  calc PT22.seedZ a b * β = (PT22.seedZ a b * β - r • β) + r • β := by abel
    _ = (p : ℤ) • δ' + r • β := by rw [h1]
    _ = r • β + (p : ℤ) • δ' := by rw [add_comm]

/-! ### 3. Coprimality bookkeeping from the nonzero root and primality -/

/-- `p` is prime and `p` does not divide a nonzero integer `r` (as a residue). -/
theorem not_dvd_of_zmod_ne_zero {p : ℕ} {k : ℤ} (hk : (k : ZMod p) ≠ 0) :
    ¬ (p : ℤ) ∣ k := by
  intro h
  exact hk ((ZMod.intCast_zmod_eq_zero_iff_dvd k p).mpr h)

/-- The PT2 divisibility coprimality hypothesis. -/
theorem prime_coprime_cancel {p : ℕ} [Fact p.Prime] {k : ℤ}
    (hk : ¬ (p : ℤ) ∣ k) (c : ℤ) (h : (p : ℤ) ∣ k * c) : (p : ℤ) ∣ c :=
  ((Nat.prime_iff_prime_int.mp Fact.out).dvd_mul.mp h).resolve_left hk

/-- `p ≠ 2` forces `(p : Z) % 2 = 1`, the hypothesis of `M6.normalize_two`. -/
theorem odd_of_ne_two {p : ℕ} [Fact p.Prime] (hp2 : p ≠ 2) : (p : ℤ) % 2 = 1 := by
  rcases Int.emod_two_eq_zero_or_one (p : ℤ) with h | h
  · exfalso
    have hdvd : (2 : ℤ) ∣ (p : ℤ) := Int.dvd_of_emod_eq_zero h
    have hnat : 2 ∣ p := by exact_mod_cast hdvd
    rcases (Fact.out : p.Prime).eq_one_or_self_of_dvd 2 hnat with h1 | h1
    · exact absurd h1 (by norm_num)
    · exact hp2 h1.symm
  · exact h

/-- `p ≠ 3` (with `p` prime) forces `p ∤ 3`, for `M6.normalize_three`'s cancellation. -/
theorem not_dvd_three {p : ℕ} [Fact p.Prime] (hp3 : p ≠ 3) : ¬ (p : ℤ) ∣ 3 := by
  intro h
  have hnat : p ∣ 3 := by exact_mod_cast h
  rcases (show Nat.Prime 3 by norm_num).eq_one_or_self_of_dvd p hnat with h1 | h1
  · exact absurd h1 (by have := (Fact.out : p.Prime).two_le; omega)
  · exact hp3 h1

/-- `B` of norm `3p` is not `0` modulo `3` unless `p = 3`.  This is the side
condition `M6.normalize_three` needs; it is what fails at `p = 3` (there
`9 = 3p`, so the box bound is used instead). -/
theorem not_three_mod_of_norm_three_mul {p : ℕ} [Fact p.Prime] (hp3 : p ≠ 3)
    (B : Quaternion ℤ) (hB : Quaternion.normSq B = 3 * (p : ℤ)) :
    B.re % 3 ≠ 0 ∨ B.imI % 3 ≠ 0 ∨ B.imJ % 3 ≠ 0 ∨ B.imK % 3 ≠ 0 := by
  by_contra hn
  push Not at hn
  obtain ⟨hn0, hn1, hn2, hn3⟩ := hn
  obtain ⟨c0, hc0⟩ : ∃ c : ℤ, 3 * c = B.re := ⟨B.re / 3, by omega⟩
  obtain ⟨c1, hc1⟩ : ∃ c : ℤ, 3 * c = B.imI := ⟨B.imI / 3, by omega⟩
  obtain ⟨c2, hc2⟩ : ∃ c : ℤ, 3 * c = B.imJ := ⟨B.imJ / 3, by omega⟩
  obtain ⟨c3, hc3⟩ : ∃ c : ℤ, 3 * c = B.imK := ⟨B.imK / 3, by omega⟩
  have hsum : 3 * (c0 ^ 2 + c1 ^ 2 + c2 ^ 2 + c3 ^ 2) = (p : ℤ) := by
    rw [Quaternion.normSq_def', ← hc0, ← hc1, ← hc2, ← hc3] at hB
    nlinarith
  have hd : (3 : ℤ) ∣ (p : ℤ) := ⟨c0 ^ 2 + c1 ^ 2 + c2 ^ 2 + c3 ^ 2, hsum.symm⟩
  have hn' : 3 ∣ p := by exact_mod_cast hd
  rcases (Fact.out : p.Prime).eq_one_or_self_of_dvd 3 hn' with h | h
  · exact absurd h (by norm_num)
  · exact hp3 h.symm

/-! ### 4. The strong box output, with the floor bound kept -/

theorem exists_strong_box_eigen (p : ℕ) [Fact p.Prime] (a b r : ℤ) (hp2 : p ≠ 2)
    (hroot : (r : ZMod p) * (r : ZMod p) = -(((2 * a ^ 2 + b ^ 2 : ℤ)) : ZMod p))
    (hr0 : (r : ZMod p) ≠ 0) :
    ∃ B δ : Quaternion ℤ, B ≠ 0 ∧
      (PT22.seedZ a b - (r : Quaternion ℤ)) * B = (p : Quaternion ℤ) * δ ∧
      Quaternion.normSq B < 4 * (p : ℤ) ∧
      Quaternion.normSq B ≤ 4 * (Nat.sqrt p : ℤ) ^ 2 := by
  obtain ⟨v, w, -, hBne, hbox, hred⟩ := PT22.exists_box_eigen p a b r hp2 hroot hr0
  obtain ⟨δ, hδ⟩ := PT2Support.exists_eigen_delta hred
  refine ⟨PT2Support.boxDiff v w, δ, hBne, hδ, ?_, hbox⟩
  have h := PT22.sqrt_sq_lt_prime (Fact.out : p.Prime)
  have hz : (Nat.sqrt p : ℤ) ^ 2 < (p : ℤ) := by exact_mod_cast h
  nlinarith

/-! ### 5. The normalized lift -/

/-- **PT2 with the PT2.3 normalisation discharged.**  For an odd prime `p`, the
PT1 seed `a i + a j + b k` and a nonzero root `r` of `-(2a^2 + b^2)` modulo `p`,
there is an integral `beta` of reduced norm exactly `p` in the `r`-eigenline:
`(a i + a j + b k) * beta = r • beta + p • delta'` with `delta'` integral.

`beta` is *not* assumed pure (impossible for `p ≡ 7 (mod 8)`, see
`PureNormForm.no_pure_norm_of_mod_eight_seven`), and no norm inverse, division
in `ZMod p`, or commutativity of `beta` with the seed is used. -/
theorem exists_norm_p_eigen (p : ℕ) [Fact p.Prime] (a b r : ℤ) (hp2 : p ≠ 2)
    (hroot : (r : ZMod p) * (r : ZMod p) = -(((2 * a ^ 2 + b ^ 2 : ℤ)) : ZMod p))
    (hr0 : (r : ZMod p) ≠ 0) :
    ∃ β δ' : Quaternion ℤ, Quaternion.normSq β = (p : ℤ) ∧
      PT22.seedZ a b * β = r • β + (p : ℤ) • δ' := by
  obtain ⟨B, δ, hBne, hB, hBlt, hBbox⟩ := exists_strong_box_eigen p a b r hp2 hroot hr0
  -- cast bridge: the natural cast `(p : Q)` of PT22 is `Quaternion.coe (p : Z)`
  have hEig : (PT22.seedZ a b - (r : Quaternion ℤ)) * B = Quaternion.coe (p : ℤ) * δ := by
    rw [hB, ← coe_eq_natCast]
  have hEig' : (PT22.seedZ a b - (r : Quaternion ℤ)) * B = (p : ℤ) • δ := by
    rw [coe_mul_eq_zsmul] at hEig
    exact hEig
  have hp : 0 < (p : ℤ) := by exact_mod_cast (Fact.out : p.Prime).pos
  have hrk : ¬ (p : ℤ) ∣ r := not_dvd_of_zmod_ne_zero hr0
  have hcop : ∀ c : ℤ, (p : ℤ) ∣ r * c → (p : ℤ) ∣ c := fun c => prime_coprime_cancel hrk c
  -- the reduced norm of the box element is `p`, `2p` or `3p`
  have hnorm := PureNormForm.eigen_norm_eq_one_two_three
    (α := PT22.seedZ a b) (B := B) (δ := δ) (r := r) (p := (p : ℤ))
    rfl hp (by rw [← coe_eq_intCast]; exact hEig) hcop hBne hBlt
  rcases hnorm with h1 | h2 | h3
  · -- `N B = p`: the box element itself
    refine ⟨B, δ, h1, ?_⟩
    exact eigen_shape hEig
  · -- `N B = 2p`: right multiply by the norm-2 normalizer and cancel `2`
    obtain ⟨e, β, -, -, hβ, hβnorm⟩ := M6.normalize_two (odd_of_ne_two hp2) B h2
    have hnotdvd2 : ¬ (p : ℤ) ∣ 2 := by
      intro hd
      have hnat : p ∣ 2 := by exact_mod_cast hd
      have hle : p ≤ 2 := Nat.le_of_dvd (by norm_num) hnat
      exact hp2 (le_antisymm hle (Fact.out : p.Prime).two_le)
    have hdiv := isDiv_eigen_of_normalized (p := p) (k := 2) hnotdvd2 hβ hEig'
    obtain ⟨δ', hδ'⟩ := hdiv
    exact ⟨β, δ', hβnorm, eigen_shape hδ'⟩
  · -- `N B = 3p`: `p = 3` is excluded by the floor box bound, else normalize by 3
    by_cases hp3 : p = 3
    · have hsp : Nat.sqrt p = 1 := by rw [hp3]; norm_num [Nat.sqrt]
      rw [hsp] at hBbox
      norm_num at hBbox
      rw [hp3] at h3
      norm_num at h3
      omega
    · obtain ⟨e, β, -, -, hβ, hβnorm⟩ :=
        M6.normalize_three (by intro h; exact hp3 (by exact_mod_cast h)) B h3
          (not_three_mod_of_norm_three_mul hp3 B h3)
      have hdiv := isDiv_eigen_of_normalized (p := p) (k := 3) (not_dvd_three hp3) hβ hEig'
      obtain ⟨δ', hδ'⟩ := hdiv
      exact ⟨β, δ', hβnorm, eigen_shape hδ'⟩

#print axioms A343099.PT2Lift.coe_eq_intCast
#print axioms A343099.PT2Lift.coe_eq_natCast
#print axioms A343099.PT2Lift.coe_mul_eq_zsmul
#print axioms A343099.PT2Lift.natCast_mul_eq_zsmul
#print axioms A343099.PT2Lift.isDiv_of_coe_mul
#print axioms A343099.PT2Lift.isDiv_eigen_of_normalized
#print axioms A343099.PT2Lift.eigen_shape
#print axioms A343099.PT2Lift.not_dvd_of_zmod_ne_zero
#print axioms A343099.PT2Lift.prime_coprime_cancel
#print axioms A343099.PT2Lift.odd_of_ne_two
#print axioms A343099.PT2Lift.not_dvd_three
#print axioms A343099.PT2Lift.not_three_mod_of_norm_three_mul
#print axioms A343099.PT2Lift.exists_strong_box_eigen
/-- The same lift in the `M6.IsDiv` / PT3 hypothesis shape, ready for
`M6.transport_seed` (which consumes `IsDiv p (sAlpha a b * be - coe r * be)`; here
`sAlpha a b` is `PT22.seedZ a b`). -/
theorem exists_norm_p_eigen_isDiv (p : ℕ) [Fact p.Prime] (a b r : ℤ) (hp2 : p ≠ 2)
    (hroot : (r : ZMod p) * (r : ZMod p) = -(((2 * a ^ 2 + b ^ 2 : ℤ)) : ZMod p))
    (hr0 : (r : ZMod p) ≠ 0) :
    ∃ β : Quaternion ℤ, Quaternion.normSq β = (p : ℤ) ∧
      M6.IsDiv (p : ℤ) (PT22.seedZ a b * β - Quaternion.coe r * β) := by
  obtain ⟨β, δ', hβnorm, hshape⟩ := exists_norm_p_eigen p a b r hp2 hroot hr0
  have h : PT22.seedZ a b * β - Quaternion.coe r * β = Quaternion.coe (p : ℤ) * δ' := by
    rw [hshape, coe_mul_eq_zsmul r β, coe_mul_eq_zsmul (p : ℤ) δ']
    abel
  exact ⟨β, hβnorm, δ', h⟩

/-- **End-to-end PT3 from the raw PT22 input**: the transport conclusion of
`M6.transport_seed` with all of its hypotheses discharged from the PT2 box data
(no normalisation hypothesis left as a premise). -/
theorem transport_seed_of_pt22 (p : ℕ) [Fact p.Prime] (a b r : ℤ) (hp2 : p ≠ 2)
    (hroot : (r : ZMod p) * (r : ZMod p) = -(((2 * a ^ 2 + b ^ 2 : ℤ)) : ZMod p))
    (hr0 : (r : ZMod p) ≠ 0) :
    ∃ be al' : Quaternion ℤ, Quaternion.normSq be = (p : ℤ) ∧
      star be * PT22.seedZ a b * be = Quaternion.coe (p : ℤ) * al' ∧ star al' = -al' ∧
      Quaternion.normSq al' = 2 * a ^ 2 + b ^ 2 ∧ PT22.seedZ a b * be = be * al' := by
  obtain ⟨be, hbe, hcong⟩ := exists_norm_p_eigen_isDiv p a b r hp2 hroot hr0
  have hp0 : (p : ℤ) ≠ 0 := by
    intro hc
    have hz : p = 0 := by exact_mod_cast hc
    have h := (Fact.out : p.Prime).pos
    omega
  have hcong' : M6.IsDiv (p : ℤ) (M6.sAlpha a b * be - Quaternion.coe r * be) := by
    simpa [M6.sAlpha, PT22.seedZ] using hcong
  obtain ⟨al', h1, h2, h3, h4⟩ :=
    M6.transport_seed (a := a) (b := b) (p := (p : ℤ)) (r := r) hp0 hcong' hbe
  exact ⟨be, al', hbe, by simpa [M6.sAlpha, PT22.seedZ] using h1, h2, h3,
    by simpa [M6.sAlpha, PT22.seedZ] using h4⟩

#print axioms A343099.PT2Lift.transport_seed_of_pt22
#print axioms A343099.PT2Lift.exists_norm_p_eigen_isDiv
#print axioms A343099.PT2Lift.exists_norm_p_eigen

end A343099.PT2Lift

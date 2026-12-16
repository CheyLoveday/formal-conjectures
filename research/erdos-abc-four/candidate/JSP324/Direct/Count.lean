/-
Copyright 2026 Peilin Liu
SPDX-License-Identifier: Apache-2.0
-/
import JSP324.Direct.Scale

noncomputable section

open Filter Finset OAI.NumberTheory.ABC
open scoped Nat

namespace Erdos393

/-- Missing terms in the interval have product dividing a binomial coefficient.
Every missing even term costs at least one binary valuation. -/
theorem even_count {n a D : ℕ} (ha : 0 < a) (hD : D+1 ≤ n)
    {S : Finset ℕ} (hs : S ⊆ Icc a (a+D)) (hp : ∏ i ∈ S, i = n !) :
    (D+1)/2 ≤ S.card + Nat.log 2 (a+D) := by
  let I := (range (D+1)).image (fun i => a+i)
  have hmem {x : ℕ} (h : a ≤ x) (h' : x ≤ a+D) : x ∈ I :=
    mem_image.mpr ⟨x-a, mem_range.mpr (by omega), by omega⟩
  have hsub : S ⊆ I := by
    intro x hx
    obtain ⟨hl,hu⟩ := mem_Icc.mp (hs hx)
    exact hmem hl hu
  let E := (I \ S).filter (fun i => 2 ∣ i)
  have hd : 2 ^ E.card ∣ ∏ i ∈ I \ S, i := by
    have h : (∏ _i ∈ E, (2:ℕ)) ∣ ∏ i ∈ E, i :=
      prod_dvd_prod_of_dvd _ _ (fun i hi => (mem_filter.mp hi).2)
    rw [prod_const] at h
    exact h.trans (prod_dvd_prod_of_subset _ _ _ (filter_subset _ _))
  have hq : 2 ^ E.card ∣ (a+D).choose (D+1) := by
    apply (Nat.mul_dvd_mul_iff_left (Nat.factorial_pos (D+1))).mp
    have ht := prod_sdiff (f := fun j => j) hsub
    rw [hp, mul_comm] at ht
    refine (mul_dvd_mul (Nat.factorial_dvd_factorial hD) hd).trans ?_
    rw [ht]
    unfold I
    rw [prod_image (by exact (add_right_injective a).injOn), ← Nat.ascFactorial_eq_prod_range]
    have he := Nat.ascFactorial_eq_factorial_mul_choose (a-1) (D+1)
    rw [show a-1+1 = a by omega, show a-1+(D+1) = a+D by omega] at he
    rw [he]
  have hsmall : E.card ≤ Nat.log 2 (a+D) := by
    have hne : (a+D).choose (D+1) ≠ 0 := (Nat.choose_pos (by omega)).ne'
    have h := ((Nat.factorization_le_iff_dvd (by positivity) hne).mpr hq) 2
    rw [Nat.factorization_pow_self Nat.prime_two] at h
    exact h.trans Nat.factorization_choose_le_log
  have hcount : (range ((D+1)/2)).card ≤ (S ∪ E).card := by
    apply card_le_card_of_injOn (fun i => 2*((a+1)/2 + i))
    · intro i hi
      have hi' : i < (D+1)/2 := mem_range.mp hi
      change 2*((a+1)/2+i) ∈ S ∪ E
      apply mem_union.mpr
      by_cases he : 2*((a+1)/2+i) ∈ S
      · exact .inl he
      · exact .inr (mem_filter.mpr ⟨mem_sdiff.mpr ⟨hmem (by omega) (by omega), he⟩,
          dvd_mul_right _ _⟩)
    · intro i _ j _ h
      dsimp only at h
      omega
  rw [card_range] at hcount
  exact hcount.trans ((card_union_le _ _).trans (Nat.add_le_add_left hsmall _))

/-- A positive proportion of the factors must occur. -/
theorem polynomial_endpoint :
    ∀ᶠ n : ℕ in atTop, ∀ a D : ℕ, 0 < a → 0 < D → D+1 ≤ n →
    ∀ S : Finset ℕ, S ⊆ Icc a (a+D) → a ∈ S → a+D ∈ S →
      (∏ i ∈ S, i) = n ! → a+D ≤ n^4 := by
  filter_upwards [fixed_scale 200 (by decide), eventually_ge_atTop 10] with n hk hn
  intro a D ha hD hDn S hs hsa hsb hp
  have hlog : Nat.log 2 (a+D) * 200 ≤ 10*n := by
    apply (Nat.pow_le_pow_iff_right (by decide : 1 < 2)).mp
    rw [pow_mul]
    exact (Nat.pow_le_pow_left (Nat.pow_log_le_self _ (by omega : a+D ≠ 0)) _).trans
      (hk a D ha hD hDn S hs hsa hsb hp)
  have h₁ := Nat.le_log_of_pow_le (by decide : 1 < 2) (deficit ha hDn hs hp)
  have h₂ := even_count ha hDn hs hp
  have hcard : n ≤ 3 * S.card := by omega
  have hpos : S.card ≠ 0 := by omega
  have ha' : a ≤ n^3 := by
    apply (Nat.pow_le_pow_iff_left hpos).mp
    rw [← pow_mul]
    have hle : (∏ _i ∈ S, a) ≤ ∏ i ∈ S, i :=
      prod_le_prod (fun i hi => (mem_Icc.mp (hs hi)).1)
    rw [prod_const, hp] at hle
    exact hle.trans ((Nat.factorial_le_pow n).trans (Nat.pow_le_pow_right (by omega) hcard))
  have h₃ : n^3 ≤ n^3 * (n-1) := Nat.le_mul_of_pos_right _ (by omega)
  have h₄ : n ≤ n^3 := Nat.le_self_pow (by decide) _
  rw [show n^4 = n^3 + n^3*(n-1) by
    rw [pow_succ, ← mul_one_add, show 1+(n-1) = n by omega]]
  omega

end Erdos393


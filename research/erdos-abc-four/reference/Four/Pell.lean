-- Frozen reference. Public target signatures restated from the catalogue checks.
import MarkPort.Erdos367Abc

/- The elementary construction for Problem 935(ii). The only imported results
used below concern factorisation and the full part of a product. -/
open Filter Finset Erdos367 Erdos367Abc

namespace Four.Pell

-- If β = x + y√8 then the next unit is (17 + 6√8) β^5.
-- The √2 coefficient of (1 + √2) β is x + 2y.
private def a (x y : ℕ) := x^5 + 80*x^3*y^2 + 320*x*y^4
private def b (x y : ℕ) := 5*x^4*y + 80*x^2*y^3 + 64*y^5
private def X (x y : ℕ) := 17*a x y + 48*b x y
private def Y (x y : ℕ) := 6*a x y + 17*b x y

private lemma step_norm (x y : ℕ) (h : x^2 = 8*y^2 + 1) :
    (X x y)^2 = 8*(Y x y)^2 + 1 := by
  have hw : (x : ℤ)^2 - 8*(y : ℤ)^2 = 1 := sub_eq_iff_eq_add'.mpr (by exact_mod_cast h)
  have hZ : (X x y : ℤ)^2 - 8*(Y x y : ℤ)^2 = ((x : ℤ)^2 - 8*(y : ℤ)^2)^5 := by
    unfold X Y a b
    push_cast
    ring
  rw [hw, one_pow] at hZ
  exact_mod_cast sub_eq_iff_eq_add'.mp hZ

private lemma lift (x y : ℕ) (h : 5 ∣ x + 2*y) :
    5 * (x + 2*y) ∣ X x y + 2*Y x y := by
  let u := x + 4*y
  let v := x + 2*y
  have he : X x y + 2*Y x y = (5*(u^4 + 4*u^2*v^2) + 4*v^4)*v := by
    unfold X Y a b u v
    ring
  rw [he]
  exact mul_dvd_mul (dvd_add (dvd_mul_right _ _)
    (dvd_mul_of_dvd_right (dvd_pow h (by decide : (4:ℕ) ≠ 0)) _)) dvd_rfl

theorem units (t : ℕ) : ∃ x y : ℕ, 0 < y ∧ x^2 = 8*y^2+1 ∧ 5^(t+1) ∣ x+2*y := by
  induction t with
  | zero => exact ⟨3, 1, by decide, by decide, by decide⟩
  | succ t ih =>
    obtain ⟨x,y,hy,hxy,h⟩ := ih
    have h5 : 5 ∣ x+2*y := (dvd_pow_self 5 (Nat.succ_ne_zero t)).trans h
    refine ⟨X x y, Y x y, ?_, step_norm x y hxy, ?_⟩
    · unfold Y b
      positivity
    · rw [pow_succ']
      exact (mul_dvd_mul_left 5 h).trans (lift x y h5)

private lemma full_pow (z k : ℕ) (hz : 0 < z) (hk : 2 ≤ k) : B 2 (z^k) = z^k := by
  unfold B
  rw [prod_filter_of_ne]
  · exact Nat.prod_factorization_pow_eq_self (by positivity)
  · intro p hp _
    have h : (z^k).factorization p ≠ 0 := Finsupp.mem_support_iff.mp hp
    rw [Nat.factorization_pow, Finsupp.smul_apply, smul_eq_mul] at h ⊢
    exact hk.trans (Nat.le_mul_of_pos_right _ (Nat.pos_of_ne_zero (right_ne_zero_of_mul h)))

private lemma B_mono {a b : ℕ} (h : a ∣ b) (hb : 0 < b) : B 2 a ≤ B 2 b := by
  obtain ⟨c, rfl⟩ := h
  have hc := Nat.pos_of_mul_pos_left hb
  have ha := Nat.pos_of_mul_pos_right hb
  exact (Nat.le_mul_of_pos_right _ (one_le_B 2 c)).trans (B_mul_le 2 ha.ne' hc.ne')

theorem witness (t ℓ : ℕ) (hℓ : 2 ≤ ℓ) :
    ∃ n : ℕ, 0 < n ∧ 5 ^ (t + 2) ≤ n + 2 ∧
      5 ^ (t + 2) * n ^ 2 < Erdos367.B 2 (∏ m ∈ Finset.Icc n (n + ℓ), m) := by
  obtain ⟨x,y,hy,hnorm,hv⟩ := units (t+1)
  let n := 8*y^2
  have hn : 0 < n := by unfold n; positivity
  have hn1 : n+1 = x^2 := hnorm.symm
  have hx : 0 < x := Nat.pos_of_ne_zero (by intro he; simp [he] at hnorm)
  have hd : 5^(t+2) ∣ n+2 := by
    have e : n+2 + 2*((2*y)^2) = 2*x^2 := by rw [hnorm]; unfold n; ring
    have hh : 2*y ≤ x := by nlinarith
    have hprod : n+2 = 2*(x-(2*y))*(x+2*y) := by
      apply Nat.add_right_cancel (m := 2*((2*y)^2))
      rw [e]
      set z := x - 2*y
      have he : x = z + 2*y := (Nat.sub_add_cancel hh).symm
      rw [he]
      ring
    rw [hprod]
    exact dvd_mul_of_dvd_right hv _
  have hB : n ≤ B 2 n := by
    have h := B_mul_le 2 (by decide : (2:ℕ)^3 ≠ 0) (by positivity : y^2 ≠ 0)
    rw [full_pow 2 3 (by decide) (by decide), full_pow y 2 hy le_rfl] at h
    exact h
  have hB1 : n+1 = B 2 (n+1) := by rw [hn1, full_pow x 2 hx le_rfl]
  have hB2 : 5^(t+2) ≤ B 2 (n+2) :=
    (full_pow 5 (t+2) (by decide) (by omega)).symm.le.trans (B_mono hd (by omega))
  refine ⟨n, hn, Nat.le_of_dvd (by omega) hd, ?_⟩
  have hprod : 0 < ∏ m ∈ Icc n (n+ℓ), m :=
    prod_pos (fun _ hm => hn.trans_le (mem_Icc.mp hm).1)
  have hsub : Icc n (n+2) ⊆ Icc n (n+ℓ) := Icc_subset_Icc le_rfl (by omega)
  calc
    _ < n * (n+1) * 5^(t+2) := by
      rw [mul_comm (5^(t+2)), sq]
      gcongr
      omega
    _ ≤ B 2 n * B 2 (n+1) * B 2 (n+2) := Nat.mul_le_mul (Nat.mul_le_mul hB hB1.le) hB2
    _ = ∏ m ∈ Icc n (n+2), B 2 m := by
      rw [prod_Icc_succ_top (by omega), prod_Icc_succ_top (by omega)]
      simp
    _ ≤ B 2 (∏ m ∈ Icc n (n+2), m) :=
      prod_B_le_B_prod 2 _ (fun _ hm => (hn.trans_le (mem_Icc.mp hm).1).ne')
    _ ≤ _ := B_mono (prod_dvd_prod_of_subset _ _ id hsub) hprod

end Four.Pell

theorem Erdos935.erdos_935.parts.ii :
    ∀ ℓ : ℕ, 2 ≤ ℓ → ∀ C : ℝ, ∃ᶠ n : ℕ in atTop,
      C * (n : ℝ) ^ 2 < ((Erdos367.B 2 (∏ m ∈ Finset.Icc n (n + ℓ), m) : ℕ) : ℝ) := by
  intro ℓ hℓ C
  apply frequently_atTop.mpr
  intro N
  obtain ⟨t, ht⟩ := exists_nat_gt (max C ((N:ℝ)+2))
  obtain ⟨n, hn, hgt, hb⟩ := Four.Pell.witness t ℓ hℓ
  have hpow : t < 5^(t+2) := lt_trans (Nat.lt_succ_self t)
    ((Nat.lt_succ_self _).trans_le (Nat.lt_two_pow_self.le.trans
      (Nat.pow_le_pow_left (by decide : 2 ≤ 5) _)))
  have hnT : (N:ℝ)+2 < t := (le_max_right _ _).trans_lt ht
  have hN : N+2 < t := by exact_mod_cast hnT
  refine ⟨n, by omega, ?_⟩
  have hc : C ≤ (5:ℝ)^(t+2) := ((le_max_left _ _).trans ht.le).trans (by exact_mod_cast hpow.le)
  exact (mul_le_mul_of_nonneg_right hc (sq_nonneg _)).trans_lt (by exact_mod_cast hb)

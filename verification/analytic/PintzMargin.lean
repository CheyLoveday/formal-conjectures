import PintzPoint

namespace A343099.PintzPoint

set_option maxHeartbeats 1600000

open Finset Filter
open scoped Topology

/-! A one-sided negative allowance at the moving point. -/

theorem head_bound_of_lower {a : ℕ → ℝ} {M : ℝ} {L : ℝ → ℝ}
    (habs : ∀ n, |a n| ≤ 1)
    (hpt : ∀ N, |∑ d ∈ Icc 1 N, a d| ≤ M)
    (htend : ∀ s : ℝ, 0 < s →
      Tendsto (fun N : ℕ => ∑ d ∈ Icc 1 N, a d / (d : ℝ) ^ s) atTop (nhds (L s)))
    {δ : ℝ} (hδ : 0 ≤ δ) {β : ℝ} (hβlower : -δ ≤ L β) (hβ0 : 0 < β) (hβ1 : β < 1) {X Y : ℕ} (hY : 1 ≤ Y)
      (hYX : 4 * Y ≤ X) :
    ∑ d ∈ Icc 1 Y, a d * ((d : ℝ) ^ (-β) * Hp β (X / d))
      ≤ (X : ℝ) ^ (1 - β) / (1 - β) * (L 1 + 2 * M / ((Y : ℝ) + 1))
        + (1 / (1 - β)) * (2 * M / ((Y : ℝ) + 1) ^ β + δ) + 4 * (X : ℝ) ^ (-β) * Y := by
  have hβ0' : 0 < β := hβ0
  have hs0 : 0 < 1 - β := by linarith
  have hX0 : (X : ℝ) ^ (-β) = (X : ℝ) ^ (-β) := rfl
  have hYr : (0 : ℝ) < (Y : ℝ) + 1 := by positivity
  have hM0 : 0 ≤ M := le_trans (abs_nonneg _) (hpt 0)
  -- Step 1: exact decomposition
  have hstep : ∑ d ∈ Icc 1 Y, a d * ((d : ℝ) ^ (-β) * Hp β (X / d))
      = (X : ℝ) ^ (1 - β) / (1 - β) * (∑ d ∈ Icc 1 Y, a d * (1 / (d : ℝ)))
        - ∑ d ∈ Icc 1 Y, a d * ((d : ℝ) ^ (-β) * deldev β X d / (1 - β))
        - ∑ d ∈ Icc 1 Y, a d * ((d : ℝ) ^ (-β) * Del β (X / d)) := by
    have hpw : ∀ d ∈ Icc 1 Y, a d * ((d : ℝ) ^ (-β) * Hp β (X / d))
        = a d * ((X : ℝ) ^ (1 - β) * (1 / (d : ℝ)) / (1 - β))
          - a d * ((d : ℝ) ^ (-β) * deldev β X d / (1 - β))
          - a d * ((d : ℝ) ^ (-β) * Del β (X / d)) := by
      intro d hd
      rw [head_pointwise hβ0' hβ1 (Finset.mem_Icc.1 hd).1]
      ring
    have hcongr : ∑ d ∈ Icc 1 Y, a d * ((X : ℝ) ^ (1 - β) * (1 / (d : ℝ)) / (1 - β))
        = ∑ d ∈ Icc 1 Y, (X : ℝ) ^ (1 - β) / (1 - β) * (a d * (1 / (d : ℝ))) :=
      Finset.sum_congr rfl (fun d _ => by ring)
    rw [Finset.sum_congr rfl hpw, Finset.sum_sub_distrib, Finset.sum_sub_distrib,
      hcongr, Finset.mul_sum]
  -- Step 2: the partial sum against `1/d`
  have hS : ∑ d ∈ Icc 1 Y, a d * (1 / (d : ℝ)) ≤ L 1 + 2 * M / ((Y : ℝ) + 1) := by
    have htail := L_tail a M L hpt htend (s := 1) one_pos Y
    simp only [Real.rpow_one] at htail
    have heq : ∑ d ∈ Icc 1 Y, a d * (1 / (d : ℝ)) = ∑ d ∈ Icc 1 Y, a d / (d : ℝ) :=
      Finset.sum_congr rfl (fun d _ => by rw [mul_one_div])
    rw [heq]
    linarith [(abs_le.1 htail).1]
  -- Step 3: the floor-deviation error
  have hdel : -(∑ d ∈ Icc 1 Y, a d * ((d : ℝ) ^ (-β) * deldev β X d / (1 - β)))
      ≤ 2 * (X : ℝ) ^ (-β) * Y := by
    have h1 : ∀ d ∈ Icc 1 Y, -(2 * (X : ℝ) ^ (-β))
        ≤ a d * ((d : ℝ) ^ (-β) * deldev β X d / (1 - β)) := by
      intro d hd
      obtain ⟨hd1, hdY⟩ := Finset.mem_Icc.1 hd
      have hbr : (0 : ℝ) ≤ (d : ℝ) ^ (-β) * deldev β X d / (1 - β) :=
        div_nonneg (mul_nonneg (Real.rpow_nonneg (by positivity) _) (deldev_nonneg hβ1 hd1 (by omega)))
          hs0.le
      exact neg_bound_mul (habs d) hbr
        (head_dev hβ0' hβ1 hd1 (by omega : 4 * d ≤ X))
    have h2 := Finset.sum_le_sum h1
    have h4 : ∑ d ∈ Icc 1 Y, -(2 * (X : ℝ) ^ (-β)) = -(2 * (X : ℝ) ^ (-β) * (Y : ℝ)) := by
      rw [show ∑ d ∈ Icc 1 Y, -(2 * (X : ℝ) ^ (-β)) = (Y : ℝ) * (-(2 * (X : ℝ) ^ (-β))) by
        simp [Finset.sum_const, Nat.card_Icc, mul_comm, mul_left_comm, mul_assoc]]
      ring
    linarith
  -- Step 4: the integral-test error
  have hDel : -((1 / (1 - β)) * (2 * M / ((Y : ℝ) + 1) ^ β + δ)) - 2 * (X : ℝ) ^ (-β) * Y
      ≤ ∑ d ∈ Icc 1 Y, a d * ((d : ℝ) ^ (-β) * Del β (X / d)) := by
    have htβ := L_tail a M L hpt htend (s := β) hβ0' Y
    have hYb : (0 : ℝ) < ((Y : ℝ) + 1) ^ β := Real.rpow_pos_of_pos hYr β
    have hc : (0 : ℝ) ≤ 2 * M / ((Y : ℝ) + 1) ^ β := by positivity
    have hcδ : (0 : ℝ) ≤ 2 * M / ((Y : ℝ) + 1) ^ β + δ := by linarith
    have hSβ : -(2 * M / ((Y : ℝ) + 1) ^ β + δ) ≤ ∑ d ∈ Icc 1 Y, a d * (d : ℝ) ^ (-β) := by
      have h1 := (abs_le.1 htβ).2
      have h3 := hβlower
      have heq : ∑ d ∈ Icc 1 Y, a d * (d : ℝ) ^ (-β)
          = ∑ d ∈ Icc 1 Y, a d / (d : ℝ) ^ β :=
        Finset.sum_congr rfl (fun d _ => by
          rw [Real.rpow_neg (by positivity : (0 : ℝ) ≤ (d : ℝ)), div_eq_mul_inv])
      rw [heq]
      linarith
    have hid : ∑ d ∈ Icc 1 Y, a d * ((d : ℝ) ^ (-β) * Del β (X / d))
        = Del β X * (∑ d ∈ Icc 1 Y, a d * (d : ℝ) ^ (-β))
          + ∑ d ∈ Icc 1 Y, a d * ((d : ℝ) ^ (-β) * (Del β (X / d) - Del β X)) := by
      rw [Finset.mul_sum, ← Finset.sum_add_distrib]
      exact Finset.sum_congr rfl (fun d _ => by ring)
    have hneg : ∑ d ∈ Icc 1 Y, a d * ((d : ℝ) ^ (-β) * (Del β (X / d) - Del β X))
        = -∑ d ∈ Icc 1 Y, a d * ((d : ℝ) ^ (-β) * (Del β X - Del β (X / d))) := by
      rw [← Finset.sum_neg_distrib]
      exact Finset.sum_congr rfl (fun d _ => by ring)
    have hD0 : 0 ≤ Del β X := Del_nonneg hβ0' hβ1 X
    have hD1 : Del β X ≤ 1 / (1 - β) := Del_le hβ0' hβ1 X
    have hT1 : -(Del β X * (∑ d ∈ Icc 1 Y, a d * (d : ℝ) ^ (-β)))
        ≤ (1 / (1 - β)) * (2 * M / ((Y : ℝ) + 1) ^ β + δ) := by
      have hmul : Del β X * (-(2 * M / ((Y : ℝ) + 1) ^ β + δ))
          ≤ Del β X * (∑ d ∈ Icc 1 Y, a d * (d : ℝ) ^ (-β)) :=
        mul_le_mul_of_nonneg_left hSβ hD0
      have hstep1 : -(Del β X * (∑ d ∈ Icc 1 Y, a d * (d : ℝ) ^ (-β)))
          ≤ Del β X * (2 * M / ((Y : ℝ) + 1) ^ β + δ) := by linarith
      exact hstep1.trans (mul_le_mul_of_nonneg_right hD1 hcδ)
    have hT2 : ∑ d ∈ Icc 1 Y, a d * ((d : ℝ) ^ (-β) * (Del β X - Del β (X / d)))
        ≤ 2 * (X : ℝ) ^ (-β) * Y := by
      have hle : ∀ d ∈ Icc 1 Y, a d * ((d : ℝ) ^ (-β) * (Del β X - Del β (X / d)))
          ≤ 2 * (X : ℝ) ^ (-β) := by
        intro d hd
        obtain ⟨hd1, hdY⟩ := Finset.mem_Icc.1 hd
        have hd4 : 4 * d ≤ X := by omega
        have hN1 : 1 ≤ X / d := by
          have := nat_div_bounds hd1 hd4
          omega
        have hNX : X / d ≤ X := Nat.div_le_self X d
        have hDd : Del β X - Del β (X / d) ≤ ((X / d : ℕ) : ℝ) ^ (-β) - (X : ℝ) ^ (-β) := by
          have h := Del_diff hβ0' hβ1 hN1 hNX
          linarith
        have hDd0 : 0 ≤ Del β X - Del β (X / d) := by
          have h := Del_mono hβ0' hβ1 hNX
          linarith
        have hbr : (0 : ℝ) ≤ (d : ℝ) ^ (-β) * (Del β X - Del β (X / d)) :=
          mul_nonneg (Real.rpow_nonneg (by positivity) _) hDd0
        have hB : (d : ℝ) ^ (-β) * (Del β X - Del β (X / d)) ≤ 2 * (X : ℝ) ^ (-β) := by
          have hXb : (0 : ℝ) ≤ (X : ℝ) ^ (-β) := Real.rpow_nonneg (by positivity) _
          have h1 : Del β X - Del β (X / d) ≤ ((X / d : ℕ) : ℝ) ^ (-β) := by linarith
          have h2 : (d : ℝ) ^ (-β) * (Del β X - Del β (X / d))
              ≤ (d : ℝ) ^ (-β) * ((X / d : ℕ) : ℝ) ^ (-β) :=
            mul_le_mul_of_nonneg_left h1 (Real.rpow_nonneg (by positivity) _)
          exact h2.trans (mul_N_rpow_le hβ0' hβ1 hd1 hd4)
        calc a d * ((d : ℝ) ^ (-β) * (Del β X - Del β (X / d)))
            ≤ |a d| * ((d : ℝ) ^ (-β) * (Del β X - Del β (X / d))) :=
              mul_le_mul_of_nonneg_right (le_abs_self _) hbr
          _ ≤ 1 * ((d : ℝ) ^ (-β) * (Del β X - Del β (X / d))) :=
              mul_le_mul_of_nonneg_right (habs d) hbr
          _ ≤ 2 * (X : ℝ) ^ (-β) := by rw [one_mul]; exact hB
      have h2 := Finset.sum_le_sum hle
      have h4 : ∑ d ∈ Icc 1 Y, 2 * (X : ℝ) ^ (-β) = 2 * (X : ℝ) ^ (-β) * (Y : ℝ) := by
        rw [show ∑ d ∈ Icc 1 Y, 2 * (X : ℝ) ^ (-β) = (Y : ℝ) * (2 * (X : ℝ) ^ (-β)) by
          simp [Finset.sum_const, Nat.card_Icc, mul_comm, mul_left_comm, mul_assoc]]
        ring
      linarith
    rw [hid, hneg]
    linarith
  have hA : (0 : ℝ) ≤ (X : ℝ) ^ (1 - β) / (1 - β) := by positivity
  have hAS : (X : ℝ) ^ (1 - β) / (1 - β) * (∑ d ∈ Icc 1 Y, a d * (1 / (d : ℝ)))
      ≤ (X : ℝ) ^ (1 - β) / (1 - β) * (L 1 + 2 * M / ((Y : ℝ) + 1)) :=
    mul_le_mul_of_nonneg_left hS hA
  rw [hstep]
  linarith


theorem G_upper_of_lower {a : ℕ → ℝ} {M : ℝ} {L : ℝ → ℝ}
    (habs : ∀ n, |a n| ≤ 1)
    (hpt : ∀ N, |∑ d ∈ Icc 1 N, a d| ≤ M)
    (htend : ∀ s : ℝ, 0 < s →
      Tendsto (fun N : ℕ => ∑ d ∈ Icc 1 N, a d / (d : ℝ) ^ s) atTop (nhds (L s)))
    {δ : ℝ} (hδ : 0 ≤ δ) {β : ℝ} (hβlower : -δ ≤ L β) (hβ0 : 0 < β) (hβ1 : β < 1) {X Y : ℕ} (hY : 1 ≤ Y)
      (hYX : 4 * Y ≤ X) :
    ∑ k ∈ Icc 1 X, (∑ d ∈ k.divisors, a d) * (k : ℝ) ^ (-β)
      ≤ (X : ℝ) ^ (1 - β) / (1 - β) * (L 1 + 4 * M / ((Y : ℝ) + 1))
        + (1 / (1 - β)) * (2 * M / ((Y : ℝ) + 1) ^ β + δ) + 4 * (X : ℝ) ^ (-β) * Y := by
  have hβ0' : 0 < β := hβ0
  have hkey : ∑ k ∈ Icc 1 X, (∑ d ∈ k.divisors, a d) * (k : ℝ) ^ (-β)
      = ∑ d ∈ Icc 1 X, a d * ((d : ℝ) ^ (-β) * Hp β (X / d)) := by
    rw [sum_divisors_interchange]
    refine Finset.sum_congr rfl (fun d _ => ?_)
    congr 1
    unfold Hp
    rw [Finset.mul_sum]
    refine Finset.sum_congr rfl (fun m _ => ?_)
    push_cast
    rw [← Real.mul_rpow (by positivity : (0 : ℝ) ≤ (d : ℝ)) (by positivity : (0 : ℝ) ≤ (m : ℝ))]
  have hsplit : ∑ d ∈ Icc 1 X, a d * ((d : ℝ) ^ (-β) * Hp β (X / d))
      = ∑ d ∈ Icc 1 Y, a d * ((d : ℝ) ^ (-β) * Hp β (X / d))
        + ∑ d ∈ Ioc Y X, a d * ((d : ℝ) ^ (-β) * Hp β (X / d)) :=
    Icc_one_split (fun d => a d * ((d : ℝ) ^ (-β) * Hp β (X / d))) (Y := Y) (X := X) (by omega)
  have hhead := head_bound_of_lower habs hpt htend hδ hβlower hβ0 hβ1 hY hYX
  have htail := tail_bound hpt hβ0' hβ1 hY hYX
  have ht2 : 2 * M * ((X : ℝ) ^ (1 - β) / ((1 - β) * ((Y : ℝ) + 1)))
      = (X : ℝ) ^ (1 - β) / (1 - β) * (2 * M / ((Y : ℝ) + 1)) := by
    have hs0 : (1 - β) ≠ 0 := by linarith
    have hYr : ((Y : ℝ) + 1) ≠ 0 := by positivity
    field_simp
  have htail' : |∑ d ∈ Ioc Y X, a d * ((d : ℝ) ^ (-β) * Hp β (X / d))|
      ≤ (X : ℝ) ^ (1 - β) / (1 - β) * (2 * M / ((Y : ℝ) + 1)) := by
    rw [← ht2]; exact htail
  have htailsum : ∑ d ∈ Ioc Y X, a d * ((d : ℝ) ^ (-β) * Hp β (X / d))
      ≤ (X : ℝ) ^ (1 - β) / (1 - β) * (2 * M / ((Y : ℝ) + 1)) :=
    (le_abs_self _).trans htail'
  have hcomb : (X : ℝ) ^ (1 - β) / (1 - β) * (2 * M / ((Y : ℝ) + 1))
      + (X : ℝ) ^ (1 - β) / (1 - β) * (2 * M / ((Y : ℝ) + 1))
      = (X : ℝ) ^ (1 - β) / (1 - β) * (4 * M / ((Y : ℝ) + 1)) := by ring
  rw [hkey, hsplit]
  linarith [hhead, htailsum, hcomb]


theorem pintzLowerBound_of_lower {a : ℕ → ℝ} {M : ℝ} {L : ℝ → ℝ}
    (habs : ∀ n, |a n| ≤ 1)
    (hpt : ∀ N, |∑ d ∈ Icc 1 N, a d| ≤ M)
    (hcn : ∀ k : ℕ, 0 ≤ ∑ d ∈ k.divisors, a d)
    (hcs : ∀ j : ℕ, 0 < j → 1 ≤ ∑ d ∈ (j ^ 2).divisors, a d)
    (htend : ∀ s : ℝ, 0 < s →
      Tendsto (fun N : ℕ => ∑ d ∈ Icc 1 N, a d / (d : ℝ) ^ s) atTop (nhds (L s)))
    {δ : ℝ} (hδ : 0 ≤ δ) (hpoint : -δ ≤ L (signPoint M))
    (hδbudget : Real.log ((1000 : ℝ) *
      ((⌈1000 * M * (Real.log M + 16)⌉₊ : ℕ) : ℝ)) * δ ≤ 0.008502)
    (hM : 1000000 ≤ M) :
    1 / (2 * (Real.log M + 16)) ≤ L 1 := by
  set T : ℝ := Real.log M + 16 with hT
  have hMpos : (0 : ℝ) < M := by linarith
  have hMge1 : (1 : ℝ) ≤ M := by linarith
  have hT16 : 16 ≤ T := by
    have h := Real.log_nonneg hMge1
    simp only [hT]; linarith
  have hMT : 16000000 ≤ M * T := by
    have h : 1000000 * 16 ≤ M * T :=
      mul_le_mul hM hT16 (by norm_num) (by linarith)
    linarith
  set Y : ℕ := ⌈1000 * M * T⌉₊ with hYdef
  set X : ℕ := 1000 * Y with hXdef
  have hYlo : 1000 * M * T ≤ (Y : ℝ) := Nat.le_ceil _
  have hYhi : (Y : ℝ) < 1000 * M * T + 1 := Nat.ceil_lt_add_one (by positivity)
  have hY1 : 1 ≤ Y := by
    have h : (1 : ℝ) ≤ (Y : ℝ) := by linarith
    exact_mod_cast h
  have hXeq : (X : ℝ) = 1000 * (Y : ℝ) := by
    simp only [hXdef]
    push_cast
    ring
  have hXpos : (0 : ℝ) < (X : ℝ) := by rw [hXeq]; positivity
  have h4YX : 4 * Y ≤ X := by
    have h : ((4 * Y : ℕ) : ℝ) ≤ (X : ℝ) := by
      push_cast
      rw [hXeq]
      nlinarith
    exact_mod_cast h
  have hX25 : 25 ≤ X := by
    have : 4 * 1 ≤ 4 * Y := Nat.mul_le_mul_left 4 hY1
    omega
  -- `log X` estimates
  have hXbig : ((1.6e13 : ℝ)) ≤ (X : ℝ) := by
    rw [hXeq]
    nlinarith [hYlo, hMT]
  have hexp20 : Real.exp 20 ≤ 1.6e13 := by
    have h1 : Real.exp 1 ^ 20 ≤ 2.7182818286 ^ 20 :=
      pow_le_pow_left₀ (Real.exp_pos 1).le Real.exp_one_lt_d9.le 20
    have h2 : Real.exp (20 : ℝ) = Real.exp 1 ^ 20 := by
      rw [show (20 : ℝ) = ((20 : ℕ) : ℝ) * 1 by norm_num, Real.exp_nat_mul]
    rw [h2]
    exact h1.trans (by norm_num)
  have hlogX20 : 20 ≤ Real.log X := by
    rw [Real.le_log_iff_exp_le hXpos]
    exact hexp20.trans hXbig
  have hlogXpos : 0 < Real.log X := by linarith
  have hXle : (X : ℝ) ≤ 1001000 * (M * T) := by
    rw [hXeq]; nlinarith [hYhi, hMT]
  have hlog_two : Real.log 2 < 0.6931471808 := Real.log_two_lt_d9
  have hlog1001 : Real.log 1001000 ≤ 14 := by
    have h1 : Real.log 1001000 ≤ Real.log ((2 ^ 20 : ℕ) : ℝ) := by
      apply Real.log_le_log (by norm_num)
      norm_num
    have h2 : Real.log ((2 ^ 20 : ℕ) : ℝ) = 20 * Real.log 2 := by
      rw [Nat.cast_pow, Nat.cast_ofNat, Real.log_pow]
      push_cast
      ring
    rw [h2] at h1
    linarith
  have hexp3 : (20 : ℝ) ≤ Real.exp 3 := by
    have h1 : (2.7182818283 : ℝ) ^ 3 ≤ Real.exp 1 ^ 3 :=
      pow_le_pow_left₀ (by norm_num) Real.exp_one_gt_d9.le 3
    have h2 : Real.exp (3 : ℝ) = Real.exp 1 ^ 3 := by
      rw [show (3 : ℝ) = ((3 : ℕ) : ℝ) * 1 by norm_num, Real.exp_nat_mul]
    rw [h2]
    exact (by norm_num : (20 : ℝ) ≤ 2.7182818283 ^ 3).trans h1
  have hlog20 : Real.log 20 ≤ 3 := by
    rw [Real.log_le_iff_le_exp (by norm_num)]
    exact hexp3
  have hTpos : 0 < T := by linarith
  have hlogT : Real.log T ≤ T / 20 + 2 := by
    have h1 := Real.log_le_sub_one_of_pos (show (0 : ℝ) < T / 20 by linarith)
    rw [Real.log_div (by linarith : T ≠ 0) (by norm_num : (20 : ℝ) ≠ 0)] at h1
    linarith
  have hlogX105 : Real.log X ≤ 1.05 * T := by
    have h1 : Real.log X ≤ Real.log (1001000 * (M * T)) := Real.log_le_log hXpos hXle
    have h2 : Real.log (1001000 * (M * T)) = Real.log 1001000 + Real.log M + Real.log T := by
      rw [Real.log_mul (by norm_num : (1001000 : ℝ) ≠ 0) (by positivity : M * T ≠ 0),
        Real.log_mul (ne_of_gt hMpos) (ne_of_gt hTpos)]
      ring
    have hMdef : Real.log M = T - 16 := by simp only [hT]; ring
    linarith
  -- the exponent `s = 1/log X` and `β = 1 - s`
  set s : ℝ := 1 / Real.log X with hsdef
  have hs0 : 0 < s := by rw [hsdef]; positivity
  have hs20 : s ≤ 1 / 20 := by
    rw [hsdef]
    exact one_div_le_one_div_of_le (by norm_num) hlogX20
  have hslog : s * Real.log X = 1 := by
    rw [hsdef]; field_simp
  set β : ℝ := 1 - s with hβdef
  have hβ19 : 19 / 20 ≤ β := by rw [hβdef]; linarith
  have hβ1 : β < 1 := by rw [hβdef]; linarith
  have hβ0 : 0 < β := by linarith
  have h1ms : 1 - β = s := by rw [hβdef]; ring
  have hnegs : -β = s - 1 := by rw [hβdef]; ring
  have hXs : (X : ℝ) ^ s = Real.exp 1 := by
    rw [Real.rpow_def_of_pos hXpos, mul_comm, hslog]
  have hX1mβ : (X : ℝ) ^ (1 - β) = Real.exp 1 := by rw [h1ms, hXs]
  have hXnegβ : (X : ℝ) ^ (-β) = Real.exp 1 / (X : ℝ) := by
    rw [hnegs, Real.rpow_sub hXpos, hXs, Real.rpow_one]
  have hinvT : (1 - β) = (Real.log X)⁻¹ := by
    rw [h1ms, hsdef]; ring
  -- apply the two hyperbola bounds
  have hXcast : (X : ℝ) = (1000 : ℝ) * ((⌈1000 * M * (Real.log M + 16)⌉₊ : ℕ) : ℝ) := by
    rw [hXeq, hYdef, hT]
  have hβeq : β = signPoint M := by
    rw [hβdef, hsdef, hXcast, signPoint]
  have hβlower : -δ ≤ L β := by
    rw [hβeq]
    exact hpoint
  have hup := G_upper_of_lower habs hpt htend hδ hβlower hβ0 hβ1 hY1 h4YX
  have hδbudgetX : Real.log (X : ℝ) * δ ≤ 0.008502 := by
    rw [hXcast]
    exact hδbudget
  have hlow := G_lower hcn hcs (β := β) (le_of_lt hβ0) hβ1.le hX25
  have hup' : ∑ k ∈ Icc 1 X, (∑ d ∈ k.divisors, a d) * (k : ℝ) ^ (-β)
      ≤ Real.exp 1 * Real.log X * (L 1 + 4 * M / ((Y : ℝ) + 1))
        + Real.log X * (2 * M / ((Y : ℝ) + 1) ^ β + δ)
        + 4 * (Real.exp 1 / (X : ℝ)) * Y := by
    have h1 : (X : ℝ) ^ (1 - β) / (1 - β) = Real.exp 1 * Real.log X := by
      rw [hX1mβ, hinvT, div_inv_eq_mul]
    have h2 : (1 / (1 - β)) = Real.log X := by
      rw [hinvT, one_div, inv_inv]
    have h3 : (X : ℝ) ^ (-β) = Real.exp 1 / (X : ℝ) := hXnegβ
    rw [h1, h2, h3] at hup
    exact hup
  -- error term estimates
  have hY1pos : (0 : ℝ) < (Y : ℝ) + 1 := by positivity
  have hratio1 : 4 * M / ((Y : ℝ) + 1) ≤ 4 / (1000 * T) := by
    rw [div_le_div_iff₀ hY1pos (by positivity)]
    nlinarith [hYlo]
  have hratio1pos : (0 : ℝ) ≤ 4 * M / ((Y : ℝ) + 1) := by positivity
  have hE1 : Real.exp 1 * Real.log X * (4 * M / ((Y : ℝ) + 1)) ≤ 0.011417 := by
    have he : Real.exp 1 ≤ 2.7182818286 := Real.exp_one_lt_d9.le
    have he0 : (0 : ℝ) ≤ Real.exp 1 := (Real.exp_pos 1).le
    have step1 : Real.exp 1 * Real.log X ≤ 2.7182818286 * (1.05 * T) :=
      mul_le_mul he hlogX105 hlogXpos.le (by norm_num)
    have step2 : Real.exp 1 * Real.log X * (4 * M / ((Y : ℝ) + 1))
        ≤ (2.7182818286 * (1.05 * T)) * (4 / (1000 * T)) :=
      mul_le_mul step1 hratio1 hratio1pos (by positivity)
    have step3 : (2.7182818286 * (1.05 * T)) * (4 / (1000 * T)) = 0.01141678368012 := by
      field_simp
      ring
    linarith
  have hY1X : (Y : ℝ) + 1 ≤ (X : ℝ) := by
    rw [hXeq]; nlinarith
  have hYs : ((Y : ℝ) + 1) ^ s ≤ Real.exp 1 := by
    rw [Real.rpow_def_of_pos hY1pos]
    apply Real.exp_le_exp.2
    have hlogle : Real.log ((Y : ℝ) + 1) ≤ Real.log X := Real.log_le_log hY1pos hY1X
    have h := mul_le_mul_of_nonneg_left hlogle hs0.le
    calc Real.log ((Y : ℝ) + 1) * s = s * Real.log ((Y : ℝ) + 1) := by ring
      _ ≤ s * Real.log X := h
      _ = 1 := hslog
  have hpow : ((Y : ℝ) + 1) ^ β = ((Y : ℝ) + 1) / ((Y : ℝ) + 1) ^ s := by
    rw [hβdef, show 1 - s = 1 + (-s) by ring, Real.rpow_add hY1pos, Real.rpow_one,
      show (-s) = -(s) by ring, Real.rpow_neg hY1pos.le]
    ring
  have hinvpow : 1 / ((Y : ℝ) + 1) ^ β ≤ Real.exp 1 / ((Y : ℝ) + 1) := by
    rw [hpow, one_div_div]
    exact (div_le_div_iff_of_pos_right hY1pos).2 hYs
  have hratio2 : 2 * M / ((Y : ℝ) + 1) ^ β ≤ 2 * M * Real.exp 1 / ((Y : ℝ) + 1) := by
    have hM2 : (0 : ℝ) ≤ 2 * M := by linarith
    have h1 : 2 * M * (1 / ((Y : ℝ) + 1) ^ β) ≤ 2 * M * (Real.exp 1 / ((Y : ℝ) + 1)) :=
      mul_le_mul_of_nonneg_left hinvpow hM2
    calc 2 * M / ((Y : ℝ) + 1) ^ β = 2 * M * (1 / ((Y : ℝ) + 1) ^ β) := by rw [mul_one_div]
      _ ≤ 2 * M * (Real.exp 1 / ((Y : ℝ) + 1)) := h1
      _ = 2 * M * Real.exp 1 / ((Y : ℝ) + 1) := by ring
  have hE2 : Real.log X * (2 * M / ((Y : ℝ) + 1) ^ β) ≤ 0.005709 := by
    have step1 : Real.log X * (2 * M / ((Y : ℝ) + 1) ^ β)
        ≤ Real.log X * (2 * M * Real.exp 1 / ((Y : ℝ) + 1)) :=
      mul_le_mul_of_nonneg_left hratio2 hlogXpos.le
    have hratio3 : 2 * M * Real.exp 1 / ((Y : ℝ) + 1) ≤ 2 * Real.exp 1 / (1000 * T) := by
      rw [div_le_div_iff₀ hY1pos (by positivity)]
      have h1 : 1000 * M * T ≤ (Y : ℝ) + 1 := by linarith
      have h2 : 2 * Real.exp 1 * (1000 * M * T) ≤ 2 * Real.exp 1 * ((Y : ℝ) + 1) :=
        mul_le_mul_of_nonneg_left h1 (by positivity)
      nlinarith
    have step2 : Real.log X * (2 * M * Real.exp 1 / ((Y : ℝ) + 1))
        ≤ (1.05 * T) * (2 * Real.exp 1 / (1000 * T)) := by
      apply mul_le_mul hlogX105 hratio3
      · positivity
      · linarith
    have he : Real.exp 1 ≤ 2.7182818286 := Real.exp_one_lt_d9.le
    have step3 : (1.05 * T) * (2 * Real.exp 1 / (1000 * T)) ≤ (1.05 * T) * (2 * 2.7182818286 / (1000 * T)) := by
      have hT9 : (0 : ℝ) < 1000 * T := by linarith
      apply mul_le_mul_of_nonneg_left _ (by linarith : (0 : ℝ) ≤ 1.05 * T)
      rw [div_le_div_iff₀ hT9 hT9]
      nlinarith
    have step4 : (1.05 * T) * (2 * 2.7182818286 / (1000 * T)) ≤ 0.0057083919006 := by
      have hTne : T ≠ 0 := ne_of_gt hTpos
      have h1 : (1.05 * T) * (2 * 2.7182818286 / (1000 * T)) = 0.00570839184006 := by
        field_simp
        ring
      rw [h1]
      norm_num
    linarith
  have hE3 : 4 * (Real.exp 1 / (X : ℝ)) * Y ≤ 0.010874 := by
    have hXY : (Y : ℝ) ≤ (X : ℝ) / 1000 := by rw [hXeq]; nlinarith
    have he : Real.exp 1 ≤ 2.7182818286 := Real.exp_one_lt_d9.le
    have he0 : (0 : ℝ) ≤ Real.exp 1 := (Real.exp_pos 1).le
    have hYXle : (Y : ℝ) / (X : ℝ) ≤ 1 / 1000 := by
      rw [div_le_iff₀ hXpos]
      calc (Y : ℝ) ≤ (X : ℝ) / 1000 := hXY
        _ = (1 / 1000) * (X : ℝ) := by ring
    have hstep : 4 * (Real.exp 1 / (X : ℝ)) * Y = 4 * Real.exp 1 * ((Y : ℝ) / (X : ℝ)) := by
      rw [div_eq_mul_inv, div_eq_mul_inv]
      ring
    rw [hstep]
    have h1 : 4 * Real.exp 1 * ((Y : ℝ) / (X : ℝ)) ≤ 4 * 2.7182818286 * (1 / 1000) := by
      have h2 : 4 * Real.exp 1 ≤ 4 * 2.7182818286 := by nlinarith [he]
      have h3 : (0 : ℝ) ≤ 4 * 2.7182818286 := by norm_num
      exact mul_le_mul h2 hYXle (by positivity) h3
    linarith
  -- combine
  have hexpand : Real.exp 1 * Real.log X * (L 1 + 4 * M / ((Y : ℝ) + 1))
      = Real.exp 1 * Real.log X * L 1 + Real.exp 1 * Real.log X * (4 * M / ((Y : ℝ) + 1)) := by
    ring
  have hδexpand : Real.log X * (2 * M / ((Y : ℝ) + 1) ^ β + δ) =
      Real.log X * (2 * M / ((Y : ℝ) + 1) ^ β) + Real.log X * δ := by ring
  have hCpos : 0 < (1.4356 : ℝ) - Real.log X * δ := by
    linarith only [hδbudgetX]
  have hmain : (1.4356 : ℝ) - Real.log X * δ ≤ Real.exp 1 * Real.log X * L 1 := by
    have h1 := hlow.trans hup'
    linarith only [hexpand, hδexpand, hE1, hE2, hE3, h1]
  have hELpos : (0 : ℝ) < Real.exp 1 * Real.log X := by positivity
  have hLpos : (0 : ℝ) < L 1 := by
    rcases le_or_gt (L 1) 0 with h | h
    · have hneg : Real.exp 1 * Real.log X * L 1 ≤ 0 := by nlinarith [hELpos, h]
      linarith
    · exact h
  have hbound : ((1.4356 : ℝ) - Real.log X * δ) / (Real.exp 1 * Real.log X) ≤ L 1 := by
    rw [div_le_iff₀ hELpos]
    linarith only [hmain]
  have hlogXle : Real.exp 1 * Real.log X ≤ 2.854196 * T := by
    have he : Real.exp 1 ≤ 2.7182818286 := Real.exp_one_lt_d9.le
    have h := mul_le_mul he hlogX105 hlogXpos.le (by norm_num : (0 : ℝ) ≤ 2.7182818286)
    nlinarith
  have hstep2 : ((1.4356 : ℝ) - Real.log X * δ) / (2.854196 * T) ≤
      (1.4356 - Real.log X * δ) / (Real.exp 1 * Real.log X) := by
    rw [div_le_div_iff₀ (by positivity) hELpos]
    nlinarith only [mul_le_mul_of_nonneg_left hlogXle hCpos.le]
  have hstep3 : (1 : ℝ) / (2 * T) ≤ (1.4356 - Real.log X * δ) / (2.854196 * T) := by
    rw [div_le_div_iff₀ (by positivity) (by positivity)]
    nlinarith only [mul_le_mul_of_nonneg_right hδbudgetX hTpos.le]
  have hfin : (1 : ℝ) / (2 * T) ≤ L 1 := hstep3.trans (hstep2.trans hbound)
  have hTexp : 2 * (Real.log M + 16) = 2 * T := by rw [hT]
  rw [hTexp]
  exact hfin


/-- The same quantitative Pintz conclusion remains valid when the value at the
original `signPoint M` is allowed to be as negative as `-0.008502 / log X`.
There is no interval hypothesis and no change to `signPoint M`. -/
theorem pintzLowerBound_of_negative_allowance {a : ℕ → ℝ} {M : ℝ} {L : ℝ → ℝ}
    (habs : ∀ n, |a n| ≤ 1)
    (hpt : ∀ N, |∑ d ∈ Icc 1 N, a d| ≤ M)
    (hcn : ∀ k : ℕ, 0 ≤ ∑ d ∈ k.divisors, a d)
    (hcs : ∀ j : ℕ, 0 < j → 1 ≤ ∑ d ∈ (j ^ 2).divisors, a d)
    (htend : ∀ s : ℝ, 0 < s →
      Tendsto (fun N : ℕ => ∑ d ∈ Icc 1 N, a d / (d : ℝ) ^ s) atTop (nhds (L s)))
    (hpoint : -(0.008502 / Real.log ((1000 : ℝ) *
      ((⌈1000 * M * (Real.log M + 16)⌉₊ : ℕ) : ℝ))) ≤ L (signPoint M))
    (hM : 1000000 ≤ M) :
    1 / (2 * (Real.log M + 16)) ≤ L 1 := by
  have hlog : 0 < Real.log ((1000 : ℝ) *
      ((⌈1000 * M * (Real.log M + 16)⌉₊ : ℕ) : ℝ)) := by
    have hlt := signPoint_lt_one (M := M) (show (1 : ℝ) ≤ M by linarith)
    have hinv : 0 < 1 / Real.log ((1000 : ℝ) *
        ((⌈1000 * M * (Real.log M + 16)⌉₊ : ℕ) : ℝ)) := by
      simp only [signPoint] at hlt
      linarith
    exact one_div_pos.1 hinv
  have hδ : 0 ≤ 0.008502 / Real.log ((1000 : ℝ) *
      ((⌈1000 * M * (Real.log M + 16)⌉₊ : ℕ) : ℝ)) :=
    div_nonneg (by norm_num) hlog.le
  refine pintzLowerBound_of_lower habs hpt hcn hcs htend
    (δ := 0.008502 / Real.log ((1000 : ℝ) *
      ((⌈1000 * M * (Real.log M + 16)⌉₊ : ℕ) : ℝ))) hδ hpoint ?_ hM
  have heq : Real.log ((1000 : ℝ) *
      ((⌈1000 * M * (Real.log M + 16)⌉₊ : ℕ) : ℝ)) *
      (0.008502 / Real.log ((1000 : ℝ) *
      ((⌈1000 * M * (Real.log M + 16)⌉₊ : ℕ) : ℝ))) = 0.008502 := by
    field_simp [ne_of_gt hlog]
  rw [heq]

#print axioms A343099.PintzPoint.pintzLowerBound_of_lower
#print axioms A343099.PintzPoint.pintzLowerBound_of_negative_allowance

end A343099.PintzPoint
#print axioms A343099.PintzPoint.head_bound_of_lower
#print axioms A343099.PintzPoint.G_upper_of_lower

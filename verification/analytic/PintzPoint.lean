import Mathlib

/-!
# A Pintz-type lower bound for `L 1` from bounded partial sums (Stage 1)

We formalise, from scratch, the real-analytic core of the following classical
statement: for a coefficient sequence `a : ℕ → ℝ` whose partial sums are bounded
by `M`, whose convolution with `1` is nonnegative and `≥ 1` on squares, and whose
Dirichlet series `L` is nonnegative on `[19/20, 1)`, one has
`1 / (2 * (log M + 16)) ≤ L 1` for `M ≥ 10^6`.

Stage 1 here provides the two elementary inputs used by the hyperbola argument:

* `rpow_tangent` — the tangent-line inequality for `t ↦ t ^ p`, `0 ≤ p ≤ 1`
  (Bernoulli's inequality for real exponents);
* the function `Hp β N = ∑_{m ≤ N} m^{-β}` and the deviation
  `Del β N = N^{1-β}/(1-β) - Hp β N` together with the four bounds
  `0 ≤ Del`, `Del ≤ 1/(1-β)`, monotonicity, and the two-term difference bound
  `Del N' ≤ Del N + N^{-β} - N'^{-β}`.
-/

namespace A343099.PintzPoint

set_option maxHeartbeats 1600000

open Finset Filter
open scoped Topology

/-! ## 0. Tangent line for `t ↦ t ^ p`, `0 ≤ p ≤ 1` -/

theorem rpow_tangent {p u v : ℝ} (hp0 : 0 ≤ p) (hp1 : p ≤ 1) (hu : 0 < u) (hv : 0 ≤ v) :
    v ^ p ≤ u ^ p + p * u ^ (p - 1) * (v - u) := by
  set x : ℝ := (v - u) / u with hx
  have h1 : v = u * (1 + x) := by
    rw [hx]; field_simp; ring
  have h2 : -1 ≤ x := by rw [hx, le_div_iff₀ hu]; linarith
  have h3 : 0 ≤ 1 + x := by linarith
  have hb : (1 + x) ^ p ≤ 1 + p * x := rpow_one_add_le_one_add_mul_self h2 hp0 hp1
  have hu0 : 0 ≤ u := hu.le
  calc v ^ p = (u * (1 + x)) ^ p := by rw [h1]
    _ = u ^ p * (1 + x) ^ p := Real.mul_rpow hu0 h3
    _ ≤ u ^ p * (1 + p * x) :=
        mul_le_mul_of_nonneg_left hb (Real.rpow_nonneg hu0 _)
    _ = u ^ p + p * u ^ (p - 1) * (v - u) := by
        rw [hx, Real.rpow_sub_one hu.ne']
        field_simp

/-! ## 1. The partial sum `Hp β N = ∑_{m ≤ N} m^{-β}` -/

/-- `Hp β N = ∑_{m = 1}^{N} m^{-β}`. -/
noncomputable def Hp (β : ℝ) (N : ℕ) : ℝ := ∑ m ∈ Icc 1 N, (m : ℝ) ^ (-β)

/-- `Del β N = N^{1-β}/(1-β) - Hp β N`, the error of the integral test. -/
noncomputable def Del (β : ℝ) (N : ℕ) : ℝ := (N : ℝ) ^ (1 - β) / (1 - β) - Hp β N

theorem Hp_zero (β : ℝ) : Hp β 0 = 0 := by simp [Hp]

theorem Hp_succ (β : ℝ) (N : ℕ) :
    Hp β (N + 1) = Hp β N + ((N : ℝ) + 1) ^ (-β) := by
  unfold Hp
  rw [sum_Icc_succ_top (by omega)]
  push_cast
  ring

theorem Hp_mono (β : ℝ) {n N : ℕ} (h : n ≤ N) : Hp β n ≤ Hp β N := by
  unfold Hp
  exact sum_le_sum_of_subset_of_nonneg (Icc_subset_Icc le_rfl h)
    (fun m _ _ => Real.rpow_nonneg (Nat.cast_nonneg m) _)

theorem Hp_nonneg (β : ℝ) (N : ℕ) : 0 ≤ Hp β N := by
  unfold Hp
  exact sum_nonneg (fun m _ => Real.rpow_nonneg (Nat.cast_nonneg m) _)

theorem Del_zero {β : ℝ} (hβ1 : β < 1) : Del β 0 = 0 := by
  have : (0 : ℝ) < 1 - β := by linarith
  simp [Del, Hp, Real.zero_rpow (ne_of_gt this)]

/-- Difference of consecutive `Del` values. -/
theorem Del_succ_sub {β : ℝ} (N : ℕ) :
    Del β (N + 1) - Del β N
      = (((N : ℝ) + 1) ^ (1 - β) - (N : ℝ) ^ (1 - β)) / (1 - β)
        - ((N : ℝ) + 1) ^ (-β) := by
  simp only [Del, Hp_succ]
  push_cast
  ring

/-- The integral test step, lower half. -/
theorem Del_step_lower {β : ℝ} (hβ0 : 0 < β) (hβ1 : β < 1) (N : ℕ) :
    Del β N ≤ Del β (N + 1) := by
  have hs0 : 0 < 1 - β := by linarith
  have ht := rpow_tangent (p := 1 - β) (u := (N : ℝ) + 1) (v := (N : ℝ))
    hs0.le (by linarith) (by positivity) (by positivity)
  rw [show (1 - β) - 1 = -β by ring, show (N : ℝ) - ((N : ℝ) + 1) = -1 by ring,
    mul_neg_one] at ht
  have key : ((N : ℝ) + 1) ^ (-β)
      ≤ (((N : ℝ) + 1) ^ (1 - β) - (N : ℝ) ^ (1 - β)) / (1 - β) := by
    rw [le_div_iff₀ hs0]
    linarith
  linarith [Del_succ_sub (β := β) N]

/-- The integral test step, upper half. -/
theorem Del_step_upper {β : ℝ} (hβ0 : 0 < β) (hβ1 : β < 1) {N : ℕ} (hN : 1 ≤ N) :
    Del β (N + 1) ≤ Del β N + (N : ℝ) ^ (-β) - ((N : ℝ) + 1) ^ (-β) := by
  have hs0 : 0 < 1 - β := by linarith
  have hNr : (0 : ℝ) < N := by exact_mod_cast hN
  have ht := rpow_tangent (p := 1 - β) (u := (N : ℝ)) (v := (N : ℝ) + 1)
    hs0.le (by linarith) hNr (by positivity)
  rw [show (1 - β) - 1 = -β by ring, show (N : ℝ) + 1 - (N : ℝ) = 1 by ring,
    mul_one] at ht
  have key : (((N : ℝ) + 1) ^ (1 - β) - (N : ℝ) ^ (1 - β)) / (1 - β) ≤ (N : ℝ) ^ (-β) := by
    rw [div_le_iff₀ hs0]
    linarith
  linarith [Del_succ_sub (β := β) N]

theorem Del_mono {β : ℝ} (hβ0 : 0 < β) (hβ1 : β < 1) {n N : ℕ} (h : n ≤ N) :
    Del β n ≤ Del β N := by
  induction N, h using Nat.le_induction with
  | base => exact le_rfl
  | succ n _ ih => exact ih.trans (Del_step_lower hβ0 hβ1 n)

theorem Del_nonneg {β : ℝ} (hβ0 : 0 < β) (hβ1 : β < 1) (N : ℕ) : 0 ≤ Del β N := by
  have h := Del_mono hβ0 hβ1 (Nat.zero_le N)
  rwa [Del_zero hβ1] at h

/-- Two-term difference bound for the integral-test error. -/
theorem Del_diff {β : ℝ} (hβ0 : 0 < β) (hβ1 : β < 1) {n N : ℕ} (hn : 1 ≤ n) (h : n ≤ N) :
    Del β N ≤ Del β n + (n : ℝ) ^ (-β) - (N : ℝ) ^ (-β) := by
  induction N, h using Nat.le_induction with
  | base => simp
  | succ m hm ih =>
      have h1 := Del_step_upper hβ0 hβ1 (le_trans hn hm)
      push_cast at h1 ⊢
      linarith

theorem Del_le {β : ℝ} (hβ0 : 0 < β) (hβ1 : β < 1) (N : ℕ) : Del β N ≤ 1 / (1 - β) := by
  have hs0 : 0 < 1 - β := by linarith
  rcases Nat.eq_zero_or_pos N with rfl | hN
  · rw [Del_zero hβ1]; positivity
  · have h1 := Del_diff hβ0 hβ1 (le_refl 1) hN
    have hD1 : Del β 1 = 1 / (1 - β) - 1 := by simp [Del, Hp]
    have : (0 : ℝ) ≤ (N : ℝ) ^ (-β) := Real.rpow_nonneg (Nat.cast_nonneg N) _
    simp only [Nat.cast_one, Real.one_rpow] at h1
    linarith

theorem Hp_le {β : ℝ} (hβ0 : 0 < β) (hβ1 : β < 1) (N : ℕ) :
    Hp β N ≤ (N : ℝ) ^ (1 - β) / (1 - β) := by
  have h := Del_nonneg hβ0 hβ1 N
  unfold Del at h
  linarith

/-! ## 2. Abel summation -/

/-- Split `Icc 1 X` at `Y`. -/
theorem Icc_one_split (f : ℕ → ℝ) {Y X : ℕ} (h : Y ≤ X) :
    ∑ d ∈ Icc 1 X, f d = ∑ d ∈ Icc 1 Y, f d + ∑ d ∈ Ioc Y X, f d := by
  have h1 : Icc 1 Y = Ioc 0 Y := by
    ext x; simp only [mem_Icc, mem_Ioc]; omega
  have h2 : Icc 1 X = Ioc 0 X := by
    ext x; simp only [mem_Icc, mem_Ioc]; omega
  rw [h1, h2, sum_Ioc_consecutive f (Nat.zero_le Y) h]

/-- Abel summation, auxiliary telescoping form. -/
theorem abel_aux (b w : ℕ → ℝ) (C : ℝ) {Y X : ℕ} (hYX : Y + 1 ≤ X)
    (hS : ∀ n, Y ≤ n → n ≤ X → |∑ d ∈ Ioc Y n, b d| ≤ C)
    (hw : ∀ n, Y + 1 ≤ n → n + 1 ≤ X → w (n + 1) ≤ w n) :
    |∑ d ∈ Ioc Y X, b d * w d - (∑ d ∈ Ioc Y X, b d) * w X|
      ≤ C * (w (Y + 1) - w X) := by
  induction X, hYX using Nat.le_induction with
  | base => simp
  | succ X hX ih =>
      rw [sum_Ioc_succ_top (by omega), sum_Ioc_succ_top (by omega)]
      have ih' := ih (fun n h1 h2 => hS n h1 (by omega)) (fun n h1 h2 => hw n h1 (by omega))
      have h1 := hS X (by omega) (by omega)
      have h2 := hw X hX le_rfl
      have e : ∑ d ∈ Ioc Y X, b d * w d + b (X + 1) * w (X + 1)
            - (∑ d ∈ Ioc Y X, b d + b (X + 1)) * w (X + 1)
          = (∑ d ∈ Ioc Y X, b d * w d - (∑ d ∈ Ioc Y X, b d) * w X)
            + (∑ d ∈ Ioc Y X, b d) * (w X - w (X + 1)) := by ring
      rw [e]
      have h3 : |(∑ d ∈ Ioc Y X, b d) * (w X - w (X + 1))|
          ≤ C * (w X - w (X + 1)) := by
        rw [abs_mul, abs_of_nonneg (by linarith : (0 : ℝ) ≤ w X - w (X + 1))]
        exact mul_le_mul_of_nonneg_right h1 (by linarith)
      calc |(∑ d ∈ Ioc Y X, b d * w d - (∑ d ∈ Ioc Y X, b d) * w X)
              + (∑ d ∈ Ioc Y X, b d) * (w X - w (X + 1))|
          ≤ |∑ d ∈ Ioc Y X, b d * w d - (∑ d ∈ Ioc Y X, b d) * w X|
            + |(∑ d ∈ Ioc Y X, b d) * (w X - w (X + 1))| := abs_add_le _ _
        _ ≤ C * (w (Y + 1) - w X) + C * (w X - w (X + 1)) := by linarith [ih', h3]
        _ = C * (w (Y + 1) - w (X + 1)) := by ring

/-- Abel summation: bounded `Ioc` partial sums against a nonnegative nonincreasing weight. -/
theorem abel_bound (b w : ℕ → ℝ) (C : ℝ) (hC : 0 ≤ C) {Y X : ℕ} (hYX : Y + 1 ≤ X)
    (hS : ∀ n, Y ≤ n → n ≤ X → |∑ d ∈ Ioc Y n, b d| ≤ C)
    (hw : ∀ n, Y + 1 ≤ n → n + 1 ≤ X → w (n + 1) ≤ w n)
    (hwX : 0 ≤ w X) :
    |∑ d ∈ Ioc Y X, b d * w d| ≤ C * w (Y + 1) := by
  have key := abel_aux b w C hYX hS hw
  have h1 : |(∑ d ∈ Ioc Y X, b d) * w X| ≤ C * w X := by
    rw [abs_mul, abs_of_nonneg hwX]
    exact mul_le_mul_of_nonneg_right (hS X (by omega) le_rfl) hwX
  have e : ∑ d ∈ Ioc Y X, b d * w d
      = (∑ d ∈ Ioc Y X, b d * w d - (∑ d ∈ Ioc Y X, b d) * w X)
        + (∑ d ∈ Ioc Y X, b d) * w X := by ring
  rw [e]
  linarith [abs_add_le (∑ d ∈ Ioc Y X, b d * w d - (∑ d ∈ Ioc Y X, b d) * w X)
    ((∑ d ∈ Ioc Y X, b d) * w X)]

/-- Sums over `Ioc Y n` of a bounded-partial-sum sequence are bounded by `2M`. -/
theorem Ioc_partial (a : ℕ → ℝ) (M : ℝ)
    (hpt : ∀ N, |∑ d ∈ Icc 1 N, a d| ≤ M) {Y n : ℕ} (h : Y ≤ n) :
    |∑ d ∈ Ioc Y n, a d| ≤ 2 * M := by
  have e := Icc_one_split a h
  have h1 := hpt n
  have h2 := hpt Y
  have hsub : ∑ d ∈ Ioc Y n, a d = ∑ d ∈ Icc 1 n, a d - ∑ d ∈ Icc 1 Y, a d := by
    linarith
  rw [hsub]
  have := abs_sub (∑ d ∈ Icc 1 n, a d) (∑ d ∈ Icc 1 Y, a d)
  linarith

/-- Tail bound: the Dirichlet series is approximated by its partial sums. -/
theorem L_tail (a : ℕ → ℝ) (M : ℝ) (L : ℝ → ℝ)
    (hpt : ∀ N, |∑ d ∈ Icc 1 N, a d| ≤ M)
    (htend : ∀ s : ℝ, 0 < s →
      Tendsto (fun N : ℕ => ∑ d ∈ Icc 1 N, a d / (d : ℝ) ^ s) atTop (nhds (L s)))
    {s : ℝ} (hs : 0 < s) (N : ℕ) :
    |L s - ∑ d ∈ Icc 1 N, a d / (d : ℝ) ^ s| ≤ 2 * M / ((N : ℝ) + 1) ^ s := by
  set f : ℕ → ℝ := fun n => ∑ d ∈ Icc 1 n, a d / (d : ℝ) ^ s with hf
  have hlim : Tendsto (fun n : ℕ => |f n - f N|) atTop (nhds |L s - f N|) :=
    ((htend s hs).sub_const (f N)).abs
  have hM0 : (0 : ℝ) ≤ M := le_trans (abs_nonneg _) (hpt 0)
  refine le_of_tendsto hlim (eventually_atTop.2 ⟨N, fun n hn => ?_⟩)
  rcases eq_or_lt_of_le hn with hN | hN
  · rw [← hN, sub_self, abs_zero]
    exact div_nonneg (by linarith) (by positivity)
  · have e : f n - f N = ∑ d ∈ Ioc N n, a d * (1 / (d : ℝ) ^ s) := by
      simp only [hf, div_eq_mul_inv]
      rw [Icc_one_split _ hN.le, add_sub_cancel_left]
      simp
    rw [e]
    have hC : (0 : ℝ) ≤ 2 * M := by linarith
    have hb := abel_bound a (fun d => 1 / (d : ℝ) ^ s) (2 * M) hC (Y := N) (X := n)
      (by omega)
      (fun m hm _ => Ioc_partial a M hpt hm)
      (fun m hm _ => by
        apply one_div_le_one_div_of_le
        · exact Real.rpow_pos_of_pos (by exact_mod_cast (show 0 < m by omega)) s
        · exact Real.rpow_le_rpow (by positivity) (by exact_mod_cast (show m ≤ m + 1 by omega)) hs.le)
      (by positivity)
    calc |∑ d ∈ Ioc N n, a d * (1 / (d : ℝ) ^ s)| ≤ 2 * M * (1 / ((N : ℝ) + 1) ^ s) := by
          simpa using hb
      _ = 2 * M / ((N : ℝ) + 1) ^ s := by rw [mul_one_div]

/-! ## 3. Reindexing the divisor sum -/

theorem filter_dvd_Icc_eq_image {X d : ℕ} (hd : 1 ≤ d) :
    (Icc 1 X).filter (fun k => d ∣ k) = (Icc 1 (X / d)).image (fun m => d * m) := by
  ext k
  constructor
  · intro h
    obtain ⟨hk, hdk⟩ := Finset.mem_filter.1 h
    obtain ⟨hk1, hkX⟩ := Finset.mem_Icc.1 hk
    obtain ⟨m, hm⟩ := hdk
    have hm1 : 1 ≤ m := by
      rcases Nat.eq_zero_or_pos m with h0 | h
      · rw [h0, Nat.mul_zero] at hm; omega
      · exact h
    refine Finset.mem_image.2 ⟨m, Finset.mem_Icc.2 ⟨hm1, ?_⟩, hm.symm⟩
    rw [Nat.le_div_iff_mul_le hd]
    rw [hm] at hkX
    calc m * d = d * m := by ring
      _ ≤ X := hkX
  · intro h
    obtain ⟨m, hm, hmk⟩ := Finset.mem_image.1 h
    obtain ⟨hm1, hmX⟩ := Finset.mem_Icc.1 hm
    rw [← hmk]
    refine Finset.mem_filter.2 ⟨Finset.mem_Icc.2 ⟨?_, ?_⟩, dvd_mul_right d m⟩
    · have : 0 < d * m := Nat.mul_pos (by omega) (by omega)
      omega
    · have := (Nat.le_div_iff_mul_le hd).1 hmX
      calc d * m = m * d := by ring
        _ ≤ X := this

/-- Hyperbola-style interchange of the divisor sum. -/
theorem sum_divisors_interchange (a φ : ℕ → ℝ) (X : ℕ) :
    ∑ k ∈ Icc 1 X, (∑ d ∈ k.divisors, a d) * φ k
      = ∑ d ∈ Icc 1 X, a d * ∑ m ∈ Icc 1 (X / d), φ (d * m) := by
  have step1 : ∀ k ∈ Icc 1 X, (∑ d ∈ k.divisors, a d) * φ k
      = ∑ d ∈ (Icc 1 X).filter (fun d => d ∣ k), a d * φ k := by
    intro k hk
    obtain ⟨hk1, hkX⟩ := Finset.mem_Icc.1 hk
    rw [sum_mul]
    refine Finset.sum_congr ?_ (fun _ _ => rfl)
    ext d
    rw [Nat.mem_divisors, Finset.mem_filter, Finset.mem_Icc]
    constructor
    · rintro ⟨hdk, -⟩
      exact ⟨⟨Nat.pos_of_dvd_of_pos hdk (by omega),
        (Nat.le_of_dvd (by omega) hdk).trans hkX⟩, hdk⟩
    · rintro ⟨⟨-, -⟩, hdk⟩
      exact ⟨hdk, by omega⟩
  have step2 : ∑ k ∈ Icc 1 X, (∑ d ∈ k.divisors, a d) * φ k
      = ∑ k ∈ Icc 1 X, ∑ d ∈ (Icc 1 X).filter (fun d => d ∣ k), a d * φ k :=
    Finset.sum_congr rfl step1
  have step3 : ∑ k ∈ Icc 1 X, ∑ d ∈ (Icc 1 X).filter (fun d => d ∣ k), a d * φ k
      = ∑ d ∈ Icc 1 X, ∑ k ∈ Icc 1 X, if d ∣ k then a d * φ k else 0 := by
    simp only [sum_filter]
    exact Finset.sum_comm
  rw [step2, step3]
  refine Finset.sum_congr rfl (fun d hd => ?_)
  obtain ⟨hd1, -⟩ := Finset.mem_Icc.1 hd
  rw [← sum_filter]
  have hinj : Set.InjOn (fun m => d * m) ↑(Icc 1 (X / d)) := by
    intro x _ y _ hxy
    exact Nat.eq_of_mul_eq_mul_left (by omega) hxy
  rw [filter_dvd_Icc_eq_image (X := X) (d := d) (by omega),
    sum_image (g := fun m => d * m) hinj, mul_sum]

/-! ## 4. Floor deviations and the head-term identity -/

theorem nat_div_bounds {X d : ℕ} (hd : 1 ≤ d) (hdX : 4 * d ≤ X) :
    ((X / d : ℕ) : ℝ) ≤ (X : ℝ) / d ∧
    (X : ℝ) / d - ((X / d : ℕ) : ℝ) ≤ 1 ∧
    (X : ℝ) / 2 ≤ (d : ℝ) * ((X / d : ℕ) : ℝ) ∧
    1 ≤ X / d := by
  have hd0 : (0 : ℝ) < d := by exact_mod_cast hd
  have hlt := Nat.lt_mul_div_succ X (show 0 < d by omega)
  have hlt' : (X : ℝ) < (d : ℝ) * (((X / d : ℕ) : ℝ) + 1) := by
    have : ((X : ℕ) : ℝ) < ((d * (X / d + 1) : ℕ) : ℝ) := by exact_mod_cast hlt
    push_cast at this
    exact this
  have hdX' : (d : ℝ) ≤ (X : ℝ) / 4 := by
    rw [le_div_iff₀ (by norm_num : (0 : ℝ) < 4)]
    have h4 : (4 : ℝ) * d ≤ X := by exact_mod_cast hdX
    linarith
  refine ⟨?_, ?_, ?_, ?_⟩
  · have h := Nat.cast_div_le (α := ℝ) (m := X) (n := d)
    push_cast at h
    exact h
  · have : (X : ℝ) / d < ((X / d : ℕ) : ℝ) + 1 := by
      rw [div_lt_iff₀ hd0]
      linarith
    linarith
  · nlinarith
  · exact Nat.div_pos (by omega) (by omega)

theorem cast_div_pos {X d : ℕ} (hd : 1 ≤ d) (hdX : 4 * d ≤ X) :
    (0 : ℝ) < ((X / d : ℕ) : ℝ) := by
  have := nat_div_bounds hd hdX
  exact_mod_cast (show 0 < X / d by omega)

theorem mul_N_rpow_le {β : ℝ} (hβ0 : 0 < β) (hβ1 : β < 1) {X d : ℕ}
    (hd : 1 ≤ d) (hdX : 4 * d ≤ X) :
    (d : ℝ) ^ (-β) * ((X / d : ℕ) : ℝ) ^ (-β) ≤ 2 * (X : ℝ) ^ (-β) := by
  obtain ⟨-, -, hge, hN1⟩ := nat_div_bounds hd hdX
  have hX0 : (0 : ℝ) < X := by exact_mod_cast (show 0 < X by omega)
  have hd0 : (0 : ℝ) < d := by exact_mod_cast hd
  have hN0 : (0 : ℝ) < ((X / d : ℕ) : ℝ) := cast_div_pos hd hdX
  rw [← Real.mul_rpow hd0.le hN0.le]
  have hpos : (0 : ℝ) < (X : ℝ) / 2 := by positivity
  have hstep : ((d : ℝ) * ((X / d : ℕ) : ℝ)) ^ (-β) ≤ ((X : ℝ) / 2) ^ (-β) :=
    Real.rpow_le_rpow_of_nonpos hpos hge (by linarith)
  refine hstep.trans ?_
  have hX2 : (X : ℝ) / 2 = (X : ℝ) * (2 : ℝ)⁻¹ := by ring
  have hhalf : ((X : ℝ) / 2) ^ (-β) = (X : ℝ) ^ (-β) * (2 : ℝ) ^ β := by
    rw [hX2, Real.mul_rpow hX0.le (by norm_num : (0 : ℝ) ≤ (2 : ℝ)⁻¹)]
    congr 1
    rw [Real.inv_rpow (by norm_num : (0 : ℝ) ≤ 2)]
    rw [← Real.rpow_neg (by norm_num : (0 : ℝ) ≤ 2), show -(-β) = β from by ring]
  rw [hhalf]
  have h2le : (2 : ℝ) ^ β ≤ 2 := by
    calc (2 : ℝ) ^ β ≤ (2 : ℝ) ^ (1 : ℝ) :=
          Real.rpow_le_rpow_of_exponent_le (by norm_num) hβ1.le
      _ = 2 := by norm_num
  have hXb : (0 : ℝ) ≤ (X : ℝ) ^ (-β) := Real.rpow_nonneg hX0.le _
  nlinarith

/-- The floor deviation `(X/d)^{1-β} - ⌊X/d⌋^{1-β}`. -/
noncomputable def deldev (β : ℝ) (X d : ℕ) : ℝ :=
  ((X : ℝ) / d) ^ (1 - β) - ((X / d : ℕ) : ℝ) ^ (1 - β)

theorem deldev_nonneg {β : ℝ} (hβ1 : β < 1) {X d : ℕ} (hd : 1 ≤ d) (hdX : 4 * d ≤ X) :
    0 ≤ deldev β X d := by
  obtain ⟨hNle, -, -, -⟩ := nat_div_bounds hd hdX
  have hN0 : (0 : ℝ) ≤ ((X / d : ℕ) : ℝ) := by positivity
  have := Real.rpow_le_rpow hN0 hNle (by linarith : (0 : ℝ) ≤ 1 - β)
  unfold deldev
  linarith

/-- The floor deviation costs at most `2 X^{-β}` after the weight `d^{-β}`. -/
theorem head_dev {β : ℝ} (hβ0 : 0 < β) (hβ1 : β < 1) {X d : ℕ}
    (hd : 1 ≤ d) (hdX : 4 * d ≤ X) :
    (d : ℝ) ^ (-β) * deldev β X d / (1 - β) ≤ 2 * (X : ℝ) ^ (-β) := by
  obtain ⟨hNle, hNdiff, -, -⟩ := nat_div_bounds hd hdX
  have hs0 : 0 < 1 - β := by linarith
  have hd0 : (0 : ℝ) < d := by exact_mod_cast hd
  have hN0 : (0 : ℝ) < ((X / d : ℕ) : ℝ) := cast_div_pos hd hdX
  have htang := rpow_tangent (p := 1 - β) (u := ((X / d : ℕ) : ℝ)) (v := (X : ℝ) / d)
    hs0.le (by linarith : 1 - β ≤ 1) hN0 (by positivity)
  rw [show (1 - β) - 1 = -β from by ring] at htang
  have hNβ : (0 : ℝ) ≤ ((X / d : ℕ) : ℝ) ^ (-β) := Real.rpow_nonneg hN0.le _
  have hprod : (1 - β) * ((X / d : ℕ) : ℝ) ^ (-β) * ((X : ℝ) / d - ((X / d : ℕ) : ℝ))
      ≤ (1 - β) * ((X / d : ℕ) : ℝ) ^ (-β) := by
    have ha : (0 : ℝ) ≤ (1 - β) * ((X / d : ℕ) : ℝ) ^ (-β) := mul_nonneg hs0.le hNβ
    calc (1 - β) * ((X / d : ℕ) : ℝ) ^ (-β) * ((X : ℝ) / d - ((X / d : ℕ) : ℝ))
        ≤ (1 - β) * ((X / d : ℕ) : ℝ) ^ (-β) * 1 :=
          mul_le_mul_of_nonneg_left hNdiff ha
      _ = (1 - β) * ((X / d : ℕ) : ℝ) ^ (-β) := by ring
  have hδ : deldev β X d ≤ (1 - β) * ((X / d : ℕ) : ℝ) ^ (-β) := by
    unfold deldev
    linarith
  have h2 : (d : ℝ) ^ (-β) * deldev β X d ≤ (1 - β) * (2 * (X : ℝ) ^ (-β)) := by
    have h1 : (d : ℝ) ^ (-β) * deldev β X d
        ≤ (d : ℝ) ^ (-β) * ((1 - β) * ((X / d : ℕ) : ℝ) ^ (-β)) :=
      mul_le_mul_of_nonneg_left hδ (Real.rpow_nonneg hd0.le _)
    have h3 := mul_N_rpow_le hβ0 hβ1 hd hdX
    calc (d : ℝ) ^ (-β) * deldev β X d
        ≤ (d : ℝ) ^ (-β) * ((1 - β) * ((X / d : ℕ) : ℝ) ^ (-β)) := h1
      _ = (1 - β) * ((d : ℝ) ^ (-β) * ((X / d : ℕ) : ℝ) ^ (-β)) := by ring
      _ ≤ (1 - β) * (2 * (X : ℝ) ^ (-β)) := mul_le_mul_of_nonneg_left h3 hs0.le
  rw [div_le_iff₀ hs0]
  linarith

theorem rpow_mul_div_eq {β : ℝ} (hβ0 : 0 < β) (hβ1 : β < 1) {X d : ℕ} (hd : 1 ≤ d) :
    (d : ℝ) ^ (-β) * ((X : ℝ) / d) ^ (1 - β) = (X : ℝ) ^ (1 - β) * (1 / (d : ℝ)) := by
  have hd0 : (0 : ℝ) < d := by exact_mod_cast hd
  have hX0 : (0 : ℝ) ≤ (X : ℝ) := by positivity
  rw [Real.div_rpow hX0 hd0.le]
  have hcomb : (d : ℝ) ^ (-β) / (d : ℝ) ^ (1 - β) = (d : ℝ)⁻¹ := by
    rw [← Real.rpow_sub hd0]
    rw [show -β - (1 - β) = -1 from by ring, Real.rpow_neg_one]
  calc (d : ℝ) ^ (-β) * ((X : ℝ) ^ (1 - β) / (d : ℝ) ^ (1 - β))
      = (X : ℝ) ^ (1 - β) * ((d : ℝ) ^ (-β) / (d : ℝ) ^ (1 - β)) := by ring
    _ = (X : ℝ) ^ (1 - β) * (d : ℝ)⁻¹ := by rw [hcomb]
    _ = (X : ℝ) ^ (1 - β) * (1 / (d : ℝ)) := by rw [one_div]

/-- The exact identity behind the head estimate. -/
theorem head_pointwise {β : ℝ} (hβ0 : 0 < β) (hβ1 : β < 1) {X d : ℕ} (hd : 1 ≤ d) :
    (d : ℝ) ^ (-β) * Hp β (X / d)
      = (X : ℝ) ^ (1 - β) * (1 / (d : ℝ)) / (1 - β)
        - (d : ℝ) ^ (-β) * deldev β X d / (1 - β)
        - (d : ℝ) ^ (-β) * Del β (X / d) := by
  have key := rpow_mul_div_eq (β := β) hβ0 hβ1 (X := X) hd
  unfold Del deldev
  rw [show (X : ℝ) ^ (1 - β) * (1 / (d : ℝ)) = (d : ℝ) ^ (-β) * ((X : ℝ) / d) ^ (1 - β)
    from key.symm]
  ring

/-! ## 5. The two hyperbola pieces -/

/-- Weight bound at the far end of the tail range. -/
theorem tail_weight_le {β : ℝ} (hβ0 : 0 < β) (hβ1 : β < 1) {X Y : ℕ} :
    ((Y : ℝ) + 1) ^ (-β) * Hp β (X / (Y + 1))
      ≤ (X : ℝ) ^ (1 - β) / ((1 - β) * ((Y : ℝ) + 1)) := by
  have hs0 : 0 < 1 - β := by linarith
  have hY1 : (0 : ℝ) < (Y : ℝ) + 1 := by positivity
  have hH := Hp_le hβ0 hβ1 (X / (Y + 1))
  have hdiv : ((X / (Y + 1) : ℕ) : ℝ) ≤ (X : ℝ) / ((Y : ℝ) + 1) := by
    have h := Nat.cast_div_le (α := ℝ) (m := X) (n := Y + 1)
    push_cast at h
    exact h
  have hstep : ((X / (Y + 1) : ℕ) : ℝ) ^ (1 - β) ≤ ((X : ℝ) / ((Y : ℝ) + 1)) ^ (1 - β) :=
    Real.rpow_le_rpow (Nat.cast_nonneg _) hdiv (le_of_lt hs0)
  have hkey : ((Y : ℝ) + 1) ^ (-β) * ((X : ℝ) / ((Y : ℝ) + 1)) ^ (1 - β)
      = (X : ℝ) ^ (1 - β) * (1 / ((Y : ℝ) + 1)) := by
    rw [Real.div_rpow (by positivity) hY1.le]
    have hc : ((Y : ℝ) + 1) ^ (-β) / ((Y : ℝ) + 1) ^ (1 - β) = ((Y : ℝ) + 1)⁻¹ := by
      rw [← Real.rpow_sub hY1, show -β - (1 - β) = -1 from by ring, Real.rpow_neg_one]
    calc ((Y : ℝ) + 1) ^ (-β) * ((X : ℝ) ^ (1 - β) / ((Y : ℝ) + 1) ^ (1 - β))
        = (X : ℝ) ^ (1 - β) * (((Y : ℝ) + 1) ^ (-β) / ((Y : ℝ) + 1) ^ (1 - β)) := by ring
      _ = (X : ℝ) ^ (1 - β) * ((Y : ℝ) + 1)⁻¹ := by rw [hc]
      _ = (X : ℝ) ^ (1 - β) * (1 / ((Y : ℝ) + 1)) := by rw [one_div]
  have hYb : (0 : ℝ) ≤ ((Y : ℝ) + 1) ^ (-β) := Real.rpow_nonneg hY1.le _
  have h1 : ((Y : ℝ) + 1) ^ (-β) * Hp β (X / (Y + 1))
      ≤ ((Y : ℝ) + 1) ^ (-β) * (((X : ℝ) / ((Y : ℝ) + 1)) ^ (1 - β) / (1 - β)) := by
    apply mul_le_mul_of_nonneg_left _ hYb
    calc Hp β (X / (Y + 1)) ≤ ((X / (Y + 1) : ℕ) : ℝ) ^ (1 - β) / (1 - β) := hH
      _ ≤ ((X : ℝ) / ((Y : ℝ) + 1)) ^ (1 - β) / (1 - β) := by
          apply div_le_div_of_nonneg_right hstep hs0.le
  have h2 : ((Y : ℝ) + 1) ^ (-β) * (((X : ℝ) / ((Y : ℝ) + 1)) ^ (1 - β) / (1 - β))
      = (X : ℝ) ^ (1 - β) * (1 / ((Y : ℝ) + 1)) / (1 - β) := by
    rw [← hkey]; ring
  rw [h2] at h1
  calc ((Y : ℝ) + 1) ^ (-β) * Hp β (X / (Y + 1))
      ≤ (X : ℝ) ^ (1 - β) * (1 / ((Y : ℝ) + 1)) / (1 - β) := h1
    _ = (X : ℝ) ^ (1 - β) / ((1 - β) * ((Y : ℝ) + 1)) := by
        field_simp

/-- A bounded coefficient times a small nonnegative weight is not very negative. -/
theorem neg_bound_mul {a B C : ℝ} (ha : |a| ≤ 1) (hB0 : 0 ≤ B) (hB : B ≤ C) : -C ≤ a * B := by
  have h1 : -|a| * B ≤ a * B := mul_le_mul_of_nonneg_right (neg_abs_le a) hB0
  have h2 : -B ≤ -|a| * B := by nlinarith [ha, hB0]
  linarith

/-- Head estimate: the part of the hyperbola sum with `d ≤ Y`. -/
theorem head_bound {a : ℕ → ℝ} {M : ℝ} {L : ℝ → ℝ}
    (habs : ∀ n, |a n| ≤ 1)
    (hpt : ∀ N, |∑ d ∈ Icc 1 N, a d| ≤ M)
    (htend : ∀ s : ℝ, 0 < s →
      Tendsto (fun N : ℕ => ∑ d ∈ Icc 1 N, a d / (d : ℝ) ^ s) atTop (nhds (L s)))
    {β : ℝ} (hβsign : 0 ≤ L β) (hβ0 : 0 < β) (hβ1 : β < 1) {X Y : ℕ} (hY : 1 ≤ Y)
      (hYX : 4 * Y ≤ X) :
    ∑ d ∈ Icc 1 Y, a d * ((d : ℝ) ^ (-β) * Hp β (X / d))
      ≤ (X : ℝ) ^ (1 - β) / (1 - β) * (L 1 + 2 * M / ((Y : ℝ) + 1))
        + (1 / (1 - β)) * (2 * M / ((Y : ℝ) + 1) ^ β) + 4 * (X : ℝ) ^ (-β) * Y := by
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
  have hDel : -((1 / (1 - β)) * (2 * M / ((Y : ℝ) + 1) ^ β)) - 2 * (X : ℝ) ^ (-β) * Y
      ≤ ∑ d ∈ Icc 1 Y, a d * ((d : ℝ) ^ (-β) * Del β (X / d)) := by
    have htβ := L_tail a M L hpt htend (s := β) hβ0' Y
    have hYb : (0 : ℝ) < ((Y : ℝ) + 1) ^ β := Real.rpow_pos_of_pos hYr β
    have hc : (0 : ℝ) ≤ 2 * M / ((Y : ℝ) + 1) ^ β := by positivity
    have hSβ : -(2 * M / ((Y : ℝ) + 1) ^ β) ≤ ∑ d ∈ Icc 1 Y, a d * (d : ℝ) ^ (-β) := by
      have h1 := (abs_le.1 htβ).2
      have h3 := hβsign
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
        ≤ (1 / (1 - β)) * (2 * M / ((Y : ℝ) + 1) ^ β) := by
      have hmul : Del β X * (-(2 * M / ((Y : ℝ) + 1) ^ β))
          ≤ Del β X * (∑ d ∈ Icc 1 Y, a d * (d : ℝ) ^ (-β)) :=
        mul_le_mul_of_nonneg_left hSβ hD0
      have hstep1 : -(Del β X * (∑ d ∈ Icc 1 Y, a d * (d : ℝ) ^ (-β)))
          ≤ Del β X * (2 * M / ((Y : ℝ) + 1) ^ β) := by linarith
      exact hstep1.trans (mul_le_mul_of_nonneg_right hD1 hc)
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

/-- Tail estimate: the part of the hyperbola sum with `Y < d ≤ X`. -/
theorem tail_bound {a : ℕ → ℝ} {M : ℝ}
    (hpt : ∀ N, |∑ d ∈ Icc 1 N, a d| ≤ M)
    {β : ℝ} (hβ0 : 0 < β) (hβ1 : β < 1) {X Y : ℕ} (hY : 1 ≤ Y) (hYX : 4 * Y ≤ X) :
    |∑ d ∈ Ioc Y X, a d * ((d : ℝ) ^ (-β) * Hp β (X / d))|
      ≤ 2 * M * ((X : ℝ) ^ (1 - β) / ((1 - β) * ((Y : ℝ) + 1))) := by
  have hs0 : 0 < 1 - β := by linarith
  have hC : (0 : ℝ) ≤ 2 * M := by linarith [le_trans (abs_nonneg _) (hpt 0)]
  set gw : ℕ → ℝ := fun d => (d : ℝ) ^ (-β) * Hp β (X / d) with hgw
  have hmono : ∀ n, Y + 1 ≤ n → n + 1 ≤ X → gw (n + 1) ≤ gw n := by
    intro n hn _
    have hn0 : (0 : ℝ) < (n : ℝ) := by exact_mod_cast (show 0 < n by omega)
    have h1 : ((n : ℝ) + 1) ^ (-β) ≤ (n : ℝ) ^ (-β) := by
      have hcast : ((n + 1 : ℕ) : ℝ) = (n : ℝ) + 1 := by push_cast; ring
      rw [← hcast]
      exact Real.rpow_le_rpow_of_nonpos hn0 (by exact_mod_cast Nat.le_succ n) (by linarith)
    have h2 : Hp β (X / (n + 1)) ≤ Hp β (X / n) :=
      Hp_mono β (Nat.div_le_div_left (Nat.le_succ n) (by omega))
    simp only [hgw]
    push_cast
    exact mul_le_mul h1 h2 (Hp_nonneg _ _) (Real.rpow_nonneg (by positivity) _)
  have hwX : (0 : ℝ) ≤ gw X := by
    simp only [hgw]
    exact mul_nonneg (Real.rpow_nonneg (by positivity) _) (Hp_nonneg _ _)
  have hab := abel_bound a gw (2 * M) hC (Y := Y) (X := X) (by omega)
    (fun n hn _ => Ioc_partial a M hpt hn) hmono hwX
  have hw := tail_weight_le (β := β) hβ0 hβ1 (X := X) (Y := Y)
  have h2M : (0 : ℝ) ≤ 2 * M := hC
  have hcast : gw (Y + 1) = ((Y : ℝ) + 1) ^ (-β) * Hp β (X / (Y + 1)) := by
    simp only [hgw]
    push_cast
    ring
  rw [hcast] at hab
  refine hab.trans ?_
  exact mul_le_mul_of_nonneg_left hw h2M

/-! ## 6. Lower bound from the square divisor conditions -/

theorem G_lower {a : ℕ → ℝ}
    (hcn : ∀ k : ℕ, 0 ≤ ∑ d ∈ k.divisors, a d)
    (hcs : ∀ j, 0 < j → 1 ≤ ∑ d ∈ (j ^ 2).divisors, a d)
    {β : ℝ} (hβ0 : 0 ≤ β) (hβ1 : β ≤ 1) {X : ℕ} (hX : 25 ≤ X) :
    (5269 / 3600 : ℝ) ≤ ∑ k ∈ Icc 1 X, (∑ d ∈ k.divisors, a d) * (k : ℝ) ^ (-β) := by
  have hinj : Set.InjOn (fun j : ℕ => j ^ 2) ↑(Icc 1 5) := by
    intro x _ y _ hxy
    exact Nat.pow_left_injective (by norm_num) hxy
  have hsub : (Icc 1 5 : Finset ℕ).image (fun j : ℕ => j ^ 2) ⊆ Icc 1 X := by
    intro k hk
    obtain ⟨j, hj, rfl⟩ := Finset.mem_image.1 hk
    obtain ⟨hj1, hj5⟩ := Finset.mem_Icc.1 hj
    exact Finset.mem_Icc.2 ⟨Nat.one_le_pow _ _ hj1, (Nat.pow_le_pow_left hj5 2).trans (by omega)⟩
  have hterm : ∀ j ∈ (Icc 1 5 : Finset ℕ),
      1 / (j : ℝ) ^ 2 ≤ (∑ d ∈ (j ^ 2).divisors, a d) * ((j ^ 2 : ℕ) : ℝ) ^ (-β) := by
    intro j hj
    obtain ⟨hj1, hj5⟩ := Finset.mem_Icc.1 hj
    have hj0 : 0 < j := by omega
    have hk1 : (1 : ℝ) ≤ ((j ^ 2 : ℕ) : ℝ) := by
      have h : 1 ≤ j ^ 2 := Nat.one_le_pow _ _ hj0
      exact_mod_cast h
    have hr : (((j ^ 2 : ℕ) : ℝ)) ^ (-1 : ℝ) ≤ (((j ^ 2 : ℕ) : ℝ)) ^ (-β) :=
      Real.rpow_le_rpow_of_exponent_le hk1 (by linarith)
    rw [Real.rpow_neg_one] at hr
    have he : 1 / (j : ℝ) ^ 2 = (((j ^ 2 : ℕ) : ℝ))⁻¹ := by push_cast; ring
    rw [he]
    have hsum := mul_le_mul_of_nonneg_right (hcs j hj0)
      (Real.rpow_nonneg (by positivity : (0 : ℝ) ≤ ((j ^ 2 : ℕ) : ℝ)) (-β))
    rw [one_mul] at hsum
    exact hr.trans hsum
  have hbase : (∑ j ∈ (Icc 1 5 : Finset ℕ), 1 / (j : ℝ) ^ 2) = 5269 / 3600 := by
    rw [show (Icc 1 5 : Finset ℕ) = ({1, 2, 3, 4, 5} : Finset ℕ) from by decide]
    simp only [Finset.sum_insert (by decide : (1 : ℕ) ∉ ({2, 3, 4, 5} : Finset ℕ)),
      Finset.sum_insert (by decide : (2 : ℕ) ∉ ({3, 4, 5} : Finset ℕ)),
      Finset.sum_insert (by decide : (3 : ℕ) ∉ ({4, 5} : Finset ℕ)),
      Finset.sum_insert (by decide : (4 : ℕ) ∉ ({5} : Finset ℕ)),
      Finset.sum_singleton]
    norm_num
  calc (5269 / 3600 : ℝ) = ∑ j ∈ (Icc 1 5 : Finset ℕ), 1 / (j : ℝ) ^ 2 := hbase.symm
    _ ≤ ∑ j ∈ (Icc 1 5 : Finset ℕ),
          (∑ d ∈ (j ^ 2).divisors, a d) * ((j ^ 2 : ℕ) : ℝ) ^ (-β) :=
        Finset.sum_le_sum hterm
    _ = ∑ k ∈ (Icc 1 5 : Finset ℕ).image (fun j : ℕ => j ^ 2),
          (∑ d ∈ k.divisors, a d) * (k : ℝ) ^ (-β) := by
        rw [Finset.sum_image hinj]
    _ ≤ ∑ k ∈ Icc 1 X, (∑ d ∈ k.divisors, a d) * (k : ℝ) ^ (-β) :=
        Finset.sum_le_sum_of_subset_of_nonneg hsub
          (fun k _ _ => mul_nonneg (hcn k) (Real.rpow_nonneg (by positivity) _))

/-! ## 7. Upper bound from the hyperbola method -/

theorem G_upper {a : ℕ → ℝ} {M : ℝ} {L : ℝ → ℝ}
    (habs : ∀ n, |a n| ≤ 1)
    (hpt : ∀ N, |∑ d ∈ Icc 1 N, a d| ≤ M)
    (htend : ∀ s : ℝ, 0 < s →
      Tendsto (fun N : ℕ => ∑ d ∈ Icc 1 N, a d / (d : ℝ) ^ s) atTop (nhds (L s)))
    {β : ℝ} (hβsign : 0 ≤ L β) (hβ0 : 0 < β) (hβ1 : β < 1) {X Y : ℕ} (hY : 1 ≤ Y)
      (hYX : 4 * Y ≤ X) :
    ∑ k ∈ Icc 1 X, (∑ d ∈ k.divisors, a d) * (k : ℝ) ^ (-β)
      ≤ (X : ℝ) ^ (1 - β) / (1 - β) * (L 1 + 4 * M / ((Y : ℝ) + 1))
        + (1 / (1 - β)) * (2 * M / ((Y : ℝ) + 1) ^ β) + 4 * (X : ℝ) ^ (-β) * Y := by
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
  have hhead := head_bound habs hpt htend hβsign hβ0 hβ1 hY hYX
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

/-! ## 8. The numerical assembly -/

/-- The single point at which the Pintz argument needs the sign of `L`:
`1 - 1 / log X` for the explicit `X = 1000 * ⌈1000 * M * (log M + 16)⌉` of the
hyperbola argument.  The banked hypothesis `0 ≤ L s` for *every* `s ∈ [19/20, 1)`
is used at this one value only. -/
noncomputable def signPoint (M : ℝ) : ℝ :=
  1 - 1 / Real.log ((1000 : ℝ) * ((⌈1000 * M * (Real.log M + 16)⌉₊ : ℕ) : ℝ))

/-- **Pintz bound from a single sign.**  Same conclusion as the banked
`A343099.PintzBound.pintzLowerBound`, with the interval hypothesis
`∀ s ∈ [19/20,1), 0 ≤ L s` replaced by the single value `0 ≤ L (signPoint M)`. -/
theorem pintzLowerBound {a : ℕ → ℝ} {M : ℝ} {L : ℝ → ℝ}
    (habs : ∀ n, |a n| ≤ 1)
    (hpt : ∀ N, |∑ d ∈ Icc 1 N, a d| ≤ M)
    (hcn : ∀ k : ℕ, 0 ≤ ∑ d ∈ k.divisors, a d)
    (hcs : ∀ j : ℕ, 0 < j → 1 ≤ ∑ d ∈ (j ^ 2).divisors, a d)
    (htend : ∀ s : ℝ, 0 < s →
      Tendsto (fun N : ℕ => ∑ d ∈ Icc 1 N, a d / (d : ℝ) ^ s) atTop (nhds (L s)))
    (hpoint : 0 ≤ L (signPoint M))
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
  have hβsign : 0 ≤ L β := by
    rw [hβeq]
    exact hpoint
  have hup := G_upper habs hpt htend hβsign hβ0 hβ1 hY1 h4YX
  have hlow := G_lower hcn hcs (β := β) (le_of_lt hβ0) hβ1.le hX25
  have hup' : ∑ k ∈ Icc 1 X, (∑ d ∈ k.divisors, a d) * (k : ℝ) ^ (-β)
      ≤ Real.exp 1 * Real.log X * (L 1 + 4 * M / ((Y : ℝ) + 1))
        + Real.log X * (2 * M / ((Y : ℝ) + 1) ^ β)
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
  have hmain : (1.4356 : ℝ) ≤ Real.exp 1 * Real.log X * L 1 := by
    have h1 := hlow.trans hup'
    linarith [hexpand, hE1, hE2, hE3, h1]
  have hELpos : (0 : ℝ) < Real.exp 1 * Real.log X := by positivity
  have hLpos : (0 : ℝ) < L 1 := by
    rcases le_or_gt (L 1) 0 with h | h
    · have hneg : Real.exp 1 * Real.log X * L 1 ≤ 0 := by nlinarith [hELpos, h]
      linarith
    · exact h
  have hbound : (1.4356 : ℝ) / (Real.exp 1 * Real.log X) ≤ L 1 := by
    rw [div_le_iff₀ hELpos]
    linarith
  have hlogXle : Real.exp 1 * Real.log X ≤ 2.854196 * T := by
    have he : Real.exp 1 ≤ 2.7182818286 := Real.exp_one_lt_d9.le
    have h := mul_le_mul he hlogX105 hlogXpos.le (by norm_num : (0 : ℝ) ≤ 2.7182818286)
    nlinarith
  have hstep2 : (1.4356 : ℝ) / (2.854196 * T) ≤ 1.4356 / (Real.exp 1 * Real.log X) := by
    rw [div_le_div_iff₀ (by positivity) hELpos]
    nlinarith
  have hstep3 : (1 : ℝ) / (2 * T) ≤ 1.4356 / (2.854196 * T) := by
    rw [div_le_div_iff₀ (by positivity) (by positivity)]
    nlinarith
  have hfin : (1 : ℝ) / (2 * T) ≤ L 1 := hstep3.trans (hstep2.trans hbound)
  have hTexp : 2 * (Real.log M + 16) = 2 * T := by rw [hT]
  rw [hTexp]
  exact hfin


/-! ## 9. Parametric form: the tradeoff between the distance `1 - β` from the edge
and the size of the resulting lower bound -/

/-- **Parametric Pintz inequality.**  For *any* `β ∈ (0,1)` carrying a sign `0 ≤ L β`,
the hyperbola argument bounds the square-divisor sum from above; no other information
about `L` is used. -/
theorem pintz_param {a : ℕ → ℝ} {M : ℝ} {L : ℝ → ℝ}
    (habs : ∀ n, |a n| ≤ 1)
    (hpt : ∀ N, |∑ d ∈ Icc 1 N, a d| ≤ M)
    (hcn : ∀ k : ℕ, 0 ≤ ∑ d ∈ k.divisors, a d)
    (hcs : ∀ j : ℕ, 0 < j → 1 ≤ ∑ d ∈ (j ^ 2).divisors, a d)
    (htend : ∀ s : ℝ, 0 < s →
      Tendsto (fun N : ℕ => ∑ d ∈ Icc 1 N, a d / (d : ℝ) ^ s) atTop (nhds (L s)))
    {β : ℝ} (hβsign : 0 ≤ L β) (hβ0 : 0 < β) (hβ1 : β < 1)
    {X Y : ℕ} (hY : 1 ≤ Y) (hYX : 4 * Y ≤ X) (hX : 25 ≤ X) :
    (5269 / 3600 : ℝ) ≤ (X : ℝ) ^ (1 - β) / (1 - β) * (L 1 + 4 * M / ((Y : ℝ) + 1))
      + (1 / (1 - β)) * (2 * M / ((Y : ℝ) + 1) ^ β) + 4 * (X : ℝ) ^ (-β) * Y :=
  (G_lower hcn hcs hβ0.le hβ1.le hX).trans
    (G_upper habs hpt htend hβsign hβ0 hβ1 hY hYX)

/-- **Explicit tradeoff.**  The single-point sign at `β` yields the lower bound
`(5269/3600 - (1-β)⁻¹·2M·(Y+1)^{-β} - 4·X^{-β}·Y)·(1-β)/X^{1-β} - 4M/(Y+1)` for `L 1`.
The factor `(1-β)·X^{-(1-β)}` is the precise price of moving the point away from `1`:
it is `1/(e log X)` at the optimal choice `1 - β = 1/log X`, and only `s·X^{-s}` for a
fixed distance `s`. -/
theorem pintz_param_lower {a : ℕ → ℝ} {M : ℝ} {L : ℝ → ℝ}
    (habs : ∀ n, |a n| ≤ 1)
    (hpt : ∀ N, |∑ d ∈ Icc 1 N, a d| ≤ M)
    (hcn : ∀ k : ℕ, 0 ≤ ∑ d ∈ k.divisors, a d)
    (hcs : ∀ j : ℕ, 0 < j → 1 ≤ ∑ d ∈ (j ^ 2).divisors, a d)
    (htend : ∀ s : ℝ, 0 < s →
      Tendsto (fun N : ℕ => ∑ d ∈ Icc 1 N, a d / (d : ℝ) ^ s) atTop (nhds (L s)))
    {β : ℝ} (hβsign : 0 ≤ L β) (hβ0 : 0 < β) (hβ1 : β < 1)
    {X Y : ℕ} (hY : 1 ≤ Y) (hYX : 4 * Y ≤ X) (hX : 25 ≤ X) :
    ((5269 / 3600 : ℝ) - (1 / (1 - β)) * (2 * M / ((Y : ℝ) + 1) ^ β)
        - 4 * (X : ℝ) ^ (-β) * Y) / ((X : ℝ) ^ (1 - β) / (1 - β))
      - 4 * M / ((Y : ℝ) + 1) ≤ L 1 := by
  have hXpos : (0 : ℝ) < (X : ℝ) := by
    have : (25 : ℝ) ≤ (X : ℝ) := by exact_mod_cast hX
    linarith
  have h1b : (0 : ℝ) < 1 - β := by linarith
  have hApos : (0 : ℝ) < (X : ℝ) ^ (1 - β) / (1 - β) :=
    div_pos (Real.rpow_pos_of_pos hXpos _) h1b
  have hkey := pintz_param habs hpt hcn hcs htend hβsign hβ0 hβ1 hY hYX hX
  have h2 : (5269 / 3600 : ℝ) - (1 / (1 - β)) * (2 * M / ((Y : ℝ) + 1) ^ β)
      - 4 * (X : ℝ) ^ (-β) * Y
      ≤ (X : ℝ) ^ (1 - β) / (1 - β) * (L 1 + 4 * M / ((Y : ℝ) + 1)) := by
    linarith only [hkey]
  have h3 : ((5269 / 3600 : ℝ) - (1 / (1 - β)) * (2 * M / ((Y : ℝ) + 1) ^ β)
        - 4 * (X : ℝ) ^ (-β) * Y) / ((X : ℝ) ^ (1 - β) / (1 - β))
      ≤ L 1 + 4 * M / ((Y : ℝ) + 1) := by
    rw [div_le_iff₀ hApos]
    linarith only [h2]
  linarith only [h3]

/-! ## 10. The drop-in premise shape of the candidate tree -/

/-- `A343099.PintzCutoff.GeneralPintzLower` with the interval sign `∀ s ∈ [19/20,1)`
replaced by the single value `signPoint M`.  This is the only sign information the
Pintz argument consumes. -/
def GeneralPintzLowerPoint : Prop :=
  ∀ (a : ℕ → ℝ) (M : ℝ) (L : ℝ → ℝ),
    (∀ n, |a n| ≤ 1) →
    (∀ N, |∑ n ∈ Icc 1 N, a n| ≤ M) →
    (∀ k : ℕ, 0 ≤ ∑ n ∈ k.divisors, a n) →
    (∀ j : ℕ, 0 < j → 1 ≤ ∑ n ∈ (j ^ 2).divisors, a n) →
    (∀ s : ℝ, 0 < s → Tendsto
      (fun N : ℕ => ∑ n ∈ Icc 1 N, a n * (n : ℝ) ^ (-s)) atTop (𝓝 (L s))) →
    0 ≤ L (signPoint M) →
    1000000 ≤ M → 1 / (2 * (Real.log M + 16)) ≤ L 1

/-- The single-point premise, proved. -/
theorem generalPintzLowerPoint : GeneralPintzLowerPoint := by
  intro a M L habs hpt hcn hcs htend hpoint hM
  refine pintzLowerBound habs hpt hcn hcs ?_ hpoint hM
  intro s hs
  refine (htend s hs).congr' ?_
  filter_upwards with N
  refine Finset.sum_congr rfl (fun n hn => ?_)
  obtain ⟨hn1, -⟩ := Finset.mem_Icc.1 hn
  have hn0 : (0 : ℝ) < (n : ℝ) := by exact_mod_cast (show 0 < n by omega)
  rw [Real.rpow_neg hn0.le, div_eq_mul_inv]

#print axioms A343099.PintzPoint.pintzLowerBound
#print axioms A343099.PintzPoint.pintz_param_lower
#print axioms A343099.PintzPoint.generalPintzLowerPoint


/-! ## 11. Where the point sits, and the information content of the parametric bound -/

/-- The single point lies strictly below `1`. -/
theorem signPoint_lt_one {M : ℝ} (hM : 1 ≤ M) : signPoint M < 1 := by
  have hlogM : (0 : ℝ) ≤ Real.log M := Real.log_nonneg hM
  have hK1 : (1 : ℝ) ≤ ((⌈1000 * M * (Real.log M + 16)⌉₊ : ℕ) : ℝ) := by
    have hx : (1 : ℝ) ≤ 1000 * M * (Real.log M + 16) := by nlinarith
    exact hx.trans (Nat.le_ceil _)
  have hX1 : (1 : ℝ) < (1000 : ℝ) * ((⌈1000 * M * (Real.log M + 16)⌉₊ : ℕ) : ℝ) := by
    nlinarith
  have hlog : 0 < Real.log ((1000 : ℝ) * ((⌈1000 * M * (Real.log M + 16)⌉₊ : ℕ) : ℝ)) :=
    Real.log_pos hX1
  have hinv : 0 < 1 / Real.log ((1000 : ℝ) * ((⌈1000 * M * (Real.log M + 16)⌉₊ : ℕ) : ℝ)) :=
    one_div_pos.2 hlog
  simp only [signPoint]
  linarith

/-- The single point is above `19/20` as soon as `M ≥ 10^6`: it lies inside the old
interval `[19/20, 1)`, so the single-point hypothesis is implied by the banked
interval hypothesis. -/
theorem signPoint_ge_nineteen_twentieths {M : ℝ} (hM : 1000000 ≤ M) :
    19 / 20 ≤ signPoint M := by
  have hMpos : (0 : ℝ) < M := by linarith
  have hT16 : (16 : ℝ) ≤ Real.log M + 16 := by
    have := Real.log_nonneg (by linarith : (1 : ℝ) ≤ M)
    linarith
  set K : ℕ := ⌈1000 * M * (Real.log M + 16)⌉₊ with hK
  have hKlo : 1000 * M * (Real.log M + 16) ≤ (K : ℝ) := Nat.le_ceil _
  have hXbig : ((1.6e13 : ℝ)) ≤ (1000 : ℝ) * ((K : ℕ) : ℝ) := by
    have : (1000 : ℝ) * (1000 * M * (Real.log M + 16)) ≤ (1000 : ℝ) * (K : ℝ) :=
      mul_le_mul_of_nonneg_left hKlo (by norm_num)
    nlinarith
  have hexp20 : Real.exp 20 ≤ 1.6e13 := by
    have h1 : Real.exp 1 ^ 20 ≤ 2.7182818286 ^ 20 :=
      pow_le_pow_left₀ (Real.exp_pos 1).le Real.exp_one_lt_d9.le 20
    have h2 : Real.exp (20 : ℝ) = Real.exp 1 ^ 20 := by
      rw [show (20 : ℝ) = ((20 : ℕ) : ℝ) * 1 by norm_num, Real.exp_nat_mul]
    rw [h2]
    exact h1.trans (by norm_num)
  have hXpos : (0 : ℝ) < (1000 : ℝ) * ((K : ℕ) : ℝ) := by linarith
  have hlog20 : 20 ≤ Real.log ((1000 : ℝ) * ((K : ℕ) : ℝ)) := by
    rw [Real.le_log_iff_exp_le hXpos]
    exact hexp20.trans hXbig
  have hinv : 1 / Real.log ((1000 : ℝ) * ((K : ℕ) : ℝ)) ≤ 1 / 20 :=
    one_div_le_one_div_of_le (by norm_num) hlog20
  simp only [signPoint, hK]
  linarith

/-- The banked interval hypothesis is a special case: it implies the single-point
hypothesis at `signPoint M`, hence the banked conclusion. -/
theorem pintzLowerBound_of_interval {a : ℕ → ℝ} {M : ℝ} {L : ℝ → ℝ}
    (habs : ∀ n, |a n| ≤ 1)
    (hpt : ∀ N, |∑ d ∈ Icc 1 N, a d| ≤ M)
    (hcn : ∀ k : ℕ, 0 ≤ ∑ d ∈ k.divisors, a d)
    (hcs : ∀ j : ℕ, 0 < j → 1 ≤ ∑ d ∈ (j ^ 2).divisors, a d)
    (htend : ∀ s : ℝ, 0 < s →
      Tendsto (fun N : ℕ => ∑ d ∈ Icc 1 N, a d / (d : ℝ) ^ s) atTop (nhds (L s)))
    (hnonneg : ∀ s : ℝ, 19 / 20 ≤ s → s < 1 → 0 ≤ L s)
    (hM : 1000000 ≤ M) :
    1 / (2 * (Real.log M + 16)) ≤ L 1 :=
  pintzLowerBound habs hpt hcn hcs htend
    (hnonneg _ (signPoint_ge_nineteen_twentieths hM) (signPoint_lt_one (by linarith))) hM

/-- **Information content.**  Whatever the point `β` is, the bound the argument
produces is at most `(5269/3600) * (1 - β) * X^{-(1-β)}`.  At a fixed distance
`1 - β = s` this is `(5269/3600) * s * X^{-s}`, a power of `X`; only by letting
`1 - β → 0` like `1/log X` does the bound become `1/log X`-shaped. -/
theorem pintz_param_information {a : ℕ → ℝ} {M : ℝ} {L : ℝ → ℝ}
    (habs : ∀ n, |a n| ≤ 1)
    (hpt : ∀ N, |∑ d ∈ Icc 1 N, a d| ≤ M)
    (hcn : ∀ k : ℕ, 0 ≤ ∑ d ∈ k.divisors, a d)
    (hcs : ∀ j : ℕ, 0 < j → 1 ≤ ∑ d ∈ (j ^ 2).divisors, a d)
    (htend : ∀ s : ℝ, 0 < s →
      Tendsto (fun N : ℕ => ∑ d ∈ Icc 1 N, a d / (d : ℝ) ^ s) atTop (nhds (L s)))
    {β : ℝ} (hβsign : 0 ≤ L β) (hβ0 : 0 < β) (hβ1 : β < 1)
    {X Y : ℕ} (hY : 1 ≤ Y) (hYX : 4 * Y ≤ X) (hX : 25 ≤ X) :
    ((5269 / 3600 : ℝ) - (1 / (1 - β)) * (2 * M / ((Y : ℝ) + 1) ^ β)
        - 4 * (X : ℝ) ^ (-β) * Y) / ((X : ℝ) ^ (1 - β) / (1 - β))
      - 4 * M / ((Y : ℝ) + 1)
      ≤ (5269 / 3600 : ℝ) * (1 - β) * (X : ℝ) ^ (-(1 - β)) := by
  have hXpos : (0 : ℝ) < (X : ℝ) := by
    have : (25 : ℝ) ≤ (X : ℝ) := by exact_mod_cast hX
    linarith
  have h1b : (0 : ℝ) < 1 - β := by linarith
  have hM0 : (0 : ℝ) ≤ M := le_trans (abs_nonneg _) (hpt 0)
  have hc : (0 : ℝ) ≤ (1 / (1 - β)) * (2 * M / ((Y : ℝ) + 1) ^ β) := by
    have h2 : (0 : ℝ) ≤ 2 * M / ((Y : ℝ) + 1) ^ β := by positivity
    exact mul_nonneg (by positivity) h2
  have hd : (0 : ℝ) ≤ 4 * (X : ℝ) ^ (-β) * Y :=
    mul_nonneg (mul_nonneg (by norm_num) (Real.rpow_nonneg (Nat.cast_nonneg X) _))
      (Nat.cast_nonneg Y)
  have hb : (0 : ℝ) ≤ 4 * M / ((Y : ℝ) + 1) :=
    div_nonneg (by linarith) (by positivity)
  have hA : (0 : ℝ) < (X : ℝ) ^ (1 - β) / (1 - β) :=
    div_pos (Real.rpow_pos_of_pos hXpos _) h1b
  have hle : ((5269 / 3600 : ℝ) - (1 / (1 - β)) * (2 * M / ((Y : ℝ) + 1) ^ β)
        - 4 * (X : ℝ) ^ (-β) * Y) / ((X : ℝ) ^ (1 - β) / (1 - β))
      ≤ (5269 / 3600 : ℝ) / ((X : ℝ) ^ (1 - β) / (1 - β)) := by
    apply div_le_div_of_nonneg_right _ hA.le
    linarith only [hc, hd]
  have hid : (5269 / 3600 : ℝ) / ((X : ℝ) ^ (1 - β) / (1 - β))
      = (5269 / 3600 : ℝ) * (1 - β) * (X : ℝ) ^ (-(1 - β)) := by
    rw [Real.rpow_neg hXpos.le, div_div_eq_mul_div, div_eq_mul_inv]
  exact (sub_le_self _ hb).trans (hle.trans_eq hid)

#print axioms A343099.PintzPoint.pintzLowerBound_of_interval
#print axioms A343099.PintzPoint.pintz_param_information

end A343099.PintzPoint

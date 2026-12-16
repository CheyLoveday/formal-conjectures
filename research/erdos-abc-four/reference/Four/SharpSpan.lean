-- Frozen reference. Public target signatures restated from the catalogue checks.
/-
The witness lemma is adapted from JSP324.Direct.Span, copyright 2026 Peilin Liu.
SPDX-License-Identifier: Apache-2.0
-/
import Four.Sieve

/-! Sieve the omissions at a fixed level, then apply the binary digit formula
to the factorial left after cancelling (D+1)!. -/

open Filter Finset
open scoped Nat
namespace Erdos393
/-- The minimum is attained and has span at most n-1. -/
private lemma minimum_span {n : ℕ} (hn : 2 ≤ n) :
    0 < f n ∧ f n + 1 ≤ n ∧ ∃ a : ℕ, 0 < a ∧
      ∃ S ⊆ Icc a (a+f n), a ∈ S ∧ a+f n ∈ S ∧ ∏ i ∈ S, i = n ! := by
  let U := {m : ℕ | 1 ≤ m ∧ ∃ a : ℕ, ∃ s ⊆ Icc a (a + m), a ∈ s ∧ a + m ∈ s ∧
    ∏ i ∈ s, i = n !}
  have hm : n-1 ∈ U := by
    refine ⟨by omega, 1, Ico 1 (n+1), ?_, ?_, ?_, prod_Ico_id_eq_factorial n⟩
    · intro i hi
      obtain ⟨h1,h2⟩ := mem_Ico.mp hi
      exact mem_Icc.mpr ⟨h1, by omega⟩
    · exact mem_Ico.mpr ⟨le_rfl, by omega⟩
    · exact mem_Ico.mpr ⟨by omega, by omega⟩
  have hle : f n ≤ n-1 := Nat.sInf_le hm
  obtain ⟨hD, a, S, hs, ha, hb, hp⟩ : f n ∈ U := Nat.sInf_mem ⟨_,hm⟩
  have had : a ∣ n ! := hp ▸ dvd_prod_of_mem (fun i => i) ha
  exact ⟨hD, by omega, a, Nat.pos_of_dvd_of_pos had (Nat.factorial_pos n), S, hs, ha, hb, hp⟩

private lemma log_small (C : ℕ) : ∀ᶠ n : ℕ in atTop, C * (Nat.log 2 n + 1) ≤ n := by
  filter_upwards [absorb (2^C) C, eventually_ge_atTop 1] with n h hn
  apply (Nat.pow_le_pow_iff_right (by decide : 1 < 2)).mp
  rw [mul_comm, pow_mul, pow_succ', mul_pow]
  exact (Nat.mul_le_mul_left _ (Nat.pow_le_pow_left (Nat.pow_log_le_self _ (by omega : n ≠ 0)) _)).trans h

private lemma log_grows : Tendsto (Nat.log 2) atTop atTop := by
  apply tendsto_atTop.mpr
  intro b
  filter_upwards [eventually_ge_atTop (2^b)] with n hn
  exact Nat.le_log_of_pow_le (by decide) hn

/-- For each fixed k the factors occupy at least k/(k+1) of n places. -/
private lemma dense (k : ℕ) :
    ∀ᶠ n : ℕ in atTop, ∀ a : ℕ, 0 < a → ∀ S ⊆ Icc a (a+f n),
      a ∈ S → a+f n ∈ S → ∏ i ∈ S, i = n ! → k*n ≤ (k+1)*S.card := by
  obtain ⟨q,hq,hφ⟩ := sieve_modulus (2*(k+1))
  let C := 8 + 4 * q.primeFactors.card + q.totient
  filter_upwards [polynomial_endpoint, logarithmic_deficit, log_small (2*(k+1)*C),
      eventually_ge_atTop 2] with n hpoly hD hsmall hn
  intro a ha S hS hsa hsb hp
  obtain ⟨hd,hdn,-⟩ := minimum_span hn
  have hb := hpoly a (f n) ha hd hdn S hS hsa hsb hp
  have hlog : Nat.log 2 (a+f n) ≤ 4 * (Nat.log 2 n + 1) := by
    apply (Nat.pow_le_pow_iff_right (by decide : 1 < 2)).mp
    rw [mul_comm 4, pow_mul]
    exact (Nat.pow_log_le_self _ (by omega : a+f n ≠ 0)).trans
      (hb.trans (Nat.pow_le_pow_left (Nat.lt_pow_succ_log_self (by decide) n).le _))
  have hc := sieved_count ha hdn hS hp hq
  have h : n ≤ S.card + C * (Nat.log 2 n + 1) + n/q * q.totient := by
    unfold C
    have he := Nat.mul_le_mul_left q.primeFactors.card hlog
    have hle : n ≤ f n + (8 * Nat.log 2 n + 8) := by omega
    linarith only [hle, hc, he, Nat.zero_le (q.totient * Nat.log 2 n)]
  have hrest : 2*(k+1)*(n/q * q.totient) ≤ n := by
    rw [mul_left_comm]
    exact (Nat.mul_le_mul_left _ hφ).trans (Nat.div_mul_le_self n q)
  have ht := Nat.mul_le_mul_left (2*(k+1)) h
  linarith only [ht, hsmall, hrest]

private lemma endpoint_log {n a D k : ℕ} (hn : 0 < n) (hd : D ≤ n)
    {S : Finset ℕ} (hs : S ⊆ Icc a (a+D)) (hp : ∏ i ∈ S, i = n !)
    (hcard : k*n ≤ (k+1)*S.card) (hne : S.card ≠ 0) :
    k * Nat.log 2 (a+D) ≤ k + (k+1) * (Nat.log 2 n + 1) := by
  have ha : a^S.card ≤ n^n := by
    have h : (∏ _i ∈ S, a) ≤ ∏ i ∈ S, i :=
      prod_le_prod fun i hi => (mem_Icc.mp (hs hi)).1
    rw [prod_const, hp] at h
    exact h.trans (Nat.factorial_le_pow n)
  have hmax : (max a n)^k ≤ n^(k+1) := by
    rcases le_total a n with h|h
    · rw [max_eq_right h]
      exact Nat.pow_le_pow_right hn (by omega)
    rw [max_eq_left h]
    apply (Nat.pow_le_pow_iff_left hne).mp
    rw [← pow_mul, mul_comm k, pow_mul a, ← pow_mul n]
    exact (Nat.pow_le_pow_left ha k).trans (by
      rw [← pow_mul, mul_comm n]
      exact Nat.pow_le_pow_right hn hcard)
  by_cases hz : a+D = 0
  · simp [hz]
  apply (Nat.pow_le_pow_iff_right (by decide : 1 < 2)).mp
  rw [mul_comm k (Nat.log 2 (a+D)), pow_mul, pow_add, mul_comm (k+1), pow_mul]
  have hb : a+D ≤ 2 * max a n := by omega
  refine (Nat.pow_le_pow_left ((Nat.pow_log_le_self _ hz).trans hb) _).trans ?_
  rw [mul_pow]
  exact Nat.mul_le_mul_left _ (hmax.trans
    (Nat.pow_le_pow_left (Nat.lt_pow_succ_log_self (by decide) n).le _))

private lemma bin_deficit {n a D : ℕ} (ha : 0 < a) (hD : D+1 ≤ n)
    {S : Finset ℕ} (hs : S ⊆ Icc a (a+D)) (hp : ∏ i ∈ S, i = n !) :
    n-D ≤ Nat.log 2 (a+D) + Nat.log 2 (n-(D+1)) + 2 := by
  let j := n-(D+1)
  have hd : n ! ∣ (D+1)! * (a+D).choose (D+1) := by
    rw [← full_interval ha, ← hp]
    exact prod_dvd_prod_of_subset _ _ _ hs
  have hdiv : j ! ∣ (a+D).choose (D+1) :=
    (Nat.mul_dvd_mul_iff_left (Nat.factorial_pos (D+1))).mp
      ((Nat.factorial_mul_factorial_dvd_factorial hD).trans hd)
  have hne : (a+D).choose (D+1) ≠ 0 := (Nat.choose_pos (by omega)).ne'
  have he := ((Nat.factorization_le_iff_dvd (Nat.factorial_ne_zero _) hne).mpr hdiv) 2
  have hl := he.trans Nat.factorization_choose_le_log
  have hf := Nat.sub_one_mul_factorization_factorial (n := j) Nat.prime_two
  have hlist : ∀ l : List ℕ, (∀ d ∈ l, d < 2) → l.sum ≤ l.length := by
    intro l
    induction l with
    | nil => simp
    | cons a l ih =>
      intro ht
      have := ih (fun d hd => ht d (List.mem_cons_of_mem _ hd))
      have := ht a (List.mem_cons_self ..)
      rw [List.sum_cons, List.length_cons]
      omega
  have hdg := hlist (Nat.digits 2 j) (fun _ h => Nat.digits_lt_base (by decide) h)
  by_cases hj : j = 0
  · omega
  rw [Nat.length_digits _ _ (by decide) hj] at hdg
  have hc : j - (Nat.digits 2 j).sum ≤ Nat.log 2 (a+D) := by
    rw [← hf, show (2:ℕ)-1 = 1 by decide, one_mul]
    exact hl
  change n-D ≤ Nat.log 2 (a+D) + Nat.log 2 j + 2
  have hlen : j ≤ Nat.log 2 (a+D) + (Nat.log 2 j + 1) := by omega
  omega

/-- A fixed integer precision costs three units in the numerator. -/
lemma sharp_integer (k : ℕ) :
    ∀ᶠ n : ℕ in atTop, k * (n - f n) ≤ (k+3) * Nat.log 2 n := by
  filter_upwards [dense k, logarithmic_deficit, eventually_ge_atTop 2,
    log_grows.eventually (absorb (16^k) k), log_grows.eventually_ge_atTop (4*k+1)]
    with n hdense hdef hn hpow hlarge
  obtain ⟨_,hdn,a,ha,S,hs,hsa,hsb,hp⟩ := minimum_span hn
  have ht := hdense a ha S hs hsa hsb hp
  have he := endpoint_log (by omega : 0 < n) (by omega : f n ≤ n) hs hp ht
    (card_pos.mpr ⟨_,hsa⟩).ne'
  have hd := bin_deficit ha hdn hs hp
  have hj : k * Nat.log 2 (n-(f n+1)) ≤ Nat.log 2 n := by
    have h := Nat.log_mono_right (b := 2)
      (show n-(f n+1) ≤ 16 * Nat.log 2 n by omega)
    refine (Nat.mul_le_mul_left _ h).trans ?_
    apply (Nat.pow_le_pow_iff_right (by decide : 1 < 2)).mp
    rw [mul_comm k, pow_mul]
    rw [← mul_pow] at hpow
    exact (Nat.pow_le_pow_left (Nat.pow_log_le_self _ (by omega)) _).trans hpow
  linarith only [Nat.mul_le_mul_left k hd, he, hj, hlarge]

/-- The leading constant one for the logarithmic deficit of the minimum span. -/
theorem sharp_span :
    ∀ δ : ℝ, 0 < δ → ∀ᶠ n : ℕ in atTop,
      (n : ℝ) - (1 + δ) * (Real.log (n : ℝ) / Real.log 2) ≤ (Erdos393.f n : ℝ) := by
  intro δ hδ
  obtain ⟨k,hk⟩ := exists_nat_gt (3/δ)
  have hpos : (0:ℝ) < k := lt_trans (by positivity) hk
  have hδk : 3 < (k:ℝ) * δ := (div_lt_iff₀ hδ).mp hk
  filter_upwards [sharp_integer k, eventually_ge_atTop 2] with n h hn
  obtain ⟨_,hdn,-⟩ := minimum_span hn
  have hh : (k:ℝ) * ((n:ℝ) - f n) ≤ ((k:ℝ)+3) * (Nat.log 2 n:ℝ) := by
    rw [← Nat.cast_sub (by omega : f n ≤ n)]
    exact_mod_cast h
  have hl : (Nat.log 2 n:ℝ) ≤ Real.log n / Real.log 2 := by
    apply (le_div_iff₀ (Real.log_pos (by norm_num : (1:ℝ) < 2))).mpr
    rw [← Real.log_pow]
    exact Real.log_le_log (by positivity) (by exact_mod_cast
      (Nat.pow_log_le_self 2 (by omega : n ≠ 0)))
  rw [sub_le_comm]
  apply le_of_mul_le_mul_left _ hpos
  rw [← mul_assoc]
  exact hh.trans (mul_le_mul (by linarith) hl (by positivity) (by positivity))

end Erdos393

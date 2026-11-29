import A343099.CutoffPrimes

namespace A343099

/- The small-cutoff argument was independently contributed and checked by
swarm member m2. The large-cutoff and final assembly were developed locally. -/
open Real

/-- `ω(n)`: the number of distinct prime divisors of `n`. -/
def Om (n : ℕ) : ℕ := n.primeFactors.card

/-! ## Elementary logarithmic inequalities, no calculus -/

/-- `log (1 + t) ≤ 2 √t` for `t ≥ 0`. -/
lemma log_one_add_le_two_sqrt (t : ℝ) (ht : 0 ≤ t) : Real.log (1 + t) ≤ 2 * Real.sqrt t := by
  have h1 : 0 < 1 + t := by linarith
  have hpos : 0 < Real.sqrt (1 + t) := Real.sqrt_pos.mpr h1
  have hlog : Real.log (1 + t) = 2 * Real.log (Real.sqrt (1 + t)) := by
    rw [Real.log_sqrt h1.le]
    ring
  have hb : Real.log (Real.sqrt (1 + t)) ≤ Real.sqrt (1 + t) - 1 :=
    Real.log_le_sub_one_of_pos hpos
  have hc : Real.sqrt (1 + t) ≤ Real.sqrt t + 1 := by
    rw [← Real.sqrt_sq (by positivity : (0:ℝ) ≤ Real.sqrt t + 1)]
    apply Real.sqrt_le_sqrt
    nlinarith [Real.sq_sqrt ht, Real.sqrt_nonneg t]
  linarith

lemma log_two_lt : Real.log 2 < 0.694 := lt_trans Real.log_two_lt_d9 (by norm_num)

lemma log_ten_lt : Real.log 10 < 2.39 := by
  have h2 := log_two_lt
  have h4 : Real.log 4 = 2 * Real.log 2 := by
    rw [show (4:ℝ) = 2 ^ 2 by norm_num, Real.log_pow]
    push_cast
    ring
  have h5 : Real.log 5 ≤ 2 * Real.log 2 + 0.3 := by
    have hm : Real.log 5 = Real.log (4 * 1.25) := by norm_num
    rw [hm, Real.log_mul (by norm_num) (by norm_num), h4]
    have h125 : Real.log 1.25 ≤ 1.25 - 1 := Real.log_le_sub_one_of_pos (by norm_num)
    linarith
  have h10 : Real.log 10 = Real.log 2 + Real.log 5 := by
    rw [show (10:ℝ) = 2 * 5 by norm_num, Real.log_mul (by norm_num) (by norm_num)]
  linarith

lemma log_ten_gt : 2.19 < Real.log 10 := by
  have h3 : (1.0986122 : ℝ) < Real.log 3 := by
    have := Real.log_three_gt_d9
    linarith
  have h9 : Real.log 9 = 2 * Real.log 3 := by
    rw [show (9:ℝ) = 3 ^ 2 by norm_num, Real.log_pow]
    push_cast
    ring
  have hlt : Real.log 9 < Real.log 10 := Real.log_lt_log (by norm_num) (by norm_num)
  linarith

/-- For `x ≥ 10^8`, `log x < √x / 448`. -/
lemma log_lt_sqrt_div (x : ℝ) (hx : (100000000 : ℝ) ≤ x) :
    Real.log x < Real.sqrt x / 448 := by
  have hxpos : 0 < x := by linarith
  have hlog1 : Real.log (100000000 : ℝ) < 19.12 := by
    have : (100000000 : ℝ) = 10 ^ 8 := by norm_num
    rw [this, Real.log_pow]
    push_cast
    nlinarith [log_ten_lt]
  have ht : 0 ≤ x / 100000000 - 1 := by
    rw [sub_nonneg, le_div_iff₀ (by norm_num)]
    linarith
  have hsplit : Real.log x = Real.log 100000000 + Real.log (x / 100000000) := by
    rw [← Real.log_mul (by norm_num) (by positivity)]
    congr 1
    field_simp
  have hx1 : Real.log (x / 100000000) = Real.log (1 + (x / 100000000 - 1)) := by ring_nf
  have hb := log_one_add_le_two_sqrt (x / 100000000 - 1) ht
  have hsq_bound : Real.sqrt (x / 100000000 - 1) ≤ Real.sqrt x / 10000 := by
    rw [← Real.sqrt_sq (by positivity : (0:ℝ) ≤ Real.sqrt x / 10000)]
    apply Real.sqrt_le_sqrt
    have hx2 : Real.sqrt x ^ 2 = x := Real.sq_sqrt hxpos.le
    nlinarith [Real.sqrt_nonneg x]
  have hxsqrt : (10000 : ℝ) ≤ Real.sqrt x := by
    rw [← Real.sqrt_sq (by norm_num : (0:ℝ) ≤ 10000)]
    apply Real.sqrt_le_sqrt
    linarith
  rw [hsplit, hx1]
  linarith

/-- Small-`ω` branch of the explicit cutoff: `ω(d) ≤ 6` and `d ≥ 10^8` give
`2^(ω(d)-1) < √d/(14 log d)`. -/
theorem cutoff_small (d : ℕ) (hd : (100000000 : ℝ) ≤ d) (hd1 : 1 < d) (hk : Om d ≤ 6) :
    (2:ℝ) ^ (Om d - 1) < Real.sqrt d / (14 * Real.log d) := by
  have hlogpos : 0 < Real.log (d : ℝ) := by
    apply Real.log_pos
    linarith
  have hsqrtpos : 0 < Real.sqrt (d : ℝ) := Real.sqrt_pos.mpr (by linarith)
  have h1 : Om d - 1 ≤ 5 := by omega
  have h2 : (2:ℝ) ^ (Om d - 1) ≤ 32 := by
    calc (2:ℝ) ^ (Om d - 1) ≤ 2 ^ 5 := by
          apply pow_le_pow_right₀ (by norm_num) h1
      _ = 32 := by norm_num
  have h3 : Real.log (d : ℝ) < Real.sqrt (d : ℝ) / 448 := log_lt_sqrt_div (d : ℝ) hd
  have h4 : (32:ℝ) < Real.sqrt (d : ℝ) / (14 * Real.log (d : ℝ)) := by
    rw [lt_div_iff₀ (by positivity)]
    nlinarith
  linarith


/-- The function used to compare the class-number lower bound with powers of
2. -/
noncomputable def sqrtLog (x : ℝ) : ℝ := Real.sqrt x / Real.log x

@[simp] lemma sqrtLog_eq (x : ℝ) : sqrtLog x = Real.sqrt x / Real.log x := by rfl

lemma seven_lt_sqrt59 : (7 : ℝ) < Real.sqrt 59 := by
  rw [← Real.sqrt_sq (by norm_num : (0 : ℝ) ≤ 7)]
  exact Real.sqrt_lt_sqrt (by norm_num) (by norm_num)

lemma log59_lt_five : Real.log 59 < 5 := by
  have h64 : Real.log 64 = 6 * Real.log 2 := by
    rw [show (64 : ℝ) = 2 ^ 6 by norm_num, Real.log_pow]
    push_cast
    ring
  have hlt : Real.log 59 < Real.log 64 := Real.log_lt_log (by norm_num) (by norm_num)
  have h2 := log_two_lt
  linarith

lemma eighteen_lt_log_of_oneBillion_le {x : ℝ} (hx : (1000000000 : ℝ) ≤ x) :
    18 < Real.log x := by
  have hbase : (9 * 2.19 : ℝ) < Real.log 1000000000 := by
    rw [show (1000000000 : ℝ) = 10 ^ 9 by norm_num, Real.log_pow]
    push_cast
    nlinarith [log_ten_gt]
  have hmono : Real.log 1000000000 ≤ Real.log x :=
    Real.log_le_log (by norm_num) hx
  norm_num at hbase
  linarith

/-- Derivative of `sqrtLog` above `10^9`. -/
lemma hasDerivAt_sqrtLog {x : ℝ} (hx : (1000000000 : ℝ) ≤ x) :
    HasDerivAt sqrtLog
      ((Real.log x - 2) / (2 * Real.sqrt x * (Real.log x) ^ 2)) x := by
  have hxpos : 0 < x := by positivity
  have hxne : x ≠ 0 := hxpos.ne'
  have hlogpos : 0 < Real.log x := lt_trans (by norm_num) (eighteen_lt_log_of_oneBillion_le hx)
  have hlog : Real.log x ≠ 0 := hlogpos.ne'
  convert (Real.hasDerivAt_sqrt hxne).div (Real.hasDerivAt_log hxne) hlog using 1
  · ext y
    simp [sqrtLog_eq]
  · field_simp [hxne, hlog]
    rw [Real.sq_sqrt hxpos.le]
    ring

lemma monotoneOn_sqrtLog : MonotoneOn sqrtLog (Set.Ici 1000000000) := by
  apply StrictMonoOn.monotoneOn (strictMonoOn_of_deriv_pos (convex_Ici (1000000000 : ℝ)) ?continuous ?positive)
  case continuous =>
    intro x hx
    exact (hasDerivAt_sqrtLog hx).continuousAt.continuousWithinAt
  case positive =>
    intro x hx
    rw [interior_Ici, Set.mem_Ioi] at hx
    rw [(hasDerivAt_sqrtLog hx.le).deriv]
    have hlog := eighteen_lt_log_of_oneBillion_le hx.le
    have hsqrt : 0 < Real.sqrt x := Real.sqrt_pos.mpr (by positivity)
    exact div_pos (by linarith) (by positivity)

/-- Exact multiplicative form of `sqrtLog` at 59 times a positive argument. -/
lemma sqrtLog_59_mul {x : ℝ} (hx : 0 < x) :
    sqrtLog (59 * x) = Real.sqrt 59 * Real.sqrt x / (Real.log 59 + Real.log x) := by
  have hxne : x ≠ 0 := hx.ne'
  dsimp [sqrtLog]
  rw [Real.sqrt_mul (by norm_num : (0 : ℝ) ≤ 59), Real.log_mul (by norm_num) hxne]

lemma sqrtLog_growth {x : ℝ} (hx : (1000000000 : ℝ) ≤ x) :
    2 * sqrtLog x < sqrtLog (59 * x) := by
  have hxpos : 0 < x := by positivity
  have hlogx : 18 < Real.log x := eighteen_lt_log_of_oneBillion_le hx
  have hsqrtx : 0 < Real.sqrt x := Real.sqrt_pos.mpr hxpos
  change 2 * (Real.sqrt x / Real.log x) < sqrtLog (59 * x)
  rw [sqrtLog_59_mul hxpos]
  rw [show 2 * (Real.sqrt x / Real.log x) = (2 * Real.sqrt x) / Real.log x by ring,
    div_lt_div_iff₀ (by positivity) (by positivity)]
  have hs := seven_lt_sqrt59
  have hl := log59_lt_five
  have hprod : 0 < Real.sqrt x * Real.log x := by positivity
  have h₁ : 5 * (Real.sqrt x * Real.log x) <
      (Real.sqrt 59 - 2) * (Real.sqrt x * Real.log x) := by nlinarith
  have h₂ : 2 * Real.sqrt x * Real.log 59 < 10 * Real.sqrt x := by nlinarith
  have h₃ : 10 * Real.sqrt x < 5 * (Real.sqrt x * Real.log x) := by nlinarith
  nlinarith

lemma oneBillion_le_59_pow_mul (m : ℕ) :
    (1000000000 : ℝ) ≤ 1000000000 * (59 : ℝ) ^ m := by
  have hpow : (1 : ℝ) ≤ (59 : ℝ) ^ m := one_le_pow₀ (by norm_num)
  nlinarith

/-- Estimates on the exact comparison sequence `10^9 * 59^m`. -/
lemma pow_lt_sqrtLog_sequence : ∀ m : ℕ,
    (2 : ℝ) ^ (m + 6) < sqrtLog (1000000000 * (59 : ℝ) ^ m) / 14
  | 0 => by
    norm_num
    have hs : (30000 : ℝ) < Real.sqrt 1000000000 := by
      rw [← Real.sqrt_sq (by norm_num : (0 : ℝ) ≤ 30000)]
      exact Real.sqrt_lt_sqrt (by norm_num) (by norm_num)
    have hl : Real.log 1000000000 < 45 / 2 := by
      rw [show (1000000000 : ℝ) = 10 ^ 9 by norm_num, Real.log_pow]
      push_cast
      nlinarith [log_ten_lt]
    have hlp : 0 < Real.log 1000000000 := Real.log_pos (by norm_num)
    rw [lt_div_iff₀ (by positivity), lt_div_iff₀ hlp]
    nlinarith
  | m + 1 => by
    have hbase := pow_lt_sqrtLog_sequence m
    have hseq : (1000000000 : ℝ) ≤ 1000000000 * (59 : ℝ) ^ m :=
      oneBillion_le_59_pow_mul m
    have hg := sqrtLog_growth hseq
    rw [show (1000000000 : ℝ) * (59 : ℝ) ^ (m + 1) =
      59 * (1000000000 * (59 : ℝ) ^ m) by ring]
    have hscaled : 2 * (sqrtLog (1000000000 * (59 : ℝ) ^ m) / 14) =
        2 * sqrtLog (1000000000 * (59 : ℝ) ^ m) / 14 := by ring
    calc
      (2 : ℝ) ^ (m + 1 + 6) = 2 * (2 : ℝ) ^ (m + 6) := by ring
      _ < 2 * (sqrtLog (1000000000 * (59 : ℝ) ^ m) / 14) := by nlinarith
      _ = 2 * sqrtLog (1000000000 * (59 : ℝ) ^ m) / 14 := hscaled
      _ < sqrtLog (59 * (1000000000 * (59 : ℝ) ^ m)) / 14 := by
        exact (div_lt_div_iff_of_pos_right (by norm_num : (0 : ℝ) < 14)).mpr hg

/-- Large-prime-support branch of the cutoff. -/
lemma cutoff_large {d : ℕ} (hd : (1000000000 * 59 ^ (d.primeFactors.card - 7) : ℕ) ≤ d)
    (hk : 7 ≤ d.primeFactors.card) :
    (2 : ℝ) ^ (d.primeFactors.card - 1) < Real.sqrt d / (14 * Real.log d) := by
  let m := d.primeFactors.card - 7
  have hm : d.primeFactors.card - 1 = m + 6 := by dsimp [m]; omega
  rw [hm]
  have hseq := pow_lt_sqrtLog_sequence m
  have hd' : (1000000000 : ℝ) * (59 : ℝ) ^ m ≤ (d : ℝ) := by
    exact_mod_cast hd
  have hmono := monotoneOn_sqrtLog (Set.mem_Ici.mpr (oneBillion_le_59_pow_mul m))
    (Set.mem_Ici.mpr (le_trans (oneBillion_le_59_pow_mul m) hd')) hd'
  dsimp [sqrtLog] at hmono ⊢
  dsimp [sqrtLog] at hseq
  change (2 : ℝ) ^ (m + 6) < Real.sqrt (d : ℝ) / (14 * Real.log (d : ℝ))
  calc
    (2 : ℝ) ^ (m + 6) < Real.sqrt (1000000000 * (59 : ℝ) ^ m) /
        (14 * Real.log (1000000000 * (59 : ℝ) ^ m)) := by
      convert hseq using 1 <;> ring
    _ ≤ Real.sqrt (d : ℝ) / (14 * Real.log (d : ℝ)) := by
      have hd := div_le_div_of_nonneg_right hmono (by norm_num : (0 : ℝ) ≤ 14)
      convert hd using 1 <;> ring

/-- The complete explicit cutoff, conditional only on prime support and the
arithmetic class-number comparison. -/
theorem squarefreeCoreCutoff_of_classNumberComparison
    (hsupport : PrimeSupportObstruction) (hcompare : BadSquarefreeClassNumberComparison) :
    SquarefreeCoreCutoff := by
  intro d hdsq hbad
  by_contra hd
  have hdge : 100000000 ≤ d := by omega
  by_cases hk : d.primeFactors.card ≤ 6
  · have hcomp := hcompare (d := d) hdsq hbad
    have hsmall : (2 : ℝ) ^ (d.primeFactors.card - 1) < Real.sqrt (d : ℝ) /
        (14 * Real.log (d : ℝ)) := cutoff_small d (by exact_mod_cast hdge) (by omega) hk
    exact (lt_asymm hcomp) hsmall
  · have hk7 : 7 ≤ d.primeFactors.card := by omega
    have hprod := oneBillion_mul_59_pow_lt_primeFactors_prod_of_bad hsupport hbad hk7
    rw [Nat.prod_primeFactors_of_squarefree hdsq] at hprod
    have hcomp := hcompare (d := d) hdsq hbad
    exact (lt_asymm hcomp) (cutoff_large hprod.le hk7)

end A343099


/-
A343099 — the scalar budget of the native Pintz route, with the *exact* threshold.

Setting: `d ≥ 10^8` a bad squarefree core, `y = (d/10^8)^(1/6)`, `h = h(d)`,
`ell = L_d(1)`.  The route consumes

  (size)    `10^8 * 8^m ≤ d`            (prime support)
  (count)   `h ≤ 32 * 2^m`              (upper form count)
  (lower)   `c / (log d + 16) ≤ ell`    (L-one lower bound, target `c = 1/2`)
  (density) `ell * sqrt d ≤ (18/5) * h` (density / form-count output)

and derives a contradiction.  The whole constant bookkeeping reduces to one
input: how well `log 10` is bounded.  `lt_cutoff_of_logBound` states the
threshold as a function of a parameter `A ≥ log 10`,

  `budgetC A = (18/5) * 32 * (8A + 16) / 10^4`,

so that
  * `A = 3`      gives `budgetC 3 = 288/625 = 0.4608` (the stated threshold), and
  * `A = log 10` gives `sharpC ≈ 0.3965263`, which is what the true hypothesis
                 set yields.

`sharpC_optimal` shows the hypotheses are simultaneously satisfiable at
`(d, h, m) = (10^8, 32, 0)` with `c = sharpC`, so `c > sharpC` cannot be
weakened within these four hypothesis shapes.  The improvement from `288/625`
to `sharpC` comes from using `log d + 16 = (8 log 10 + 16) + 6 log y` exactly
instead of the coarser `log d + 16 ≤ 40 y`.

No `sorry`, no custom axiom, no `native_decide`.
-/
import Mathlib

namespace A343099.PintzBudget

/-- The budget constant as a function of the logarithm input `A ≥ log 10`. -/
noncomputable def budgetC (A : ℝ) : ℝ := (18 / 5) * 32 * (8 * A + 16) / 10 ^ 4

/-- The exact constant available from `log 10` itself. -/
noncomputable def sharpC : ℝ := budgetC (Real.log 10)

theorem log_ten_lt_three : Real.log 10 < 3 := by
  calc Real.log 10 ≤ Real.log 16 := Real.log_le_log (by norm_num) (by norm_num)
    _ = 4 * Real.log 2 := by
        rw [show (16 : ℝ) = 2 ^ (4 : ℕ) by norm_num, Real.log_pow]
        norm_num
    _ < 3 := by linarith [Real.log_two_lt_d9]

theorem log_ten_pos : 0 < Real.log 10 := Real.log_pos (by norm_num)

/-- The stated threshold `288/625` is exactly the `A = 3` instance. -/
theorem budgetC_three : budgetC 3 = 288 / 625 := by
  unfold budgetC
  norm_num

theorem budgetC_mono {A B : ℝ} (h : A ≤ B) : budgetC A ≤ budgetC B := by
  unfold budgetC
  have h1 : 8 * A + 16 ≤ 8 * B + 16 := by linarith
  have h3 : (18 / 5) * 32 * (8 * A + 16) ≤ (18 / 5) * 32 * (8 * B + 16) :=
    mul_le_mul_of_nonneg_left h1 (by norm_num)
  exact div_le_div_of_nonneg_right h3 (by norm_num)

theorem budgetC_pos {A : ℝ} (hA : 0 < A) : 0 < budgetC A := by
  unfold budgetC
  have : 0 < 8 * A + 16 := by linarith
  positivity

theorem sharpC_pos : 0 < sharpC := budgetC_pos log_ten_pos

/-- `288/625 = 0.4608` is valid but strictly weaker than the exact constant. -/
theorem sharpC_lt_288_div_625 : sharpC < 288 / 625 := by
  have h := log_ten_lt_three
  unfold sharpC budgetC
  nlinarith

theorem sharpC_lt_half : sharpC < 1 / 2 := by
  have h := sharpC_lt_288_div_625
  linarith

/-- The density constant `18/5` dominates `π`, which is what makes the
class-number-formula input `L_d(1) * sqrt d = π * h(d)` usable. -/
theorem pi_lt_eighteen_fifths : Real.pi < 18 / 5 := by
  have h := Real.pi_lt_d2
  linarith

/-- **The scalar budget.**  For every logarithm bound `A ≥ log 10`, the four
hypothesis shapes of the native Pintz route force `c ≤ budgetC A`; hence any
`c > budgetC A` closes the cutoff. -/
theorem lt_cutoff_of_logBound (A : ℝ) (hA : Real.log 10 ≤ A)
    (d h m : ℕ) (ell c : ℝ)
    (size : 10 ^ 8 * 8 ^ m ≤ d) (count : h ≤ 32 * 2 ^ m)
    (lower : c / (Real.log (d : ℝ) + 16) ≤ ell)
    (density : ell * Real.sqrt (d : ℝ) ≤ (18 / 5) * (h : ℝ))
    (hc : budgetC A < c) : d < 10 ^ 8 := by
  by_contra! hd
  let y : ℝ := ((d : ℝ) / 100000000) ^ ((6 : ℝ)⁻¹)
  have hratio : 1 ≤ (d : ℝ) / 100000000 := by
    apply (le_div_iff₀ (by norm_num)).2
    exact_mod_cast (show 100000000 ≤ d by omega)
  have hy : 1 ≤ y := by
    simpa [y] using
      (Real.rpow_le_rpow (by norm_num : (0 : ℝ) ≤ 1) hratio
        (by norm_num : 0 ≤ (6 : ℝ)⁻¹))
  have hy0 : 0 < y := lt_of_lt_of_le (by norm_num) hy
  have hy6 : y ^ 6 = (d : ℝ) / 100000000 := by
    apply Real.rpow_inv_natCast_pow
    · positivity
    · decide
  have hd_eq : (d : ℝ) = 100000000 * y ^ 6 := by linarith only [hy6]
  have hsqrt : Real.sqrt (d : ℝ) = 10000 * y ^ 3 := by
    have hs : (10000 * y ^ 3) ^ 2 = (d : ℝ) := by rw [hd_eq]; ring
    rw [← hs, Real.sqrt_sq (by positivity)]
  have hsize : (8 : ℝ) ^ m ≤ y ^ 6 := by
    rw [hy6]
    apply (le_div_iff₀ (by norm_num)).2
    rw [mul_comm]
    exact_mod_cast size
  have hpow : ((2 : ℝ) ^ m) ^ 3 ≤ (y ^ 2) ^ 3 := by
    have hleft : ((2 : ℝ) ^ m) ^ 3 = (8 : ℝ) ^ m := by
      rw [← pow_mul, mul_comm, pow_mul]
      norm_num
    rw [hleft, ← pow_mul]
    exact hsize
  have hsupport : (2 : ℝ) ^ m ≤ y ^ 2 := by
    by_contra! hbad
    exact (not_lt_of_ge hpow) (pow_lt_pow_left₀ hbad (by positivity) (by decide))
  have hcount : (h : ℝ) ≤ 32 * y ^ 2 :=
    (by exact_mod_cast count : (h : ℝ) ≤ 32 * (2 : ℝ) ^ m).trans
      (mul_le_mul_of_nonneg_left hsupport (by norm_num))
  have hlog_eq : Real.log (d : ℝ) = 8 * Real.log 10 + 6 * Real.log y := by
    rw [hd_eq, Real.log_mul (by norm_num) (pow_ne_zero _ hy0.ne'),
      show (100000000 : ℝ) = 10 ^ (8 : ℕ) by norm_num, Real.log_pow, Real.log_pow]
    norm_num
  /- The single step that fixes the constant: `log y ≤ y - 1` with `y ≥ 1` gives
     `6 log y ≤ (8A + 16) (y - 1)`, hence
     `log d + 16 = (8 log 10 + 16) + 6 log y ≤ (8A + 16) y`.
     That right-hand side is *attained* at `y = 1` when `A = log 10`. -/
  have hlogy : 6 * Real.log y ≤ (8 * A + 16) * (y - 1) := by
    have h1 : Real.log y ≤ y - 1 := Real.log_le_sub_one_of_pos hy0
    have h3 : (0 : ℝ) ≤ y - 1 := by linarith
    have h4 : (0 : ℝ) ≤ 8 * A + 16 - 6 := by linarith [hA, log_ten_pos]
    have h5 : (0 : ℝ) ≤ (y - 1) * (8 * A + 16 - 6) := mul_nonneg h3 h4
    nlinarith [h1, h5]
  have hlog : Real.log (d : ℝ) + 16 ≤ (8 * A + 16) * y := by
    nlinarith [hlog_eq, hlogy, hA]
  have hD : (1 : ℝ) ≤ d := by exact_mod_cast (show 1 ≤ d by omega)
  have hden : 0 < Real.log (d : ℝ) + 16 := by linarith [Real.log_nonneg hD]
  have hlower : c ≤ ell * (Real.log (d : ℝ) + 16) := (div_le_iff₀ hden).mp lower
  have hbound : c * Real.sqrt (d : ℝ) ≤
      (18 / 5) * (h : ℝ) * (Real.log (d : ℝ) + 16) := by
    calc c * Real.sqrt (d : ℝ)
        ≤ (ell * (Real.log (d : ℝ) + 16)) * Real.sqrt (d : ℝ) :=
          mul_le_mul_of_nonneg_right hlower (Real.sqrt_nonneg _)
      _ = (ell * Real.sqrt (d : ℝ)) * (Real.log (d : ℝ) + 16) := by ring
      _ ≤ ((18 / 5) * (h : ℝ)) * (Real.log (d : ℝ) + 16) :=
          mul_le_mul_of_nonneg_right density hden.le
      _ = (18 / 5) * (h : ℝ) * (Real.log (d : ℝ) + 16) := by ring
  have hupper : (18 / 5) * (h : ℝ) * (Real.log (d : ℝ) + 16) ≤
      budgetC A * Real.sqrt (d : ℝ) := by
    have hstep : (18 / 5) * (h : ℝ) * (Real.log (d : ℝ) + 16) ≤
        (18 / 5) * (32 * y ^ 2) * ((8 * A + 16) * y) := by
      have h1 : (18 / 5 : ℝ) * (h : ℝ) ≤ (18 / 5) * (32 * y ^ 2) :=
        mul_le_mul_of_nonneg_left hcount (by norm_num)
      exact mul_le_mul h1 hlog hden.le (by positivity)
    have heq : (18 / 5) * (32 * y ^ 2) * ((8 * A + 16) * y) =
        budgetC A * Real.sqrt (d : ℝ) := by
      rw [hsqrt]
      unfold budgetC
      ring
    linarith [hstep, heq]
  have hdpos : (0 : ℝ) < d := by exact_mod_cast (show 0 < d by omega)
  nlinarith [hbound.trans hupper, Real.sqrt_pos_of_pos hdpos, hc]

/-- The exact constant `sharpC` suffices. -/
theorem lt_cutoff_of_gt (d h m : ℕ) (ell c : ℝ)
    (size : 10 ^ 8 * 8 ^ m ≤ d) (count : h ≤ 32 * 2 ^ m)
    (lower : c / (Real.log (d : ℝ) + 16) ≤ ell)
    (density : ell * Real.sqrt (d : ℝ) ≤ (18 / 5) * (h : ℝ))
    (hc : sharpC < c) : d < 10 ^ 8 :=
  lt_cutoff_of_logBound (Real.log 10) le_rfl d h m ell c size count lower density hc

/-- The stated target `c > 288/625 = 0.4608` suffices. -/
theorem lt_cutoff_of_gt_288 (d h m : ℕ) (ell c : ℝ)
    (size : 10 ^ 8 * 8 ^ m ≤ d) (count : h ≤ 32 * 2 ^ m)
    (lower : c / (Real.log (d : ℝ) + 16) ≤ ell)
    (density : ell * Real.sqrt (d : ℝ) ≤ (18 / 5) * (h : ℝ))
    (hc : 288 / 625 < c) : d < 10 ^ 8 := by
  refine lt_cutoff_of_logBound 3 log_ten_lt_three.le d h m ell c size count lower density ?_
  rw [budgetC_three]
  exact hc

/-- The current target `c = 1/2` suffices, in exactly the statement shape used
by the existing assembly (`1/(2*(log d+16)) ≤ ell`, `d < 100000000`), so this is
a literal drop-in replacement for that lemma. -/
theorem lt_cutoff_of_half (d h m : ℕ) (ell : ℝ)
    (size : 100000000 * 8 ^ m ≤ d) (count : h ≤ 32 * 2 ^ m)
    (lower : 1 / (2 * (Real.log (d : ℝ) + 16)) ≤ ell)
    (density : ell * Real.sqrt (d : ℝ) ≤ (18 / 5) * (h : ℝ)) : d < 100000000 := by
  refine lt_cutoff_of_gt d h m ell (1 / 2) size count ?_ density sharpC_lt_half
  rw [div_div]
  exact lower

/-- **Optimality.**  The four hypothesis shapes are simultaneously satisfiable
at `(d, h, m) = (10^8, 32, 0)` with `c = sharpC`, so the conclusion `d < 10^8`
genuinely fails there.  Hence within these four hypothesis shapes the threshold
`c > sharpC` is exact, and no smaller constant follows from them alone. -/
theorem sharpC_optimal :
    ∃ (d h m : ℕ) (ell : ℝ),
      10 ^ 8 * 8 ^ m ≤ d ∧ h ≤ 32 * 2 ^ m ∧
        sharpC / (Real.log (d : ℝ) + 16) ≤ ell ∧
          ell * Real.sqrt (d : ℝ) ≤ (18 / 5) * (h : ℝ) ∧ ¬ d < 10 ^ 8 := by
  refine ⟨10 ^ 8, 32, 0, (18 / 5) * 32 / 10 ^ 4, by norm_num, by norm_num, ?_, ?_, by norm_num⟩
  · have hlog : Real.log ((10 ^ 8 : ℕ) : ℝ) = 8 * Real.log 10 := by
      rw [show (((10 ^ 8 : ℕ) : ℝ)) = 10 ^ (8 : ℕ) by norm_num, Real.log_pow]
      norm_num
    rw [hlog]
    have hpos : (0 : ℝ) < 8 * Real.log 10 + 16 := by
      have := log_ten_pos; linarith
    have heq : sharpC / (8 * Real.log 10 + 16) = (18 / 5) * 32 / 10 ^ 4 := by
      unfold sharpC budgetC
      field_simp
    rw [heq]
  · have hsqrt : Real.sqrt ((10 ^ 8 : ℕ) : ℝ) = 10000 := by
      rw [show (((10 ^ 8 : ℕ) : ℝ)) = (10000 : ℝ) ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
    rw [hsqrt]
    norm_num

#print axioms A343099.PintzBudget.lt_cutoff_of_logBound
#print axioms A343099.PintzBudget.lt_cutoff_of_gt
#print axioms A343099.PintzBudget.lt_cutoff_of_gt_288
#print axioms A343099.PintzBudget.lt_cutoff_of_half
#print axioms A343099.PintzBudget.sharpC_optimal
#print axioms A343099.PintzBudget.sharpC_lt_288_div_625
#print axioms A343099.PintzBudget.budgetC_three
#print axioms A343099.PintzBudget.pi_lt_eighteen_fifths

end A343099.PintzBudget

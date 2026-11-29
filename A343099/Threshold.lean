import Mathlib

/-!
# A343099 / swarm smx1gcpo9, member m1, direction B

## The sharp analytic constant the `10^8` cutoff really needs

`A343099.CutoffReal.cutoff_small` proves the `ω ≤ 6` branch of the explicit
cutoff for the specific constant `14`:

  `d ≥ 10^8`, `ω(d) ≤ 6`  ⟹  `2^(ω(d)-1) < √d / (14 log d)`,

via the crude logarithmic bound `log x < √x / 448` (`x ≥ 10^8`).

That branch is the *only* binding one: the `ω ≥ 7` branch has enormous
slack (there `2^(ω-1)` is bounded by a fixed power of `59^(ω-1)` while
`√d/log d` grows at least like `59^((ω-1)/2)`).  So the constant in the
class-number comparison is dictated by this single inequality, and the
question "which constants `C` can replace `14`" has an exact answer:

  `√d / (C log d) > 32` for all `d ≥ 10^8`
    ⟺ `C < √(10^8) / (32 · log(10^8)) = 39.0625 / log 10 = 16.9657…`.

Here that is proved with explicit rational enclosures for `log 10`:
`16.8` works (`cutoff_small_gen`) and `17.1` does not (`threshold_sharp`).

Relevance: `ReducedFormLowerBoundWith C` gives
`√d/(C log d) ≤ hPrim d`, and one-sided Gauss gives `hPrim d ≤ 2^(ω d - 1)`
for `Bad d`; so *any* `C ≤ 16.8` (not only `14`) discharges the comparison,
while the unconditional Siegel–Tatuzawa constant `1/(7.732 π)` — i.e.
`C = 7.732 π = 24.29` — cannot: there the certified sieve would have to
reach `d ≈ 2.24 · 10^8`.  See `B_analysis.md`.
-/

namespace A343099B

open Real

/-! ## Rational enclosures for `log 10` -/

/-- `log 10 < 2.311`, from `10^3 = 1000 < 1024 = 2^10`. -/
theorem log_ten_lt : Real.log 10 < 2.311 := by
  have h : Real.log 1000 < Real.log 1024 := Real.log_lt_log (by norm_num) (by norm_num)
  have h1000 : Real.log 1000 = 3 * Real.log 10 := by
    rw [show (1000 : ℝ) = 10 ^ 3 by norm_num, Real.log_pow]
    push_cast
    ring
  have h1024 : Real.log 1024 = 10 * Real.log 2 := by
    rw [show (1024 : ℝ) = 2 ^ 10 by norm_num, Real.log_pow]
    push_cast
    ring
  rw [h1000, h1024] at h
  nlinarith [Real.log_two_lt_d9]

/-- `2.296 < log 10`, from `2^53 = 9007199254740992 < 10^16`. -/
theorem log_ten_gt : 2.296 < Real.log 10 := by
  have h : Real.log (2 ^ 53 : ℝ) < Real.log (10 ^ 16 : ℝ) :=
    Real.log_lt_log (by norm_num) (by norm_num)
  have h2 : Real.log ((2 : ℝ) ^ 53) = 53 * Real.log 2 := by
    rw [Real.log_pow]; push_cast; ring
  have h10 : Real.log ((10 : ℝ) ^ 16) = 16 * Real.log 10 := by
    rw [Real.log_pow]; push_cast; ring
  rw [h2, h10] at h
  nlinarith [Real.log_two_gt_d9]

/-- Enclosure of `log (10^8)`, the value of `log d` at the cutoff. -/
theorem log_hundred_million : 18.368 < Real.log (100000000 : ℝ)
    ∧ Real.log (100000000 : ℝ) < 18.488 := by
  have h : Real.log (100000000 : ℝ) = 8 * Real.log 10 := by
    rw [show (100000000 : ℝ) = 10 ^ 8 by norm_num, Real.log_pow]
    push_cast
    ring
  constructor
  · rw [h]; linarith [log_ten_gt]
  · rw [h]; linarith [log_ten_lt]

/-! ## `log x < √x / 540` above the cutoff -/

/-- Improved form of `A343099.CutoffReal.log_lt_sqrt_div` (which gives `√x/448`):
for `x ≥ 10^8`, `log x < √x / 540`.  Substituting `x = 10^8 t` with `t ≥ 1`
and using `log t = 2 log √t ≤ 2(√t - 1)`, the inequality reduces at `t = 1`
to `log (10^8) < 10^4/540`, which is `18.488 < 18.5185`. -/
theorem log_lt_sqrt_div_gen (x : ℝ) (hx : (100000000 : ℝ) ≤ x) :
    Real.log x < Real.sqrt x / 540 := by
  have hxpos : 0 < x := by linarith
  set t : ℝ := x / 100000000 with ht_def
  have ht1 : 1 ≤ t := by
    rw [ht_def, le_div_iff₀ (by norm_num)]
    linarith
  have htpos : 0 < t := by linarith
  have hx_eq : x = 100000000 * t := by
    rw [ht_def]; field_simp
  have hlog : Real.log x = Real.log (100000000 : ℝ) + Real.log t := by
    rw [hx_eq, Real.log_mul (by norm_num) htpos.ne']
  have hlog1 : Real.log (100000000 : ℝ) < 18.488 := log_hundred_million.2
  have hlogt : Real.log t ≤ 2 * (Real.sqrt t - 1) := by
    have hs : 0 < Real.sqrt t := Real.sqrt_pos.mpr htpos
    have h1 : Real.log (Real.sqrt t) ≤ Real.sqrt t - 1 := Real.log_le_sub_one_of_pos hs
    have h2 : Real.log (Real.sqrt t) = Real.log t / 2 := Real.log_sqrt htpos.le
    linarith
  have hsqrt : Real.sqrt x = 10000 * Real.sqrt t := by
    rw [hx_eq, Real.sqrt_mul (by norm_num),
      show Real.sqrt (100000000 : ℝ) = 10000 from by
        rw [show (100000000 : ℝ) = 10000 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]]
  have hu : 1 ≤ Real.sqrt t := Real.sqrt_one ▸ Real.sqrt_le_sqrt ht1
  rw [hlog, hsqrt]
  have key : 18.488 + 2 * (Real.sqrt t - 1) ≤ 10000 * Real.sqrt t / 540 := by
    nlinarith [hu]
  linarith

/-! ## The generalised small-`ω` cutoff -/

/-- `ω ≤ 6` branch of the explicit cutoff for **every** constant `C ≤ 16.8`
(compare `A343099.CutoffReal.cutoff_small`, which is the case `C = 14`):
if `d ≥ 10^8` and `k ≤ 5` (i.e. `k = ω(d) - 1` with `ω(d) ≤ 6`), then
`2^k < √d / (C log d)`.

`C` has to satisfy `C < 39.0625/log 10 = 16.9657`; the next theorem shows
that `17.1` already fails, so `16.9657` is the exact threshold. -/
theorem cutoff_small_gen (C : ℝ) (hC0 : 0 < C) (hC : C ≤ 16.8) {k : ℕ} (hk : k ≤ 5)
    (d : ℕ) (hd : (100000000 : ℝ) ≤ d) :
    (2 : ℝ) ^ k < Real.sqrt (d : ℝ) / (C * Real.log (d : ℝ)) := by
  have hlogpos : 0 < Real.log (d : ℝ) := Real.log_pos (by linarith)
  have hsqrtpos : 0 < Real.sqrt (d : ℝ) := Real.sqrt_pos.mpr (by linarith)
  have hlog : Real.log (d : ℝ) < Real.sqrt (d : ℝ) / 540 := log_lt_sqrt_div_gen _ hd
  have h2 : (2 : ℝ) ^ k ≤ 32 := by
    calc (2 : ℝ) ^ k ≤ 2 ^ 5 := pow_le_pow_right₀ (by norm_num) hk
      _ = 32 := by norm_num
  have hkey : (32 : ℝ) < Real.sqrt (d : ℝ) / (C * Real.log (d : ℝ)) := by
    rw [lt_div_iff₀ (by positivity)]
    nlinarith [hlog, hsqrtpos, hlogpos]
  linarith

/-- Sharpness: for every `C ≥ 17.1` the `ω ≤ 6` branch fails at `d = 10^8`
(the value `ω = 6` gives the right side `2^5 = 32`), so no constant larger
than `16.9657 = 39.0625/log 10` can be used with the `10^8` cutoff. -/
theorem threshold_sharp (C : ℝ) (hC : 17.1 ≤ C) :
    ¬ ((32 : ℝ) < Real.sqrt (100000000 : ℝ) / (C * Real.log (100000000 : ℝ))) := by
  have hlog : 18.368 < Real.log (100000000 : ℝ) := log_hundred_million.1
  have hsqrt : Real.sqrt (100000000 : ℝ) = 10000 := by
    rw [show (100000000 : ℝ) = 10000 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  rw [hsqrt]
  intro h
  rw [lt_div_iff₀ (by positivity)] at h
  nlinarith

end A343099B

/-! ## Axiom audit (must be only `propext`, `Classical.choice`, `Quot.sound`) -/

#print axioms A343099B.log_ten_lt
#print axioms A343099B.log_ten_gt
#print axioms A343099B.log_hundred_million
#print axioms A343099B.log_lt_sqrt_div_gen
#print axioms A343099B.cutoff_small_gen
#print axioms A343099B.threshold_sharp

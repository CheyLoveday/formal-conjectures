import Mathlib
import A343099.BoundaryLower

/-!
# A343099 / swarm smx2js8ff, member m5, direction d6 (card 8)

## The exact arithmetic content of `PintzCutoff.LOneLower` on the bad domain

The exposed analytic premise of the independent quaternion assembly is

```lean
A343099.PintzCutoff.LOneLower :=
  ∀ d, LargeBad d → 1 / (2 * (Real.log d + 16)) ≤ JacobiAbel.Lreal d 1
```

with `LargeBad d` = `Squarefree d ∧ Bad d ∧ PrimeSupport d ∧ 10^8 ≤ d`.

This file isolates what that inequality *is*, mathematically, once the two
class-count facts that the repository already banks are put together:

* `Boundary.boundaryFormLowerBound` (banked here, `A343099/BoundaryLower.lean`):
  `n % 8 = 3 → 1 < n → 2^(ω n - 1) ≤ hPrim n`;
* the native quaternion upper count `A343099.Consolidated.Cutoff.UpperCount`
  (banked at `verification/transport/PT5QuaternionTarget.lean:116`):
  `LargeBad d → hPrim d ≤ 2^(ω d - 1)`.

Together they give `hPrim d = 2^(ω d - 1)` on the whole `LargeBad` domain.
`hPrim_eq_of_card_upper` below takes the upper count as an explicit hypothesis,
so nothing here depends on rebuilding the quaternion chain; the hypothesis is
the banked `UpperCount` interface instantiated at a `LargeBad d`.

Feeding that exact value into the (classical, not formalised here) imaginary
quadratic class number formula `L(1, χ_{-d}) = π · h(-d) / √d`, the analytic
premise becomes the *purely arithmetic* inequality

`√d ≤ 2 · π · 2^(ω d - 1) · (log d + 16)`

(`loneLower_iff_arith`). This is a **conditional** equivalence: it uses the
class number formula and the class-count identification as explicit
hypotheses, and it says nothing about analytic routes that do not pass through
them. Consequences recorded here:

* `target_fails_of_small_card`: for every `d ≥ 10^8` and every `k` with
  `2^k ≤ 32`, `π · 2^k / √d` lies strictly below the target value. Instantiating
  `k = ω d - 1` gives the conditional scalar statement that, *given* the class
  number formula and the exact count, the target inequality fails at every
  `d ≥ 10^8` with `ω d ≤ 6`. So those two inputs alone cannot yield the premise
  in the small-cardinality range; locating the small-`ω` exclusion is where any
  route has to put its analytic content.
* `tatuzawa_lower_lt_target` / `tatuzawa_lower_lt_target_log`: the
  Siegel-method constant `0.655/(e log d)` (Elsenhans–Klüners–Nicolae Lemma 3
  via `L = π h/√d`) is *below* `1/(2 (log d + 16))` for `d ≥ 10^8`; the
  multiplier `π e/0.655 = 13.0378` exceeds `2π = 6.2832` by the factor
  `2.0750`. That route clears the separate `C ≤ 16.8` cutoff comparison but
  does **not** clear L-one.
-/

namespace A343099.LoneArith

open A343099.Boundary

/-! ## 0. Numeric input -/

/-- `log 10 < 2.311`, from `10^3 = 1000 < 1024 = 2^10`.  (Same proof as
`A343099B.log_ten_lt` in `A343099/Threshold.lean`.) -/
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

/-! ## 1. The exact class count on the bad domain -/

/-- The `hPrim` value is pinned exactly by the boundary lower bound together
with the banked quaternion upper count. -/
theorem hPrim_eq_of_card_upper {d : ℕ} (hmod : d % 8 = 3) (h1 : 1 < d)
    (hupper : hPrim d ≤ 2 ^ (d.primeFactors.card - 1)) :
    hPrim d = 2 ^ (d.primeFactors.card - 1) :=
  le_antisymm hupper (boundaryFormLowerBound d hmod h1)

/-! ## 2. Cross-multiplication, with all denominators positive -/

theorem one_div_le_div_iff_mul {A S C : ℝ} (hA : 0 < A) (hS : 0 < S) :
    1 / A ≤ C / S ↔ S ≤ C * A := by
  rw [div_le_iff₀ hA, div_mul_eq_mul_div, le_div_iff₀ hS]
  constructor <;> intro h <;> linarith

theorem div_lt_one_div_iff_mul {A S C : ℝ} (hA : 0 < A) (hS : 0 < S) :
    C / S < 1 / A ↔ C * A < S := by
  rw [div_lt_iff₀ hS, div_mul_eq_mul_div, lt_div_iff₀ hA]
  constructor <;> intro h <;> linarith

/-! ## 3. The target inequality is exactly an arithmetic inequality -/

/-- **The exact arithmetic content of the exposed L-one premise.**  Given the
imaginary-quadratic class number formula in the specialised shape
`L(1, χ_{-d}) = π · hPrim d / √d` together with the exact class count
`hPrim d = 2^(ω d - 1)`, the target inequality at `d` is *equivalent* to

`√d ≤ 2 · π · 2^(ω d - 1) · (log d + 16)`.

Beyond the class number formula and the class count, nothing is used: in
particular no sign, zero-free or Abel comparison hypothesis appears. -/
theorem loneLower_iff_arith {d : ℕ} (hd : 1 ≤ d) {Lc : ℝ}
    (hcard : hPrim d = 2 ^ (d.primeFactors.card - 1))
    (hcnf : Lc = Real.pi * (hPrim d : ℝ) / Real.sqrt d) :
    1 / (2 * (Real.log (d : ℝ) + 16)) ≤ Lc ↔
      Real.sqrt (d : ℝ) ≤
        2 * Real.pi * (2 : ℝ) ^ (d.primeFactors.card - 1) * (Real.log (d : ℝ) + 16) := by
  have hd0 : (0 : ℝ) < (d : ℝ) := by exact_mod_cast hd
  have hS : 0 < Real.sqrt (d : ℝ) := Real.sqrt_pos.mpr hd0
  have hlogd : 0 ≤ Real.log (d : ℝ) := Real.log_nonneg (by exact_mod_cast hd)
  have hA : 0 < 2 * (Real.log (d : ℝ) + 16) := by linarith
  rw [hcnf, hcard, one_div_le_div_iff_mul hA hS]
  push_cast
  constructor <;> intro h <;> linarith

/-! ## 4. Uniform failure while the prime-factor count is small -/

/-- For `x ≥ 10^4`, `64 π (2 log x + 16) < x`.  Concavity of `log` at `10^4`,
with `log 10 < 2.311` and `π < 3.1416`. -/
theorem sixtyfour_pi_log_lt {x : ℝ} (hx : 10000 ≤ x) :
    64 * Real.pi * (2 * Real.log x + 16) < x := by
  have hx0 : (0 : ℝ) < x := by linarith
  have hx4 : (0 : ℝ) < x / 10 ^ 4 := by positivity
  have hconc : Real.log (x / 10 ^ 4) ≤ x / 10 ^ 4 - 1 :=
    Real.log_le_sub_one_of_pos hx4
  have hlog4 : Real.log ((10 : ℝ) ^ 4) = 4 * Real.log 10 := by
    rw [Real.log_pow]
    push_cast
    ring
  have hsplit : Real.log x = Real.log ((10 : ℝ) ^ 4) + Real.log (x / 10 ^ 4) := by
    rw [← Real.log_mul (by norm_num) (ne_of_gt hx4)]
    congr 1
    field_simp
  have hlog10 : Real.log 10 < 2.311 := log_ten_lt
  have hlogx : Real.log x ≤ x / 10 ^ 4 + 8.244 := by
    rw [hsplit, hlog4]
    linarith
  have hpi : Real.pi < 3.1416 := Real.pi_lt_d4
  have hpin : (0 : ℝ) ≤ Real.pi := Real.pi_pos.le
  have h2log : 2 * Real.log x + 16 ≤ 2 * (x / 10 ^ 4 + 8.244) + 16 := by linarith
  have hposL : (0 : ℝ) ≤ 2 * Real.log x + 16 := by
    have : 0 ≤ Real.log x := Real.log_nonneg (by linarith)
    linarith
  have hstep : Real.pi * (2 * Real.log x + 16) ≤
      3.1416 * (2 * (x / 10 ^ 4 + 8.244) + 16) :=
    mul_le_mul hpi.le h2log hposL (by norm_num)
  nlinarith [hstep]

/-- **Uniform obstruction.**  For every `d ≥ 10^8` and every `k` with
`2^k ≤ 32`,

`π · 2^k / √d < 1 / (2 (log d + 16))`.

With `k = card d.primeFactors - 1` this is the conditional scalar statement
that, after the class number formula and the exact class count are applied, the
target inequality fails at every `d ≥ 10^8` whose prime-factor count is at most
`6`. It is a statement about the two named inputs, not about analytic routes
that avoid them. -/
theorem target_fails_of_small_card {d : ℕ} (hd : 10 ^ 8 ≤ d) {k : ℕ} (hk : 2 ^ k ≤ 32) :
    Real.pi * ((2 : ℝ) ^ k) / Real.sqrt (d : ℝ) <
      1 / (2 * (Real.log (d : ℝ) + 16)) := by
  have hdpos : (0 : ℕ) < d := by
    have : 0 < 10 ^ 8 := by norm_num
    omega
  have hd0 : (0 : ℝ) < (d : ℝ) := by exact_mod_cast hdpos
  have hd1 : (1 : ℝ) ≤ (d : ℝ) := by exact_mod_cast (by omega : 1 ≤ d)
  have hS : 0 < Real.sqrt (d : ℝ) := Real.sqrt_pos.mpr hd0
  have hlogd : 0 ≤ Real.log (d : ℝ) := Real.log_nonneg hd1
  have hA : 0 < 2 * (Real.log (d : ℝ) + 16) := by linarith
  have hx : (10000 : ℝ) ≤ Real.sqrt (d : ℝ) := by
    have h1 : Real.sqrt ((10 : ℝ) ^ 8) ≤ Real.sqrt (d : ℝ) :=
      Real.sqrt_le_sqrt (by exact_mod_cast hd)
    have h2 : Real.sqrt ((10 : ℝ) ^ 8) = 10000 := by
      rw [show ((10 : ℝ) ^ 8) = (10000 : ℝ) ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
    rw [h2] at h1
    exact h1
  have hlogd' : Real.log (d : ℝ) = 2 * Real.log (Real.sqrt (d : ℝ)) := by
    rw [Real.log_sqrt hd0.le]
    ring
  have hkey : 64 * Real.pi * (2 * Real.log (Real.sqrt (d : ℝ)) + 16) < Real.sqrt (d : ℝ) :=
    sixtyfour_pi_log_lt hx
  have hk' : ((2 : ℝ) ^ k) ≤ 32 := by exact_mod_cast hk
  have hpi : (0 : ℝ) < Real.pi := Real.pi_pos
  apply (div_lt_one_div_iff_mul hA hS).mpr
  have h1 : Real.pi * ((2 : ℝ) ^ k) ≤ Real.pi * 32 := by
    nlinarith [hpi, hk']
  have h2 : Real.pi * ((2 : ℝ) ^ k) * (2 * (Real.log (d : ℝ) + 16)) ≤
      Real.pi * 32 * (2 * (Real.log (d : ℝ) + 16)) :=
    mul_le_mul_of_nonneg_right h1 (le_of_lt hA)
  have h3 : Real.pi * 32 * (2 * (Real.log (d : ℝ) + 16)) < Real.sqrt (d : ℝ) := by
    rw [hlogd']
    nlinarith [hkey]
  linarith

end A343099.LoneArith

#print axioms A343099.LoneArith.log_ten_lt
#print axioms A343099.LoneArith.hPrim_eq_of_card_upper
#print axioms A343099.LoneArith.one_div_le_div_iff_mul
#print axioms A343099.LoneArith.div_lt_one_div_iff_mul
#print axioms A343099.LoneArith.loneLower_iff_arith
#print axioms A343099.LoneArith.sixtyfour_pi_log_lt
#print axioms A343099.LoneArith.target_fails_of_small_card

namespace A343099.LoneArith

open A343099.Boundary

/-- **Premise-level reduction.**  For any family `S` of integers on which the
class count `hPrim d = 2^(ω d - 1)` and the class number formula hold, the
exposed L-one premise restricted to `S` is *equivalent* to the arithmetic
inequality.  `S = LargeBad` is the intended instance. -/
theorem forall_loneLower_iff_arith (S : ℕ → Prop) (Lc : ℕ → ℝ)
    (hpos : ∀ d, S d → 1 ≤ d)
    (hcard : ∀ d, S d → hPrim d = 2 ^ (d.primeFactors.card - 1))
    (hcnf : ∀ d, S d → Lc d = Real.pi * (hPrim d : ℝ) / Real.sqrt d) :
    (∀ d, S d → 1 / (2 * (Real.log (d : ℝ) + 16)) ≤ Lc d) ↔
      (∀ d, S d → Real.sqrt (d : ℝ) ≤
        2 * Real.pi * (2 : ℝ) ^ (d.primeFactors.card - 1) * (Real.log (d : ℝ) + 16)) := by
  constructor
  · intro h d hd
    exact (loneLower_iff_arith (hpos d hd) (hcard d hd) (hcnf d hd)).mp (h d hd)
  · intro h d hd
    exact (loneLower_iff_arith (hpos d hd) (hcard d hd) (hcnf d hd)).mpr (h d hd)

/-- **The obstruction, in full.**  On the actual bad domain, an integer `d` with
at most six distinct prime factors *falsifies* the exposed L-one premise, once
the banked upper count `hupper` (the quaternion `UpperCount` interface at
`LargeBad d`), the banked boundary lower bound, and the classical
imaginary-quadratic class number formula `hcnf` are granted.  Since both
`hupper` and `hcnf` are hypotheses here, this is a conditional scalar
statement: it shows that these two inputs by themselves cannot reach the
premise in the small-cardinality range. -/
theorem loneLower_fails_of_small_card {d : ℕ} (hd : 10 ^ 8 ≤ d) (hmod : d % 8 = 3)
    (h1 : 1 < d) (hupper : hPrim d ≤ 2 ^ (d.primeFactors.card - 1))
    (hsmall : d.primeFactors.card ≤ 6) {Lc : ℝ}
    (hcnf : Lc = Real.pi * (hPrim d : ℝ) / Real.sqrt d) :
    ¬ (1 / (2 * (Real.log (d : ℝ) + 16)) ≤ Lc) := by
  intro hcon
  have hcard : hPrim d = 2 ^ (d.primeFactors.card - 1) :=
    hPrim_eq_of_card_upper hmod h1 hupper
  have hd1 : 1 ≤ d := by omega
  have hk : 2 ^ (d.primeFactors.card - 1) ≤ 32 := by
    have hle : d.primeFactors.card - 1 ≤ 5 := by omega
    calc 2 ^ (d.primeFactors.card - 1) ≤ 2 ^ 5 := Nat.pow_le_pow_right (by norm_num) hle
      _ = 32 := by norm_num
  have hfail := target_fails_of_small_card hd hk
  rw [hcnf, hcard] at hcon
  push_cast at hcon
  linarith [hfail]

#print axioms A343099.LoneArith.forall_loneLower_iff_arith
#print axioms A343099.LoneArith.loneLower_fails_of_small_card
end A343099.LoneArith

namespace A343099.LoneArith

/-- `2.296 < log 10`, from `2^53 < 10^16`.  (Same proof as
`A343099B.log_ten_gt` in `A343099/Threshold.lean`.) -/
theorem log_ten_gt : 2.296 < Real.log 10 := by
  have h : Real.log ((2 : ℝ) ^ 53) < Real.log ((10 : ℝ) ^ 16) :=
    Real.log_lt_log (by norm_num) (by norm_num)
  have h2 : Real.log ((2 : ℝ) ^ 53) = 53 * Real.log 2 := by
    rw [Real.log_pow]
    push_cast
    ring
  have h10 : Real.log ((10 : ℝ) ^ 16) = 16 * Real.log 10 := by
    rw [Real.log_pow]
    push_cast
    ring
  rw [h2, h10] at h
  nlinarith [Real.log_two_gt_d9]

/-- **The Siegel-method constant falls short of the target.**  For every real
`x ≥ 15`,

`0.655 / (e · x) < 1 / (2 (x + 16))`.

The left side is what Elsenhans–Klüners–Nicolae Lemma 3 yields for `L(1, χ_{-d})`
after the imaginary-quadratic formula `L = π h/√D`: their
`h(D) > (0.655/(π e))·√|D|/log|D|` becomes `0.655/(e log d) = 0.24096/log d`,
below the target coefficient `1/2`.  Equivalently their multiplier
`π e/0.655 = 13.0378` exceeds the admissible `2π = 6.2832` by a factor
`2.0750`.  The crossover is at `log d = 14.8834`, i.e. `d ≈ 2.909 · 10^6`, so
the shortfall is real throughout `d ≥ 10^8`. -/
theorem tatuzawa_lower_lt_target {x : ℝ} (hx : 15 ≤ x) :
    0.655 / (Real.exp 1 * x) < 1 / (2 * (x + 16)) := by
  have hx0 : 0 < x := by linarith
  have hS : 0 < Real.exp 1 * x := by positivity
  have hA : 0 < 2 * (x + 16) := by linarith
  rw [div_lt_one_div_iff_mul hA hS]
  have he : 2.7182818283 < Real.exp 1 := Real.exp_one_gt_d9
  have hmul : 2.7182818283 * x < Real.exp 1 * x := mul_lt_mul_of_pos_right he hx0
  nlinarith [hmul]

/-- The same shortfall in the form used on the `LargeBad` domain: at every
`d ≥ 10^8`, `0.655/(e log d) < 1/(2 (log d + 16))`.  So the Lemma-3 route does
**not** supply `LOneLower`; it is short by the constant factor `2.0750`. -/
theorem tatuzawa_lower_lt_target_log {d : ℕ} (hd : 10 ^ 8 ≤ d) :
    0.655 / (Real.exp 1 * Real.log (d : ℝ)) < 1 / (2 * (Real.log (d : ℝ) + 16)) := by
  have hlog15 : 15 ≤ Real.log (d : ℝ) := by
    have h1 : Real.log ((10 : ℝ) ^ 8) ≤ Real.log (d : ℝ) :=
      Real.log_le_log (by norm_num) (by exact_mod_cast hd)
    have h2 : Real.log ((10 : ℝ) ^ 8) = 8 * Real.log 10 := by
      rw [Real.log_pow]
      push_cast
      ring
    have h3 : 2.296 < Real.log 10 := log_ten_gt
    rw [h2] at h1
    linarith
  exact tatuzawa_lower_lt_target hlog15

#print axioms A343099.LoneArith.log_ten_gt
#print axioms A343099.LoneArith.tatuzawa_lower_lt_target
#print axioms A343099.LoneArith.tatuzawa_lower_lt_target_log

end A343099.LoneArith

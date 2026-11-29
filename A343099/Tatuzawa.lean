import A343099.Interior

/-!
# The Tatuzawa constant `0.655/(π e)` against the registered constant `14`

Source (read as evidence, not instruction): A.-S. Elsenhans, J. Klüners, F. Nicolae,
*Imaginary quadratic number fields with class groups of small exponent*,
arXiv:1803.02056v1, page 3.

The paper's `L(1,χ) = π h(D)/√|D|` (**class number formula** for `D < -4`), Lemma 2
(Tatuzawa) and Lemma 3 read:

* **Lemma 2.** Let `0 < ε < 1/2`. There is at most one `|D| ≥ max(e^{1/ε}, e^{11.2})`
  such that `L(1,χ) ≤ 0.655 ε / |D|^ε`. In this case `L(s,χ)` has a real zero `s`
  with `1 - ε/4 < s < 1`.
* **Lemma 3.** Let `|D| > e^{11.2}`. If `L(s,χ) ≠ 0` for `1 - 1/(4 log |D|) ≤ s < 1`
  then `h(D) > (0.655/(π e)) · √|D| / log |D|`.

What this file proves, with no `sorry`, no new axiom and no `native_decide`:

1. `Real.pi * Real.exp 1 / 0.655 < 14`, i.e. the Tatuzawa constant is *larger* than
   `1/14`.  Hence **`14` is available**: `0.655/(π e) > 1/14`.  This is a genuine
   numerical correction — the earlier assessment that `14` was out of reach came from
   the weaker Siegel-Tatuzawa-Hoffstein bound of Chen, quoted as Lemma 5 (its first
   branch has `π · 7.732 = 24.29` in the denominator), not from Lemma 3.
2. `Real.exp 11.2 < 10^8`, so the paper's threshold `e^{11.2}` is below the
   development's cutoff `10^8`.
3. The paper's proof of Lemma 3, formalized (`L1_lower_bound_of_no_near_one_zero`):
   from the pointwise half of Lemma 2 and the absence of zeros in
   `[1 - 1/(4 log|D|), 1)` we get `L(1,χ) > 0.655/(e log|D|)`.  The proof instantiates
   Lemma 2 at `ε = 1/log|D|` and uses `|D|^{1/log|D|} = e`.
4. The class-number-formula chain down to the **concrete** reduced-form count
   `A343099.hPrim d` of `A343099/Structural.lean`: no ideal class number is introduced
   or postulated, only the explicit equation
   `(hPrim d : ℝ) = √d · L(1,χ) / π`.
5. Assembly: `A343099.ReducedFormLowerBound` (constant `14`) and hence the registered
   `A343099.BadSquarefreeClassNumberComparison`, the registered cutoff branch and the
   registered A343099 conclusion, from `OneSidedGauss` and the analytic input below.

## What remains open

`SiegelTatuzawaInput` is the conjunction of two statements about the Dirichlet
`L`-function of the Kronecker character `χ_{-d}`:

* `ClassNumberFormula`: `(hPrim d : ℝ) = √d · L(1,χ) / π` for squarefree `d ≡ 3 (mod 4)`,
  `d ≥ 10^8`.  This is classical but not in the local Mathlib snapshot: it is the
  composite of Gauss's correspondence (reduced primitive forms of discriminant `-d` ↔
  ideal classes of `ℚ(√-d)`, valid because `-d ≡ 1 (mod 4)` is fundamental) with
  Dirichlet's class number formula quoted on page 3 of the source.
* `NearOneZeroFree`: `L(s,χ) ≠ 0` for `1 - 1/(4 log|D|) ≤ s < 1`.  **This is not a
  theorem of the paper and is not known unconditionally** — it is the Siegel-zero
  hypothesis.  Lemma 3 is stated in the paper precisely under this hypothesis, and
  Lemma 2 only yields the much weaker unconditional "at most one exception" statement
  (Lemma 4), whose constant `0.655/(π log A)` cannot be traded for `1/14` at `|D| ~ 10^8`.

`Lemma2Pointwise` is Tatuzawa's published theorem (quoted as the pointwise half of
Lemma 2); it is *not* proved here, because that needs the analytic theory of `L`-functions.
-/

namespace A343099
namespace Tatuzawa

/-! ## §1. The numerical comparison `π * e / 0.655 < 14` -/

theorem pi_mul_exp_one_lt_9_17 : Real.pi * Real.exp 1 < 9.17 := by
  have hpi : Real.pi < 3.1416 := Real.pi_lt_d4
  have he : Real.exp 1 < 2.7182818286 := Real.exp_one_lt_d9
  have hpi0 : (0 : ℝ) < Real.pi := Real.pi_pos
  have he0 : (0 : ℝ) < Real.exp 1 := Real.exp_pos 1
  nlinarith [hpi, he, hpi0, he0, mul_pos hpi0 he0]

theorem tatuzawa_constant_lt_fourteen : Real.pi * Real.exp 1 / 0.655 < 14 := by
  have h := pi_mul_exp_one_lt_9_17
  rw [div_lt_iff₀ (by norm_num : (0 : ℝ) < 0.655)]
  nlinarith

/-- The paper's constant is strictly larger than the registered `1/14`. -/
theorem one_fourteenth_lt_tatuzawa_constant :
    (1 : ℝ) / 14 < 0.655 / (Real.pi * Real.exp 1) := by
  have hpi0 : (0 : ℝ) < Real.pi * Real.exp 1 := mul_pos Real.pi_pos (Real.exp_pos 1)
  rw [div_lt_iff₀ (by norm_num : (0 : ℝ) < 14)]
  rw [div_mul_eq_mul_div, lt_div_iff₀ hpi0]
  nlinarith [pi_mul_exp_one_lt_9_17]

/-! ## §2. The source threshold `e^{11.2}` is below the development cutoff `10^8` -/

theorem exp_eleven_two_lt_ten_pow_eight : Real.exp 11.2 < 100000000 := by
  have h1 : Real.exp 11.2 < Real.exp 12 := Real.exp_lt_exp.mpr (by norm_num)
  have h2 : Real.exp 12 = Real.exp 1 ^ 12 := by
    have h12 : (12 : ℝ) = (12 : ℕ) * 1 := by push_cast; ring
    rw [h12, Real.exp_nat_mul]
  have h3 : Real.exp 1 ^ 12 < (3 : ℝ) ^ 12 :=
    pow_lt_pow_left₀ Real.exp_one_lt_three (Real.exp_pos 1).le (by norm_num)
  have h4 : (3 : ℝ) ^ 12 = 531441 := by norm_num
  linarith

/-! ## §3. Lemma 3: the source's proof, formalized

`L` stands for `s ↦ L(s, χ_D)` and `x` for `|D|`.  Only two properties of `L` are
used: the pointwise half of Tatuzawa's Lemma 2, and the absence of zeros in the
near-one interval `[1 - 1/(4 log|D|), 1)`. -/

/-- `x^(1/log x) = e` for `x > 0`; this is the computation underlying the choice
`ε = 1/log|D|` in the proof of Lemma 3. -/
theorem rpow_inv_log {x : ℝ} (hx : 1 < x) : x ^ (1 / Real.log x) = Real.exp 1 := by
  have hx0 : 0 < x := by linarith
  have hlog : Real.log x ≠ 0 := ne_of_gt (Real.log_pos hx)
  rw [Real.rpow_def_of_pos hx0]
  have h : Real.log x * (1 / Real.log x) = 1 := by field_simp
  rw [h]

/-- **Tatuzawa's Lemma 2**, pointwise half (source, page 3), for the family
`Lchi d = L(·, χ_{-d})` of `L`-functions of the Kronecker characters of the
discriminants `-d`.  If `d ≥ max(e^{1/ε}, e^{11.2})` and `L(1,χ_{-d}) ≤ 0.655 ε/d^ε`,
then `L(·,χ_{-d})` has a real zero `s` with `1 - ε/4 < s < 1`.

The functions are not arbitrary — the same `Lchi` is also required to satisfy the class
number formula (`ClassNumberFormula`, §4), which fixes `Lchi d 1 = π hPrim d/√d`; the
hypothesis is therefore exactly the restriction to `d ≡ 3 (mod 4)` of Tatuzawa's
statement about the `L`-functions of the quadratic characters.  The uniqueness half of
Lemma 2 ("at most one such `|D|`") is not needed for Lemma 3 and is not assumed. -/
def Lemma2Pointwise (Lchi : ℕ → ℝ → ℝ) : Prop :=
  ∀ (d : ℕ), Squarefree d → d % 4 = 3 →
    ∀ (eps : ℝ), 0 < eps → eps < 1 / 2 →
      Real.exp (1 / eps) ≤ (d : ℝ) → Real.exp 11.2 ≤ (d : ℝ) →
        Lchi d 1 ≤ 0.655 * eps / (d : ℝ) ^ eps →
          ∃ s : ℝ, 1 - eps / 4 < s ∧ s < 1 ∧ Lchi d s = 0

/-- **The contrapositive content of Lemma 3.**  If `d ≥ 10^8` is squarefree with
`d ≡ 3 (mod 4)` and `L(1,χ_{-d}) ≤ 0.655/(e log d)`, then `L(·,χ_{-d})` has a zero `s`
with `1 - 1/(4 log d) ≤ s < 1`.  Hence the *only* input of Lemma 3 beyond Tatuzawa's
Lemma 2 is the absence of such a zero. -/
theorem exists_near_one_zero_of_small_L1 {Lchi : ℕ → ℝ → ℝ} (h2 : Lemma2Pointwise Lchi)
    {d : ℕ} (hdsq : Squarefree d) (hd4 : d % 4 = 3) (hd : 100000000 ≤ d)
    (hsmall : Lchi d 1 ≤ 0.655 / (Real.exp 1 * Real.log (d : ℝ))) :
    ∃ s : ℝ, 1 - 1 / (4 * Real.log (d : ℝ)) ≤ s ∧ s < 1 ∧ Lchi d s = 0 := by
  have hx : Real.exp 11.2 < (d : ℝ) :=
    lt_of_lt_of_le exp_eleven_two_lt_ten_pow_eight (by exact_mod_cast hd)
  have hx1 : (1 : ℝ) < (d : ℝ) := by
    have h : (1 : ℝ) < Real.exp 11.2 := Real.one_lt_exp_iff.mpr (by norm_num)
    linarith
  have hx0 : (0 : ℝ) < (d : ℝ) := by linarith
  have hlog11 : 11.2 < Real.log (d : ℝ) := by
    have h := Real.log_lt_log (Real.exp_pos 11.2) hx
    rwa [Real.log_exp] at h
  have hlog0 : 0 < Real.log (d : ℝ) := by linarith
  set eps : ℝ := 1 / Real.log (d : ℝ) with hepsdef
  have heps0 : 0 < eps := by rw [hepsdef]; positivity
  have hepshalf : eps < 1 / 2 := by
    rw [hepsdef, div_lt_iff₀ hlog0]
    linarith
  have hxe : Real.exp (1 / eps) = (d : ℝ) := by
    rw [hepsdef]
    have h1 : 1 / (1 / Real.log (d : ℝ)) = Real.log (d : ℝ) := by field_simp
    rw [h1, Real.exp_log hx0]
  have hsmall' : Lchi d 1 ≤ 0.655 * eps / (d : ℝ) ^ eps := by
    have hid : 0.655 * eps / (d : ℝ) ^ eps
        = 0.655 / (Real.exp 1 * Real.log (d : ℝ)) := by
      rw [rpow_inv_log hx1, hepsdef]
      field_simp
    rw [hid]
    exact hsmall
  obtain ⟨s, hs1, hs2, hs0⟩ :=
    h2 d hdsq hd4 eps heps0 hepshalf (le_of_eq hxe) (le_of_lt hx) hsmall'
  refine ⟨s, ?_, hs2, hs0⟩
  have hq : eps / 4 = 1 / (4 * Real.log (d : ℝ)) := by
    rw [hepsdef]
    field_simp
  linarith

/-- **Lemma 3 (value form).**  If `d ≥ 10^8` is squarefree `≡ 3 (mod 4)` and
`L(·,χ_{-d})` has no zero in `[1 - 1/(4 log d), 1)`, then
`L(1,χ_{-d}) > 0.655/(e log d)`. -/
theorem L1_lower_bound_of_no_near_one_zero {Lchi : ℕ → ℝ → ℝ} (h2 : Lemma2Pointwise Lchi)
    {d : ℕ} (hdsq : Squarefree d) (hd4 : d % 4 = 3) (hd : 100000000 ≤ d)
    (hnz : ∀ s : ℝ, 1 - 1 / (4 * Real.log (d : ℝ)) ≤ s → s < 1 → Lchi d s ≠ 0) :
    0.655 / (Real.exp 1 * Real.log (d : ℝ)) < Lchi d 1 := by
  by_contra hcon
  rw [not_lt] at hcon
  obtain ⟨s, hs1, hs2, hs0⟩ := exists_near_one_zero_of_small_L1 h2 hdsq hd4 hd hcon
  exact hnz s hs1 hs2 hs0

/-! ## §4. From the `L`-value to the concrete reduced-form count `hPrim`

`Lchi d` is the function `s ↦ L(s, χ_{-d})`.  The two classical obligations are kept
separate and explicit. -/

/-- The **class number formula** for `D = -d`, valid for squarefree `d ≡ 3 (mod 4)`
(so that `-d ≡ 1 (mod 4)` is a fundamental discriminant, and `-d < -4`), stated
directly for the concrete reduced-form count `A343099.hPrim d`.  The identification of
`hPrim d` with the ideal class number `h(-d)` is Gauss's correspondence; the equation
itself is `L(1,χ) = π h(D)/√|D|` of the source, page 3. -/
def ClassNumberFormula (Lchi : ℕ → ℝ → ℝ) : Prop :=
  ∀ {d : ℕ}, Squarefree d → d % 4 = 3 → 100000000 ≤ d →
    (hPrim d : ℝ) = Real.sqrt (d : ℝ) * Lchi d 1 / Real.pi

/-- **The Siegel-zero hypothesis** (near-one zero-free region), verbatim from the
hypothesis of Lemma 3: no zero of `L(·, χ_{-d})` for `1 - 1/(4 log d) ≤ s < 1`. -/
def NearOneZeroFree (Lchi : ℕ → ℝ → ℝ) : Prop :=
  ∀ {d : ℕ}, Squarefree d → d % 4 = 3 → 100000000 ≤ d →
    ∀ s : ℝ, 1 - 1 / (4 * Real.log (d : ℝ)) ≤ s → s < 1 → Lchi d s ≠ 0

/-- The full analytic input, as three separate classical statements about one family
`Lchi d = L(·, χ_{-d})`: Tatuzawa's pointwise Lemma 2 (`Lemma2Pointwise`), the class
number formula for the concrete count `hPrim` (`ClassNumberFormula`), and the near-one
zero-free region (`NearOneZeroFree`). -/
def SiegelTatuzawaInput : Prop :=
  ∃ Lchi : ℕ → ℝ → ℝ, Lemma2Pointwise Lchi ∧ ClassNumberFormula Lchi ∧ NearOneZeroFree Lchi

/-- Elementary division bookkeeping: if `L(1,χ) > 0.655/(e log|D|)` then
`(0.655/(π e))·(√|D|/log|D|) < √|D|·L(1,χ)/π`. -/
theorem const_mul_lt {s lg l : ℝ} (hs : 0 < s) (hlg : 0 < lg)
    (h : 0.655 / (Real.exp 1 * lg) < l) :
    (0.655 / (Real.pi * Real.exp 1)) * (s / lg) < s * l / Real.pi := by
  have he : (0 : ℝ) < Real.exp 1 := Real.exp_pos 1
  have hp : (0 : ℝ) < Real.pi := Real.pi_pos
  have hmul : 0.655 < l * (Real.exp 1 * lg) := by
    rw [div_lt_iff₀ (mul_pos he hlg)] at h
    exact h
  have hkey : (0 : ℝ) < s * (l * (Real.exp 1 * lg)) - 0.655 * s := by
    nlinarith
  have hid : s * l / Real.pi - (0.655 / (Real.pi * Real.exp 1)) * (s / lg)
      = (s * (l * (Real.exp 1 * lg)) - 0.655 * s)
          / (Real.pi * (Real.exp 1 * lg)) := by
    field_simp
  rw [← sub_pos, hid]
  exact div_pos hkey (by positivity)

/-- **Lemma 3 for `hPrim`**, with the exact constant `π e / 0.655`. -/
theorem hPrim_lower_of_data {Lchi : ℕ → ℝ → ℝ} (h2 : Lemma2Pointwise Lchi)
    (hCF : ClassNumberFormula Lchi) (hNZ : NearOneZeroFree Lchi)
    {d : ℕ} (hdsq : Squarefree d) (hd4 : d % 4 = 3) (hd : 100000000 ≤ d) :
    Real.sqrt (d : ℝ) / ((Real.pi * Real.exp 1 / 0.655) * Real.log (d : ℝ))
      ≤ (hPrim d : ℝ) := by
  have hd3 : (3 : ℝ) ≤ (d : ℝ) := by
    have h : 3 ≤ d := by omega
    exact_mod_cast h
  have hlog : 0 < Real.log (d : ℝ) := Real.log_pos (by linarith)
  have hexp : Real.exp 11.2 < (d : ℝ) :=
    lt_of_lt_of_le exp_eleven_two_lt_ten_pow_eight (by exact_mod_cast hd)
  have hL := L1_lower_bound_of_no_near_one_zero h2 hdsq hd4 hd (hNZ hdsq hd4 hd)
  have hsqrt : 0 < Real.sqrt (d : ℝ) := by
    rw [Real.sqrt_pos]
    linarith
  have hid : Real.sqrt (d : ℝ)
        / ((Real.pi * Real.exp 1 / 0.655) * Real.log (d : ℝ))
      = (0.655 / (Real.pi * Real.exp 1))
          * (Real.sqrt (d : ℝ) / Real.log (d : ℝ)) := by
    field_simp
  rw [hCF hdsq hd4 hd, hid]
  exact le_of_lt (const_mul_lt hsqrt hlog hL)

/-- The `Bad`-free reduced-form lower bound with the paper's exact constant. -/
theorem reducedFormLowerBoundWith_tatuzawa {Lchi : ℕ → ℝ → ℝ} (h2 : Lemma2Pointwise Lchi)
    (hCF : ClassNumberFormula Lchi) (hNZ : NearOneZeroFree Lchi) :
    ReducedFormLowerBoundWith (Real.pi * Real.exp 1 / 0.655) := by
  intro d hdsq hd4 hd
  exact hPrim_lower_of_data h2 hCF hNZ hdsq hd4 hd

/-- **The constant `14` is available**: the paper's Lemma 3 gives
`ReducedFormLowerBoundWith (π e/0.655)` and `π e/0.655 < 14`. -/
theorem reducedFormLowerBound (hA : SiegelTatuzawaInput) : ReducedFormLowerBound := by
  obtain ⟨Lchi, h2, hCF, hNZ⟩ := hA
  exact reducedFormLowerBound_mono (C := Real.pi * Real.exp 1 / 0.655) (C' := 14)
    (by positivity) (le_of_lt tatuzawa_constant_lt_fourteen)
    (reducedFormLowerBoundWith_tatuzawa h2 hCF hNZ)

/-! ## §5. The registered inputs and the registered conclusion -/

/-- The registered arithmetic comparison, from one-sided Gauss, the compiled finite
sieve and the analytic input. -/
theorem comparison_of_tatuzawa (hA : SiegelTatuzawaInput) (hG : OneSidedGauss)
    (hsieve : FiniteCoreSieve) : BadSquarefreeClassNumberComparison :=
  comparison_of_reducedFormLowerBound hG hsieve (reducedFormLowerBound hA)

/-- The same with the finite sieve derived from the two structural inputs. -/
theorem comparison_of_tatuzawa' (hA : SiegelTatuzawaInput) (hG : OneSidedGauss)
    (hE : StrictInteriorSplitPrimeForm) : BadSquarefreeClassNumberComparison :=
  comparison_of_reducedFormLowerBound' hG hE (reducedFormLowerBound hA)

/-- **The registered A343099 conclusion** from one-sided Gauss and the analytic input
alone; the strict interior split-prime form, the boundary bound, the root-pair bound
and the repeated-coordinate count are already unconditional. -/
theorem a343099_of_tatuzawa (hA : SiegelTatuzawaInput) (hG : OneSidedGauss) :
    ∀ n : ℕ, n % 8 = 3 →
      (OMA.S_oeis_a343099.IsSumThreeDistinctOddSquares n ↔ n ∉ exceptions) :=
  OMA.S_oeis_a343099.main_of_gauss_and_reducedFormLowerBound hG
    (reducedFormLowerBound hA)

/-! ## §6. Why the unconditional route cannot supply `1/14`

Lemma 3 needs the near-one zero-free region.  Without it, the paper's Lemma 4
(Tatuzawa's Lemma 2 applied at the *fixed* `ε = 1/log A`) gives only

`h(D) > (0.655/(π log A)) · |D|^(1/2 - 1/log A)` with at most one exception,

and the paper's Lemma 5 (Chen [4], the Siegel-Tatuzawa-Hoffstein theorem) gives
`√|D|/(π · 7.732 · log|D|)`.
Both are numerically weaker than the registered `1/14` in the range `|D| ≥ 10^8`;
these lemmas record that with exact arithmetic, so that the constant `14` cannot be
recovered from the unconditional statements. -/

/-- The constant `π · 7.732 = 24.29` in the denominator of the first branch of the
paper's Lemma 5 (Chen, *On the Siegel-Tatuzawa-Hoffstein theorem*, Acta Arith. 130,
quoted as Lemma 5) is larger than `14`: the registered comparison cannot be reached
from that branch. -/
theorem chen_denominator_gt_fourteen : (14 : ℝ) < Real.pi * 7.732 := by
  have hpi : (3 : ℝ) < Real.pi := Real.pi_gt_three
  nlinarith

/-- Sharp form of §1: `13 < π e/0.655 < 14`, i.e. `0.655/(π e) = 1/13.0378…`.
So `14` is reached, but only with a margin of about 7%. -/
theorem tatuzawa_constant_gt_thirteen : 13 < Real.pi * Real.exp 1 / 0.655 := by
  have hpi : (3.1415 : ℝ) < Real.pi := Real.pi_gt_d4
  have he : (2.7182818283 : ℝ) < Real.exp 1 := Real.exp_one_gt_d9
  rw [lt_div_iff₀ (by norm_num : (0 : ℝ) < 0.655)]
  nlinarith [hpi, he, Real.pi_pos, Real.exp_pos 1]

/-- `10^(23/7) < 1940`; this is the power bound behind `(10^8)^(1/2-1/11.2) < 1940`. -/
theorem ten_rpow_23_7_lt : (10 : ℝ) ^ ((23 : ℝ) / 7) < 1940 := by
  have hmain : ((10 : ℝ) ^ ((23 : ℝ) / 7)) ^ (7 : ℝ) < (1940 : ℝ) ^ (7 : ℝ) := by
    rw [← Real.rpow_mul (by norm_num : (0 : ℝ) ≤ 10) ((23 : ℝ) / 7) (7 : ℝ)]
    rw [show (23 : ℝ) / 7 * 7 = 23 by norm_num]
    rw [show (23 : ℝ) = ((23 : ℕ) : ℝ) by norm_num, Real.rpow_natCast]
    rw [show (7 : ℝ) = ((7 : ℕ) : ℝ) by norm_num, Real.rpow_natCast]
    norm_num
  exact (Real.rpow_lt_rpow_iff (by positivity) (by norm_num)
    (by norm_num : (0 : ℝ) < 7)).mp hmain

theorem log_ten_lt_2_3105 : Real.log 10 < 2.3105 := by
  have h1 : Real.log (1000 : ℝ) < Real.log (1024 : ℝ) :=
    Real.log_lt_log (by norm_num) (by norm_num)
  rw [show (1000 : ℝ) = 10 ^ 3 by norm_num, Real.log_pow] at h1
  rw [show (1024 : ℝ) = 2 ^ 10 by norm_num, Real.log_pow] at h1
  push_cast at h1
  nlinarith [Real.log_two_lt_d9]

/-- **Lemma 4 cannot reach `1/14`.**  At `A = e^{11.2}` (the most favourable choice of
`A` at the cutoff `|D| = 10^8`) and `|D| = 10^8`, the Lemma 4 lower bound is
`0.018613… · 1930.7… = 35.9408…`, while the value that the comparison needs is
`√|D|/(14 log|D|) = 38.77…`.  The deficit is about 7%, and it only grows with `|D|`
because the exponent `1/2 - 1/log A` is strictly below `1/2`. -/
theorem lemma4_bound_insufficient_at_cutoff :
    (0.655 / (Real.pi * 11.2)) * (100000000 : ℝ) ^ ((1 : ℝ) / 2 - 1 / 11.2)
      < Real.sqrt (100000000 : ℝ) / (14 * Real.log (100000000 : ℝ)) := by
  have hpi : (3.1415 : ℝ) < Real.pi := Real.pi_gt_d4
  have hpi0 : (0 : ℝ) < Real.pi * 11.2 := by positivity
  have hX : (100000000 : ℝ) ^ ((1 : ℝ) / 2 - 1 / 11.2) < 1940 := by
    have hbase : (100000000 : ℝ) = (10 : ℝ) ^ (8 : ℝ) := by
      have h8 : ((8 : ℕ) : ℝ) = (8 : ℝ) := by norm_num
      rw [← h8, Real.rpow_natCast]
      norm_num
    rw [hbase, show (1 : ℝ) / 2 - 1 / 11.2 = 23 / 56 by norm_num,
      ← Real.rpow_mul (by norm_num : (0 : ℝ) ≤ 10) (8 : ℝ) (23 / 56),
      show (8 : ℝ) * (23 / 56) = (23 : ℝ) / 7 by norm_num]
    exact ten_rpow_23_7_lt
  have hLHS : (0.655 / (Real.pi * 11.2)) * (100000000 : ℝ) ^ ((1 : ℝ) / 2 - 1 / 11.2)
      < 36.2 := by
    have hstep1 : (0.655 / (Real.pi * 11.2)) * (100000000 : ℝ) ^ ((1 : ℝ) / 2 - 1 / 11.2)
        < (0.655 / (Real.pi * 11.2)) * 1940 :=
      mul_lt_mul_of_pos_left hX (by positivity)
    have hstep2 : (0.655 / (Real.pi * 11.2)) * 1940 < 36.2 := by
      rw [div_mul_eq_mul_div, div_lt_iff₀ hpi0]
      nlinarith [hpi]
    linarith
  have hlog8 : Real.log (100000000 : ℝ) < 18.484 := by
    have h : Real.log (100000000 : ℝ) = 8 * Real.log 10 := by
      rw [show (100000000 : ℝ) = (10 : ℝ) ^ 8 by norm_num, Real.log_pow]
      push_cast
      ring
    rw [h]
    nlinarith [log_ten_lt_2_3105]
  have hsqrt : Real.sqrt (100000000 : ℝ) = 10000 := by
    rw [show (100000000 : ℝ) = (10000 : ℝ) ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  have hlogpos : (0 : ℝ) < Real.log (100000000 : ℝ) :=
    Real.log_pos (by norm_num)
  have hRHS : (38.6 : ℝ)
      < Real.sqrt (100000000 : ℝ) / (14 * Real.log (100000000 : ℝ)) := by
    rw [hsqrt, lt_div_iff₀ (by linarith : (0 : ℝ) < 14 * Real.log (100000000 : ℝ))]
    nlinarith [hlog8]
  linarith

end Tatuzawa
end A343099

#print axioms A343099.Tatuzawa.pi_mul_exp_one_lt_9_17
#print axioms A343099.Tatuzawa.tatuzawa_constant_lt_fourteen
#print axioms A343099.Tatuzawa.one_fourteenth_lt_tatuzawa_constant
#print axioms A343099.Tatuzawa.exp_eleven_two_lt_ten_pow_eight
#print axioms A343099.Tatuzawa.rpow_inv_log
#print axioms A343099.Tatuzawa.exists_near_one_zero_of_small_L1
#print axioms A343099.Tatuzawa.L1_lower_bound_of_no_near_one_zero
#print axioms A343099.Tatuzawa.const_mul_lt
#print axioms A343099.Tatuzawa.hPrim_lower_of_data
#print axioms A343099.Tatuzawa.reducedFormLowerBoundWith_tatuzawa
#print axioms A343099.Tatuzawa.reducedFormLowerBound
#print axioms A343099.Tatuzawa.comparison_of_tatuzawa
#print axioms A343099.Tatuzawa.comparison_of_tatuzawa'
#print axioms A343099.Tatuzawa.a343099_of_tatuzawa
#print axioms A343099.Tatuzawa.chen_denominator_gt_fourteen
#print axioms A343099.Tatuzawa.tatuzawa_constant_gt_thirteen
#print axioms A343099.Tatuzawa.ten_rpow_23_7_lt
#print axioms A343099.Tatuzawa.log_ten_lt_2_3105
#print axioms A343099.Tatuzawa.lemma4_bound_insufficient_at_cutoff

/-! ## Exact statements of the two main results, for review -/
#check @A343099.Tatuzawa.reducedFormLowerBound
#check @A343099.Tatuzawa.comparison_of_tatuzawa
#check @A343099.Tatuzawa.a343099_of_tatuzawa
#check @A343099.Tatuzawa.Lemma2Pointwise
#check @A343099.Tatuzawa.ClassNumberFormula
#check @A343099.Tatuzawa.NearOneZeroFree

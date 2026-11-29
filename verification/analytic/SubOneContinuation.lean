/-
# The sub-one continuation of the native real-Abel value `Lreal`

`verification/analytic/LFunctionBridge.lean` identifies

`Lreal d s = (LFunction (complexCharacter d) (s:ℂ)).re`

for `s ≥ 1` (absolute convergence above `1`, continuity at `1`).  It explicitly leaves
the range `0 < s < 1` open.  This file closes that gap.

The native value is the Abel integral

`Lreal d s = s * ∫_{1}^{∞} (∑_{n ≤ ⌊t⌋} χ_d(n)) t^{-s-1} dt`

(an absolutely convergent integral for every `Re s > 0`, because the partial sums are
bounded by `d/2`).  We complexify the integrand,

`abelC d s = s * ∫_{1}^{∞} (∑_{n ≤ ⌊t⌋} χ_d(n)) exp(-(s+1) log t) dt`,

show `abelC d` is complex differentiable on the half-plane `Re s > 0` (differentiation
under the integral sign, with the dominating function `|log t| t^{-ε-1}` for
`ε = Re s / 2`), note that `abelC d (s:ℂ) = Lreal d s` for real `s`, and that
`abelC d = LFunction (complexCharacter d)` on the real interval `(1,2)` by the known
bridge.  The identity theorem on the (convex, hence preconnected) half-plane extends
the latter identity to all of `Re s > 0`.  Taking real parts gives the sub-one bridge.

Consequences recorded at the end: the strip premise `NoRealZeroAbove (19/20)` of
`verification/analytic/RealAbelSign.lean` is *exactly* nonvanishing of Mathlib's
`DirichletCharacter.LFunction` of the candidate character in the same strip, and the
exposed analytic premise `LOneLower` is exactly a lower bound for the real part of
`LFunction` at `1`.  Nothing here proves a zero-free strip or `LOneLower`.
-/
import RealAbelSign
import Mathlib.Analysis.Calculus.ParametricIntegral
import Mathlib.Analysis.Analytic.IsolatedZeros
import Mathlib.Analysis.Complex.Convex

set_option linter.unusedVariables false

namespace A343099.SubOneContinuation

open Filter Set MeasureTheory
open scoped Topology BigOperators

open A343099.JacobiCharacter (chi partialChi complexCharacter complexCharacter_ne_one
  complexCharacter_natCast)
open A343099.JacobiAbel (Lreal)
open A343099.Consolidated.Cutoff (LargeBad)

/-! ## 1. The complex Abel kernel -/

/-- Kernel of the complexified Abel integral: the `ℝ`-valued kernel
`(∑_{n ≤ ⌊t⌋} χ_d(n)) · t^{-(s+1)}` continued to complex `s`. -/
noncomputable def kern (d : ℕ) (s : ℂ) (t : ℝ) : ℂ :=
  ((partialChi d ⌊t⌋₊ : ℝ) : ℂ) * Complex.exp (-(s + 1) * (Real.log t : ℂ))

/-- The real kernel is the restriction of the complex kernel. -/
theorem ofReal_rpow_neg_one_sub (s : ℝ) {t : ℝ} (ht : 0 < t) :
    ((t ^ (-s - 1) : ℝ) : ℂ) = Complex.exp (-((s : ℂ) + 1) * (Real.log t : ℂ)) := by
  rw [Real.rpow_def_of_pos ht, Complex.ofReal_exp]
  congr 1
  push_cast
  ring

theorem ofReal_kern (d : ℕ) {s t : ℝ} (ht : 0 < t) :
    (((partialChi d ⌊t⌋₊ : ℝ) * t ^ (-s - 1) : ℝ) : ℂ) = kern d (s : ℂ) t := by
  have h1 : (((partialChi d ⌊t⌋₊ : ℝ) * t ^ (-s - 1) : ℝ) : ℂ)
      = ((partialChi d ⌊t⌋₊ : ℝ) : ℂ) * ((t ^ (-s - 1) : ℝ) : ℂ) := by
    push_cast
    ring
  rw [h1, ofReal_rpow_neg_one_sub s ht, kern]

/-- Pointwise bound on the complex kernel. -/
theorem norm_kern_le (d : ℕ) (hd : d % 8 = 3) (s : ℂ) {t : ℝ} (ht : 0 < t) :
    ‖kern d s t‖ ≤ (d : ℝ) / 2 * t ^ (-s.re - 1) := by
  have hA : ‖((partialChi d ⌊t⌋₊ : ℝ) : ℂ)‖ ≤ (d : ℝ) / 2 := by
    rw [show ‖((partialChi d ⌊t⌋₊ : ℝ) : ℂ)‖ = |(partialChi d ⌊t⌋₊ : ℝ)| from
      Complex.norm_real _]
    exact A343099.JacobiCharacter.partialChi_real_bound d hd ⌊t⌋₊
  have hexp : ‖Complex.exp (-(s + 1) * (Real.log t : ℂ))‖ = t ^ (-s.re - 1) := by
    rw [Complex.norm_exp]
    have hre : (-(s + 1) * (Real.log t : ℂ)).re = (-s.re - 1) * Real.log t := by
      simp only [Complex.neg_re, Complex.add_re, Complex.one_re, Complex.mul_re,
        Complex.ofReal_re, Complex.ofReal_im, mul_zero, sub_zero]
      ring
    rw [hre, Real.rpow_def_of_pos ht]
    congr 1
    ring
  rw [kern, norm_mul, hexp]
  exact mul_le_mul_of_nonneg_right hA (Real.rpow_nonneg ht.le _)

/-- Measurability of the complex kernel in the integration variable. -/
theorem aestronglyMeasurable_kern (d : ℕ) (s : ℂ) :
    AEStronglyMeasurable (kern d s) (volume.restrict (Set.Ioi (1 : ℝ))) := by
  have hA : Measurable (fun t : ℝ => ((partialChi d ⌊t⌋₊ : ℝ) : ℂ)) :=
    Complex.measurable_ofReal.comp
      ((measurable_of_countable (fun n : ℕ => (partialChi d n : ℝ))).comp Nat.measurable_floor)
  have hlog : Measurable (fun t : ℝ => (Real.log t : ℂ)) :=
    Complex.measurable_ofReal.comp Real.measurable_log
  have hexp : Measurable (fun t : ℝ => Complex.exp (-(s + 1) * (Real.log t : ℂ))) :=
    Complex.measurable_exp.comp (measurable_const.mul hlog)
  exact (hA.mul hexp).aestronglyMeasurable

/-- Absolute integrability of the complex kernel on `(1,∞)` for `Re s > 0`. -/
theorem integrable_kern (d : ℕ) (hd : d % 8 = 3) {s : ℂ} (hs : 0 < s.re) :
    Integrable (kern d s) (volume.restrict (Set.Ioi (1 : ℝ))) := by
  have hbase : Integrable (fun t : ℝ => t ^ (-s.re - 1))
      (volume.restrict (Set.Ioi (1 : ℝ))) :=
    integrableOn_Ioi_rpow_of_lt (a := -s.re - 1) (c := 1) (by linarith) one_pos
  have hdom := hbase.const_mul ((d : ℝ) / 2)
  refine hdom.mono' ?_ ?_
  exact aestronglyMeasurable_kern d s
  filter_upwards [ae_restrict_mem measurableSet_Ioi] with t ht
  exact norm_kern_le d hd s (zero_lt_one.trans ht)

/-- Derivative of the kernel in the complex parameter. -/
theorem hasDerivAt_kern (d : ℕ) (s : ℂ) (t : ℝ) :
    HasDerivAt (fun z : ℂ => kern d z t) (-(Real.log t : ℂ) * kern d s t) s := by
  have h1 : HasDerivAt (fun z : ℂ => z + 1) 1 s := (hasDerivAt_id s).add_const 1
  have h2 : HasDerivAt (fun z : ℂ => -(z + 1)) (-1) s := h1.neg
  have h3 : HasDerivAt (fun z : ℂ => -(z + 1) * (Real.log t : ℂ))
      (-1 * (Real.log t : ℂ)) s := h2.mul_const _
  have h4 : HasDerivAt (fun z : ℂ => Complex.exp (-(z + 1) * (Real.log t : ℂ)))
      (Complex.exp (-(s + 1) * (Real.log t : ℂ)) * (-1 * (Real.log t : ℂ))) s :=
    (Complex.hasDerivAt_exp (-(s + 1) * (Real.log t : ℂ))).comp s h3
  have h5 := h4.const_mul (((partialChi d ⌊t⌋₊ : ℝ) : ℂ))
  have h6 : HasDerivAt (fun z : ℂ => kern d z t)
      (((partialChi d ⌊t⌋₊ : ℝ) : ℂ) *
        (Complex.exp (-(s + 1) * (Real.log t : ℂ)) * (-1 * (Real.log t : ℂ)))) s := h5
  convert h6 using 1
  rw [kern]
  ring

/-- `|log t| t^a` is integrable on `(1,∞)` for `a < -1`. -/
theorem integrableOn_abs_log_mul_rpow {a : ℝ} (ha : a < -1) :
    IntegrableOn (fun t : ℝ => |Real.log t| * t ^ a) (Set.Ioi (1 : ℝ)) := by
  obtain ⟨δ, hδpos, hδ⟩ : ∃ δ : ℝ, 0 < δ ∧ a + δ < -1 :=
    ⟨(-1 - a) / 2, by linarith, by linarith⟩
  have hbase : IntegrableOn (fun t : ℝ => t ^ (a + δ)) (Set.Ioi (1 : ℝ)) :=
    integrableOn_Ioi_rpow_of_lt hδ one_pos
  have hmeas : AEStronglyMeasurable (fun t : ℝ => |Real.log t| * t ^ a)
      (volume.restrict (Set.Ioi (1 : ℝ))) :=
    ((Real.measurable_log.abs.mul (measurable_id.pow_const a))).aestronglyMeasurable
  refine (hbase.const_mul (1 / δ)).mono' hmeas ?_
  filter_upwards [ae_restrict_mem measurableSet_Ioi] with t ht
  have ht1 : (1 : ℝ) ≤ t := le_of_lt ht
  have ht0 : (0 : ℝ) < t := zero_lt_one.trans ht
  have hlogabs : |Real.log t| = Real.log t := abs_of_nonneg (Real.log_nonneg ht1)
  have hlog : Real.log t ≤ t ^ δ / δ := Real.log_le_rpow_div ht0.le hδpos
  have hta : (0 : ℝ) ≤ t ^ a := Real.rpow_nonneg ht0.le a
  have hnonneg : (0 : ℝ) ≤ (1 / δ) * t ^ (a + δ) := by positivity
  rw [Real.norm_eq_abs, hlogabs,
    abs_of_nonneg (mul_nonneg (Real.log_nonneg ht1) hta)]
  calc Real.log t * t ^ a ≤ (t ^ δ / δ) * t ^ a :=
        mul_le_mul_of_nonneg_right hlog hta
    _ = (1 / δ) * t ^ (a + δ) := by
        rw [div_eq_mul_inv, Real.rpow_add ht0]
        ring

/-! ## 2. The complexified Abel integral -/

/-- The complexified Abel integral of the Jacobi character. -/
noncomputable def abelC (d : ℕ) (s : ℂ) : ℂ :=
  s * ∫ t in Set.Ioi (1 : ℝ), kern d s t

/-- On the real line the complexified integral is the native `Lreal`. -/
theorem abelC_ofReal (d : ℕ) (hd : d % 8 = 3) {s : ℝ} (hs : 0 < s) :
    abelC d (s : ℂ) = (Lreal d s : ℂ) := by
  have hcongr : (∫ t in Set.Ioi (1 : ℝ), kern d (s : ℂ) t)
      = ∫ t in Set.Ioi (1 : ℝ),
          (((partialChi d ⌊t⌋₊ : ℝ) * t ^ (-s - 1) : ℝ) : ℂ) := by
    refine setIntegral_congr_fun measurableSet_Ioi (fun t ht => ?_)
    exact (ofReal_kern d (zero_lt_one.trans ht)).symm
  have h : (∫ t in Set.Ioi (1 : ℝ), kern d (s : ℂ) t)
      = ((∫ t in Set.Ioi (1 : ℝ), (partialChi d ⌊t⌋₊ : ℝ) * t ^ (-s - 1) : ℝ) : ℂ) :=
    hcongr.trans integral_ofReal
  simp only [abelC, Lreal]
  rw [h]
  push_cast
  ring


/-! ## 3. Differentiation under the integral sign -/

/-- The complexified Abel integral is complex differentiable in the half-plane
`Re s > 0`, with derivative obtained by differentiating under the integral sign. -/
theorem hasDerivAt_abelIntegral (d : ℕ) (hd : d % 8 = 3) {s : ℂ} (hs : 0 < s.re) :
    HasDerivAt (fun z : ℂ => ∫ t in Set.Ioi (1 : ℝ), kern d z t)
      (∫ t in Set.Ioi (1 : ℝ), -(Real.log t : ℂ) * kern d s t) s := by
  set ε : ℝ := s.re / 2 with hεdef
  have hε : 0 < ε := by rw [hεdef]; linarith
  have hbdd : Integrable (fun t : ℝ => |Real.log t| * ((d : ℝ) / 2 * t ^ (-ε - 1)))
      (volume.restrict (Set.Ioi (1 : ℝ))) := by
    have hlog : IntegrableOn (fun t : ℝ => |Real.log t| * t ^ (-ε - 1))
        (Set.Ioi (1 : ℝ)) := integrableOn_abs_log_mul_rpow (by linarith : -ε - 1 < -1)
    have h := hlog.const_mul ((d : ℝ) / 2)
    refine h.congr (Eventually.of_forall (fun t => ?_))
    ring
  refine (hasDerivAt_integral_of_dominated_loc_of_deriv_le
    (μ := volume.restrict (Set.Ioi (1 : ℝ)))
    (F := fun z : ℂ => fun t : ℝ => kern d z t)
    (x₀ := s) (s := Metric.ball s ε)
    (bound := fun t : ℝ => |Real.log t| * ((d : ℝ) / 2 * t ^ (-ε - 1)))
    (F' := fun z : ℂ => fun t : ℝ => -(Real.log t : ℂ) * kern d z t)
    (Metric.ball_mem_nhds s hε) ?_ ?_ ?_ ?_ ?_ ?_).2
  · exact Eventually.of_forall (fun z => aestronglyMeasurable_kern d z)
  · exact integrable_kern d hd hs
  · have hlog : AEStronglyMeasurable (fun t : ℝ => (Real.log t : ℂ))
        (volume.restrict (Set.Ioi (1 : ℝ))) :=
      (Complex.measurable_ofReal.comp Real.measurable_log).aestronglyMeasurable
    exact hlog.neg.mul (aestronglyMeasurable_kern d s)
  · filter_upwards [ae_restrict_mem measurableSet_Ioi] with t ht z hz
    have ht1 : (1 : ℝ) < t := ht
    have hzre : ε ≤ z.re := by
      rw [Metric.mem_ball, dist_eq_norm] at hz
      have habs : |(z - s).re| ≤ ‖z - s‖ := Complex.abs_re_le_norm _
      have hsub : (z - s).re = z.re - s.re := by simp
      rw [hsub] at habs
      have hlt : |z.re - s.re| < ε := lt_of_le_of_lt habs hz
      have h1 := (abs_lt.mp hlt).1
      have h2 := (abs_lt.mp hlt).2
      rw [hεdef] at *
      linarith
    have hpow : t ^ (-z.re - 1) ≤ t ^ (-ε - 1) :=
      Real.rpow_le_rpow_of_exponent_le ht1.le (by linarith)
    have hk := norm_kern_le d hd z (zero_lt_one.trans ht1)
    have hnorm : ‖-(Real.log t : ℂ) * kern d z t‖ = |Real.log t| * ‖kern d z t‖ := by
      rw [norm_mul, norm_neg, Complex.norm_real, Real.norm_eq_abs]
    rw [hnorm]
    calc |Real.log t| * ‖kern d z t‖
        ≤ |Real.log t| * ((d : ℝ) / 2 * t ^ (-z.re - 1)) :=
          mul_le_mul_of_nonneg_left hk (abs_nonneg _)
      _ ≤ |Real.log t| * ((d : ℝ) / 2 * t ^ (-ε - 1)) := by
          refine mul_le_mul_of_nonneg_left ?_ (abs_nonneg _)
          exact mul_le_mul_of_nonneg_left hpow (by positivity)
  · exact hbdd
  · exact Eventually.of_forall (fun t z _ => hasDerivAt_kern d z t)

/-- The complexified Abel integral is holomorphic on the half-plane `Re s > 0`. -/
theorem differentiableOn_abelC (d : ℕ) (hd : d % 8 = 3) :
    DifferentiableOn ℂ (abelC d) {z : ℂ | 0 < z.re} := by
  intro s hs
  have hJ := hasDerivAt_abelIntegral d hd hs
  have hid : HasDerivAt (fun z : ℂ => z) 1 s := hasDerivAt_id s
  have hmul : HasDerivAt (fun z : ℂ => z * ∫ t in Set.Ioi (1 : ℝ), kern d z t)
      (1 * (∫ t in Set.Ioi (1 : ℝ), kern d s t)
        + s * (∫ t in Set.Ioi (1 : ℝ), -(Real.log t : ℂ) * kern d s t)) s := hid.mul hJ
  exact hmul.differentiableAt.differentiableWithinAt

/-! ## 4. The identity theorem: `abelC` is Mathlib's continued `LFunction` -/

/-- The complexified Abel integral agrees with the continued Dirichlet `L`-function of the
Jacobi character on the whole half-plane `Re s > 0`.

Both sides are holomorphic there; they agree at every real `s > 1` by the known bridge
(`Lreal_eq_LFunction_complex`, absolute convergence), and those points accumulate at `3/2`.
The identity theorem on the (convex) half-plane does the rest. -/
theorem abelC_eq_LFunction (d : ℕ) [NeZero d] (hd : d % 8 = 3) {s : ℂ} (hs : 0 < s.re) :
    abelC d s = (complexCharacter d).LFunction s := by
  have hUopen : IsOpen {z : ℂ | 0 < z.re} := isOpen_lt continuous_const Complex.continuous_re
  have hU : IsPreconnected {z : ℂ | 0 < z.re} :=
    (convex_halfSpace_re_gt (0 : ℝ)).isPreconnected
  have hf : AnalyticOnNhd ℂ (abelC d) {z : ℂ | 0 < z.re} :=
    (differentiableOn_abelC d hd).analyticOnNhd hUopen
  have hg : AnalyticOnNhd ℂ (fun z : ℂ => (complexCharacter d).LFunction z)
      {z : ℂ | 0 < z.re} := by
    refine DifferentiableOn.analyticOnNhd (fun z _ => ?_) hUopen
    exact (DirichletCharacter.differentiable_LFunction (complexCharacter_ne_one d hd) z)
      |>.differentiableWithinAt
  have hz₀ : ((3 / 2 : ℝ) : ℂ) ∈ {z : ℂ | 0 < z.re} := by
    simp
  have hfreq : ∃ᶠ z in 𝓝[≠] ((3 / 2 : ℝ) : ℂ),
      abelC d z = (complexCharacter d).LFunction z := by
    refine mem_closure_ne_iff_frequently_within.mp ?_
    rw [Metric.mem_closure_iff]
    intro ε hε
    set δ : ℝ := min (ε / 2) (1 / 4) with hδdef
    have hδpos : 0 < δ := lt_min (by linarith) (by norm_num)
    refine ⟨((3 / 2 + δ : ℝ) : ℂ), ⟨?_, ?_⟩, ?_⟩
    · have hs1 : (1 : ℝ) < 3 / 2 + δ := by linarith
      show abelC d ((3 / 2 + δ : ℝ) : ℂ)
        = (complexCharacter d).LFunction ((3 / 2 + δ : ℝ) : ℂ)
      rw [abelC_ofReal d hd (by linarith : (0 : ℝ) < 3 / 2 + δ),
        A343099.SignObligations.Lreal_eq_LFunction_complex d hd hs1]
    · intro h
      have hre : (3 / 2 + δ : ℝ) = 3 / 2 := by
        have := congrArg Complex.re h
        simpa using this
      linarith
    · have hdsub : (((3 / 2 : ℝ)) : ℂ) - (((3 / 2 + δ : ℝ)) : ℂ) = ((-δ : ℝ) : ℂ) := by
        push_cast
        ring
      have hnorm : ‖(((-δ : ℝ)) : ℂ)‖ = δ := by
        simp [Complex.norm_real, abs_of_pos hδpos]
      rw [dist_eq_norm, hdsub, hnorm]
      exact lt_of_le_of_lt (min_le_left _ _) (by linarith)
  exact AnalyticOnNhd.eqOn_of_preconnected_of_frequently_eq hf hg hU hz₀ hfreq hs

/-! ## 5. The sub-one bridge -/

/-- **The sub-one continuation.**  For `d ≡ 3 (mod 8)` and every real `s > 0`, the native
real-Abel value is the real part of Mathlib's continued `L`-function of the Jacobi
character.  This closes the `0 < s < 1` gap left open in `LFunctionBridge.lean`
(which proved `s ≥ 1`). -/
theorem Lreal_eq_LFunction_re_of_pos (d : ℕ) [NeZero d] (hd : d % 8 = 3) {s : ℝ}
    (hs : 0 < s) :
    Lreal d s = ((complexCharacter d).LFunction (s : ℂ)).re := by
  have h : abelC d (s : ℂ) = (complexCharacter d).LFunction (s : ℂ) :=
    abelC_eq_LFunction d hd (by simpa using hs)
  have h2 : ((Lreal d s : ℝ) : ℂ) = (complexCharacter d).LFunction (s : ℂ) := by
    rw [← abelC_ofReal d hd hs]
    exact h
  calc Lreal d s = (((Lreal d s : ℝ)) : ℂ).re := by simp
    _ = ((complexCharacter d).LFunction (s : ℂ)).re := by rw [h2]

/-- The same statement in complex form. -/
theorem Lreal_eq_LFunction_complex_of_pos (d : ℕ) [NeZero d] (hd : d % 8 = 3) {s : ℝ}
    (hs : 0 < s) :
    ((Lreal d s : ℝ) : ℂ) = (complexCharacter d).LFunction (s : ℂ) := by
  rw [← abelC_ofReal d hd hs]
  exact abelC_eq_LFunction d hd (by simpa using hs)

/-! ## 6. Canonical forms of the residual analytic inputs -/

/-- The complex character of a Jacobi symbol is real-valued (hence fixed by conjugation). -/
theorem star_complexCharacter (d : ℕ) [NeZero d] (n : ZMod d) :
    (starRingEnd ℂ) (complexCharacter d n) = complexCharacter d n := by
  have h : (((n.val : ℕ)) : ZMod d) = n := ZMod.natCast_zmod_val n
  rw [← h, complexCharacter_natCast]
  simp

/-- The exposed premise `A343099.PintzCutoff.LOneLower`, written with Mathlib's
continued `L`-function.  The sub-one bridge makes this literally the same statement. -/
def LOneLowerLFunction : Prop :=
  ∀ (d : ℕ) [NeZero d], LargeBad d → 1 / (2 * (Real.log (d : ℝ) + 16)) ≤
    ((complexCharacter d).LFunction ((1 : ℝ) : ℂ)).re

theorem lOneLower_iff_LFunction :
    A343099.PintzCutoff.LOneLower ↔ LOneLowerLFunction := by
  constructor
  · intro h d _ hd
    rw [← Lreal_eq_LFunction_re_of_pos d hd.2.1.1 (s := 1) (by norm_num)]
    exact h d hd
  · intro h d hd
    haveI : NeZero d := ⟨by have := hd.2.2.2; omega⟩
    rw [Lreal_eq_LFunction_re_of_pos d hd.2.1.1 (s := 1) (by norm_num)]
    exact h d hd

/-- The pin sign `CandidateSign Lreal` at `31/32`, in `LFunction` form. -/
theorem candidateSign_Lreal_iff :
    A343099.Consolidated.Cutoff.CandidateSign Lreal ↔
      ∀ (d : ℕ) [NeZero d], LargeBad d →
        0 ≤ ((complexCharacter d).LFunction ((31 / 32 : ℝ) : ℂ)).re := by
  constructor
  · intro h d _ hd
    rw [← Lreal_eq_LFunction_re_of_pos d hd.2.1.1 (by norm_num)]
    exact h d hd
  · intro h d hd
    haveI : NeZero d := ⟨by have := hd.2.2.2; omega⟩
    rw [Lreal_eq_LFunction_re_of_pos d hd.2.1.1 (by norm_num)]
    exact h d hd

/-- The real part of the continued `L`-function has no zero in the strip `[α,1)`. -/
def StripZeroFreeRe (α : ℝ) : Prop :=
  ∀ (d : ℕ) [NeZero d], LargeBad d → ∀ β : ℝ, α ≤ β → β < 1 →
    ((complexCharacter d).LFunction ((β : ℝ) : ℂ)).re ≠ 0

/-- The continued `L`-function has no real zero in the strip `[α,1)`. -/
def StripZeroFreeLFunction (α : ℝ) : Prop :=
  ∀ (d : ℕ) [NeZero d], LargeBad d → ∀ β : ℝ, α ≤ β → β < 1 →
    (complexCharacter d).LFunction ((β : ℝ) : ℂ) ≠ 0

/-- The strip premise of `verification/analytic/RealAbelSign.lean`, transported to the
real part of the continued `L`-function.  No reality input is needed in this form. -/
theorem noRealZeroAbove_iff_stripRe (α : ℝ) (hα : 0 < α) :
    A343099.RealAbelSign.NoRealZeroAbove α ↔ StripZeroFreeRe α := by
  constructor
  · intro H d _ hd β h1 _ hre
    refine H d hd β h1 ?_
    rw [Lreal_eq_LFunction_re_of_pos d hd.2.1.1 (by linarith : (0 : ℝ) < β)]
    exact hre
  · intro H d hd β h1 hzero
    rcases lt_or_ge β 1 with hlt | hge
    · haveI : NeZero d := ⟨by have := hd.2.2.2; omega⟩
      refine H d hd β h1 hlt ?_
      rw [← Lreal_eq_LFunction_re_of_pos d hd.2.1.1 (by linarith : (0 : ℝ) < β)]
      exact hzero
    · exact (A343099.RealAbelSign.Lreal_pos_of_one_le hd.2.1.1 hge).ne' hzero

/-- Zero freeness of the strip for the real part and for the continued `L`-function are
the same statement: on a real argument the continued value is the (real) sub-one value. -/
theorem stripRe_iff_stripLFunction (α : ℝ) (hα : 0 < α) :
    StripZeroFreeRe α ↔ StripZeroFreeLFunction α := by
  constructor
  · intro h d _ hd β h1 h2 hzero
    exact h d hd β h1 h2 (by rw [hzero]; simp)
  · intro h d _ hd β h1 h2 hre
    have hb := Lreal_eq_LFunction_complex_of_pos d hd.2.1.1 (s := β) (by linarith)
    refine h d hd β h1 h2 ?_
    have hl : Lreal d β = 0 := by
      have h' := congrArg Complex.re hb
      simpa using h'.trans hre
    rw [← hb, hl]
    simp

/-- **The exact residual zero-free input, in canonical form.**  The strip statement
`NoRealZeroAbove (19/20)` is *exactly* the assertion that the continued Dirichlet
`L`-function of the candidate Jacobi characters has no real zero in `[19/20,1)`. -/
theorem noRealZeroAbove_iff_LFunction (α : ℝ) (hα : 0 < α) :
    A343099.RealAbelSign.NoRealZeroAbove α ↔ StripZeroFreeLFunction α :=
  (noRealZeroAbove_iff_stripRe α hα).trans (stripRe_iff_stripLFunction α hα)

/-- **`LOneLower` from Pintz plus one strip statement.**  The two exposed analytic
premises of the Pintz route, with the sign input in canonical `LFunction` form. -/
theorem lOneLower_of_pintz_and_LFunction_strip
    (pintz : A343099.PintzCutoff.GeneralPintzLower) (H : StripZeroFreeLFunction (19 / 20)) :
    A343099.PintzCutoff.LOneLower :=
  A343099.PintzCutoff.lOneLower_of_pintz pintz
    (A343099.RealAbelSign.oddIntervalSign_of_strip
      ((noRealZeroAbove_iff_LFunction (19 / 20) (by norm_num)).mpr H))

/-- The registered `H2` from the two analytic inputs plus the (unrelated) upper-count and
root-density suppliers. -/
theorem h2_from_pintz_strip (upper : A343099.Consolidated.Cutoff.UpperCount)
    (roots : A343099.PintzCutoff.RootLower)
    (pintz : A343099.PintzCutoff.GeneralPintzLower) (H : StripZeroFreeLFunction (19 / 20)) :
    OMA.R_oeis_a343099_R1.H2 :=
  A343099.PintzCutoff.h2_from_pintz upper roots
    (lOneLower_of_pintz_and_LFunction_strip pintz H)

/-- **The exact OEIS equivalence from the residual inputs.**  Beyond the structural
suppliers, only `GeneralPintzLower` and the zero-free strip `[19/20,1)` for the continued
`L`-function of the candidate characters are used.  Neither is proved here. -/
theorem target_of_pintz_and_strip
    (obstructions : A343099.Consolidated.SquarefreeObstructions)
    (upper : A343099.Consolidated.Cutoff.UpperCount)
    (roots : A343099.PintzCutoff.RootLower)
    (pintz : A343099.PintzCutoff.GeneralPintzLower) (H : StripZeroFreeLFunction (19 / 20)) :
    ∀ n : ℕ, n % 8 = 3 →
      ((∃ a b c : ℕ, a < b ∧ b < c ∧
        n = (2 * a + 1) ^ 2 + (2 * b + 1) ^ 2 + (2 * c + 1) ^ 2) ↔
        n ∉ ({3, 11, 19, 27, 43, 51, 67, 99, 123, 163, 187, 267, 627} : Finset ℕ)) :=
  A343099.PintzCutoff.target_from_pintz obstructions upper roots
    (lOneLower_of_pintz_and_LFunction_strip pintz H)


/-- **Zero transfer.**  At a positive real argument the native Abel value vanishes exactly
when the continued `L`-function does.  This is the precise form in which the sign/strip
obligation is a statement about Mathlib's `DirichletCharacter.LFunction`. -/
theorem Lreal_eq_zero_iff (d : ℕ) [NeZero d] (hd : d % 8 = 3) {s : ℝ} (hs : 0 < s) :
    Lreal d s = 0 ↔ (complexCharacter d).LFunction (s : ℂ) = 0 := by
  have h := Lreal_eq_LFunction_complex_of_pos d hd hs
  constructor
  · intro h0
    rw [← h, h0]
    simp
  · intro h0
    rw [Lreal_eq_LFunction_re_of_pos d hd hs, h0]
    simp

/-- Continuity of the native real-Abel value on the whole positive axis.  (Previously
available only on `[19/20,2]`.) -/
theorem continuousOn_Lreal_Ioi (d : ℕ) (hd : d % 8 = 3) :
    ContinuousOn (Lreal d) (Set.Ioi (0 : ℝ)) := by
  haveI : NeZero d := ⟨by omega⟩
  have hcont : Continuous (fun s : ℝ => (complexCharacter d).LFunction (s : ℂ)) :=
    (DirichletCharacter.differentiable_LFunction (complexCharacter_ne_one d hd)).continuous.comp
      Complex.continuous_ofReal
  refine (Complex.continuous_re.comp hcont).continuousOn.congr ?_
  intro s hs
  exact Lreal_eq_LFunction_re_of_pos d hd hs


/-! ## 7. Sharpness: the Pintz input is used with `M = d` where `M = d/2` is available -/

/-- `JacobiCharacter.partialChi_real_bound` bounds the partial sums by `d/2`, not by `d`.
Feeding that sharper `M` into the same abstract premise gives a strictly stronger `L(1)`
lower bound than the exposed `LOneLower`:
`1/(2 (log (d/2) + 16)) ≤ Lreal d 1`.  (`LargeBad d` gives `d ≥ 10^8`, so the premise's
own threshold `1000000 ≤ M` is still met.) -/
theorem lOneLower_sharp_of_pintz (pintz : A343099.PintzCutoff.GeneralPintzLower)
    (H : StripZeroFreeLFunction (19 / 20)) :
    ∀ d, LargeBad d → 1 / (2 * (Real.log ((d : ℝ) / 2) + 16)) ≤ Lreal d 1 := by
  have hstrip : A343099.RealAbelSign.NoRealZeroAbove (19 / 20) :=
    (noRealZeroAbove_iff_LFunction (19 / 20) (by norm_num)).mpr H
  intro d hd
  have hm : d % 8 = 3 := hd.2.1.1
  have hlarge : (1000000 : ℝ) ≤ (d : ℝ) / 2 := by
    have h : (100000000 : ℝ) ≤ (d : ℝ) := by exact_mod_cast hd.2.2.2
    linarith
  have hdpos : 1 < d := by have := hd.2.2.2; omega
  refine pintz (fun n => (A343099.JacobiCharacter.chi d n : ℝ)) ((d : ℝ) / 2) (Lreal d)
    ?_ ?_ ?_ ?_ ?_ ?_ hlarge
  · intro n
    exact_mod_cast A343099.JacobiCharacter.chi_bounded d n
  · intro N
    have hb := A343099.JacobiCharacter.partialChi_real_bound d hm N
    unfold A343099.JacobiCharacter.partialChi at hb
    push_cast at hb
    exact hb
  · intro k
    have h := A343099.JacobiDivisorCoefficients.coeff_nonneg d hdpos k
    unfold A343099.FiniteConvolution.coeff at h
    exact_mod_cast h
  · intro j hj
    have h := A343099.JacobiDivisorCoefficients.coeff_square_ge_one d hdpos j hj
    unfold A343099.FiniteConvolution.coeff at h
    exact_mod_cast h
  · intro s hs
    exact A343099.JacobiAbel.ordered_limit d hm hs
  · intro s hs hupper
    haveI : NeZero d := ⟨by omega⟩
    exact (A343099.RealAbelSign.pos_of_no_real_zero hm
      (fun t ht0 ht1 hzero => hstrip d hd t ht0 hzero) s hs hupper).le


/-- Monotonicity in the strip width. -/
theorem stripLFunction_of_le {α α' : ℝ} (h : α' ≤ α) (H : StripZeroFreeLFunction α') :
    StripZeroFreeLFunction α :=
  fun d _ hd β hβ h1 => H d hd β (h.trans hβ) h1

/-- The donor's `7/8` strip implies the `19/20` strip used by the assembly. -/
theorem stripLFunction_of_seven_eighths (H : StripZeroFreeLFunction (7 / 8)) :
    StripZeroFreeLFunction (19 / 20) :=
  stripLFunction_of_le (by norm_num) H

/-- The single strip premise feeds the *other* pipeline as well: the pin sign
`CandidateSign Lreal` at `31/32`. -/
theorem candidateSign_of_LFunction_strip (H : StripZeroFreeLFunction (19 / 20)) :
    A343099.Consolidated.Cutoff.CandidateSign Lreal :=
  A343099.RealAbelSign.candidateSign_of_strip
    ((noRealZeroAbove_iff_LFunction (19 / 20) (by norm_num)).mpr H)

end A343099.SubOneContinuation

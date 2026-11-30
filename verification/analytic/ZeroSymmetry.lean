import SubOneContinuation
import RealAbelSign

open scoped Classical
open A343099

namespace A343099.ZeroSymmetry

/-- The conductor of the Jacobi character is a positive modulus, so the
primitive companion is a genuine `NeZero`-level character. -/
instance conductor_neZero (d : ℕ) [NeZero d] :
    NeZero (JacobiCharacter.complexCharacter d).conductor :=
  ⟨DirichletCharacter.conductor_ne_zero _⟩

/-! ## 1. The Jacobi character is a quadratic character -/

theorem isQuadratic_integerCharacter (d : ℕ) [NeZero d] :
    (JacobiCharacter.integerCharacter d).IsQuadratic := by
  intro a
  change jacobiSym ((a.val : ℕ) : ℤ) d = 0 ∨ jacobiSym ((a.val : ℕ) : ℤ) d = 1 ∨
    jacobiSym ((a.val : ℕ) : ℤ) d = -1
  exact jacobiSym.trichotomy _ d

theorem isQuadratic_complexCharacter (d : ℕ) [NeZero d] :
    (JacobiCharacter.complexCharacter d).IsQuadratic :=
  (isQuadratic_integerCharacter d).comp (Int.castRingHom ℂ)

/-- The primitive companion of the Jacobi character is again quadratic: every
unit value lifts to a unit value of the Jacobi character, which is `±1`. -/
theorem isQuadratic_primitiveCharacter (d : ℕ) [NeZero d] :
    (JacobiCharacter.complexCharacter d).primitiveCharacter.IsQuadratic := by
  intro a
  by_cases ha : IsUnit a
  · obtain ⟨v, hv⟩ := ZMod.unitsMap_surjective
      (DirichletCharacter.conductor_dvd_level (JacobiCharacter.complexCharacter d)) ha.unit
    have hcast : ((ha.unit : ZMod (JacobiCharacter.complexCharacter d).conductor))
        = ZMod.cast (v : ZMod d) := by
      rw [← hv, ZMod.unitsMap_val]
    have hval : (JacobiCharacter.complexCharacter d).primitiveCharacter a =
        JacobiCharacter.complexCharacter d v := by
      have h := DirichletCharacter.changeLevel_eq_cast_of_dvd
        (χ := (JacobiCharacter.complexCharacter d).primitiveCharacter)
        (DirichletCharacter.conductor_dvd_level (JacobiCharacter.complexCharacter d)) v
      rw [DirichletCharacter.changeLevel_primitiveCharacter] at h
      rw [← ha.unit_spec, hcast, ← h]
    rw [hval]
    rcases isQuadratic_complexCharacter d v with h | h | h
    · exact absurd h (MulChar.apply_ne_zero_iff.mpr v.isUnit)
    · exact Or.inr (Or.inl h)
    · exact Or.inr (Or.inr h)
  · exact Or.inl (MulChar.map_nonunit _ ha)

/-- The primitive companion of a quadratic character is self-dual. -/
theorem inv_primitiveCharacter (d : ℕ) [NeZero d] :
    ((JacobiCharacter.complexCharacter d).primitiveCharacter)⁻¹ =
      (JacobiCharacter.complexCharacter d).primitiveCharacter :=
  (isQuadratic_primitiveCharacter d).inv

/-! ## 2. Vanishing of the completed `L`-function on the positive real axis -/

section Abstract

variable {N : ℕ} {ψ : DirichletCharacter ℂ N}

theorem gammaFactor_ne_zero {s : ℂ} (hs : 0 < s.re) : ψ.gammaFactor s ≠ 0 := by
  by_cases h : ψ.Even
  · rw [h.gammaFactor_def]
    exact Complex.Gammaℝ_ne_zero_of_re_pos hs
  · rw [(ψ.even_or_odd.resolve_left h).gammaFactor_def]
    refine Complex.Gammaℝ_ne_zero_of_re_pos ?_
    rw [Complex.add_re, Complex.one_re]
    linarith

theorem completedLFunction_eq_zero_iff [NeZero N] {β : ℝ} (hβ : 0 < β) :
    ψ.completedLFunction (β : ℂ) = 0 ↔ ψ.LFunction (β : ℂ) = 0 := by
  have hne : (β : ℂ) ≠ 0 := by
    simpa using hβ.ne'
  have hfac : ψ.LFunction (β : ℂ) =
      ψ.completedLFunction (β : ℂ) / ψ.gammaFactor (β : ℂ) :=
    DirichletCharacter.LFunction_eq_completed_div_gammaFactor ψ (β : ℂ) (Or.inl hne)
  have hγ : ψ.gammaFactor (β : ℂ) ≠ 0 := gammaFactor_ne_zero (by simpa using hβ)
  constructor
  · intro h
    rw [hfac, h, zero_div]
  · intro h
    have h' : ψ.completedLFunction (β : ℂ) / ψ.gammaFactor (β : ℂ) = 0 := by
      rw [← hfac]; exact h
    exact (div_eq_zero_iff.mp h').resolve_right hγ

/-- **Functional-equation symmetry of zeros.** For a primitive self-dual
character the completed `L`-function satisfies
`Λ (1 - s) = N ^ (s - 1 / 2) * rootNumber ψ * Λ s`, so a real zero in `(0,1)`
produces the mirrored one; the root number does not have to be inverted. -/
theorem LFunction_zero_one_sub [NeZero N] {ψ : DirichletCharacter ℂ N}
    (hprim : ψ.IsPrimitive) (hdual : ψ⁻¹ = ψ) {β : ℝ} (h0 : 0 < β) (h1 : β < 1)
    (h : ψ.LFunction (β : ℂ) = 0) : ψ.LFunction ((1 - β : ℝ) : ℂ) = 0 := by
  have hzeta : ψ.completedLFunction ((1 - β : ℝ) : ℂ) =
      (N : ℂ) ^ ((β : ℂ) - 1 / 2) * ψ.rootNumber * ψ.completedLFunction (β : ℂ) := by
    have hfe := hprim.completedLFunction_one_sub ((β : ℂ))
    rw [hdual, show (1 : ℂ) - (β : ℂ) = ((1 - β : ℝ) : ℂ) by push_cast; ring] at hfe
    exact hfe
  have hΛ : ψ.completedLFunction (β : ℂ) = 0 :=
    (completedLFunction_eq_zero_iff h0).mpr h
  have hΛ' : ψ.completedLFunction ((1 - β : ℝ) : ℂ) = 0 := by
    rw [hzeta, hΛ, mul_zero]
  exact (completedLFunction_eq_zero_iff (by linarith : (0 : ℝ) < 1 - β)).mp hΛ'

/-- The symmetry as an equivalence on `(0,1)`. -/
theorem LFunction_zero_iff_one_sub [NeZero N] {ψ : DirichletCharacter ℂ N}
    (hprim : ψ.IsPrimitive) (hdual : ψ⁻¹ = ψ) {β : ℝ} (h0 : 0 < β) (h1 : β < 1) :
    ψ.LFunction (β : ℂ) = 0 ↔ ψ.LFunction ((1 - β : ℝ) : ℂ) = 0 := by
  constructor
  · exact LFunction_zero_one_sub hprim hdual h0 h1
  · intro h
    have h2 := LFunction_zero_one_sub hprim hdual (by linarith : (0 : ℝ) < 1 - β)
      (by linarith : (1 - β : ℝ) < 1) h
    rwa [show ((1 - (1 - β) : ℝ) : ℂ) = ((β : ℝ) : ℂ) by norm_num [sub_sub_cancel]] at h2

end Abstract

/-! ## 3. Transfer to the imprimitive Jacobi character -/

theorem LFunction_complexCharacter_eq_mul (d : ℕ) [NeZero d] (hd : d % 8 = 3)
    {s : ℂ} :
    (JacobiCharacter.complexCharacter d).LFunction s =
      (JacobiCharacter.complexCharacter d).primitiveCharacter.LFunction s *
        ∏ p ∈ d.primeFactors,
          (1 - (JacobiCharacter.complexCharacter d).primitiveCharacter ((p : ℕ) : ZMod _) *
            (p : ℂ) ^ (-s)) := by
  have hm : (JacobiCharacter.complexCharacter d).conductor ∣ d :=
    DirichletCharacter.conductor_dvd_level _
  have hne : (JacobiCharacter.complexCharacter d).primitiveCharacter ≠ 1 := by
    intro h
    have h1 : DirichletCharacter.changeLevel hm
        (JacobiCharacter.complexCharacter d).primitiveCharacter = 1 := by
      rw [h, DirichletCharacter.changeLevel_one]
    rw [DirichletCharacter.changeLevel_primitiveCharacter] at h1
    exact JacobiCharacter.complexCharacter_ne_one d hd h1
  have h := DirichletCharacter.LFunction_changeLevel hm
    (JacobiCharacter.complexCharacter d).primitiveCharacter (s := s) (Or.inl hne)
  rw [DirichletCharacter.changeLevel_primitiveCharacter] at h
  exact h

theorem prod_factor_ne_zero (d : ℕ) [NeZero d] {s : ℂ} (hs : 0 < s.re) :
    ∏ p ∈ d.primeFactors,
      (1 - (JacobiCharacter.complexCharacter d).primitiveCharacter ((p : ℕ) : ZMod _) *
        (p : ℂ) ^ (-s)) ≠ 0 := by
  refine Finset.prod_ne_zero_iff.mpr (fun p hp => ?_)
  have hp2 : (1 : ℝ) < (p : ℝ) := by
    have h := (Nat.prime_of_mem_primeFactors hp).one_lt
    exact_mod_cast h
  have hcpow : ‖((p : ℕ) : ℂ) ^ (-s)‖ = (p : ℝ) ^ (-(s.re)) := by
    rw [show ((p : ℕ) : ℂ) = ((p : ℝ) : ℂ) by push_cast; ring,
      Complex.norm_cpow_eq_rpow_re_of_pos (by linarith : (0:ℝ) < (p:ℝ)), Complex.neg_re]
  have hlt : (p : ℝ) ^ (-(s.re)) < 1 := by
    rw [Real.rpow_neg (le_of_lt (by linarith : (0:ℝ) < (p:ℝ))), inv_lt_one_iff₀]
    exact Or.inr (Real.one_lt_rpow hp2 (by linarith))
  have hnorm : ‖(JacobiCharacter.complexCharacter d).primitiveCharacter ((p : ℕ) : ZMod _) *
      (p : ℂ) ^ (-s)‖ < 1 := by
    rw [norm_mul, hcpow]
    have h1 : ‖(JacobiCharacter.complexCharacter d).primitiveCharacter ((p : ℕ) : ZMod _)‖ ≤ 1 :=
      DirichletCharacter.norm_le_one _ _
    have h0 : (0:ℝ) ≤ ‖(JacobiCharacter.complexCharacter d).primitiveCharacter ((p : ℕ) : ZMod _)‖ :=
      norm_nonneg _
    have hpos : (0:ℝ) ≤ (p : ℝ) ^ (-(s.re)) := le_of_lt (Real.rpow_pos_of_pos (by linarith) _)
    nlinarith
  intro hzero
  have hx : (JacobiCharacter.complexCharacter d).primitiveCharacter ((p : ℕ) : ZMod _) *
      (p : ℂ) ^ (-s) = 1 := (sub_eq_zero.mp hzero).symm
  have h1 : ‖(JacobiCharacter.complexCharacter d).primitiveCharacter ((p : ℕ) : ZMod _) *
      (p : ℂ) ^ (-s)‖ = 1 := by
    rw [hx]; simp
  linarith

theorem LFunction_complexCharacter_zero_iff (d : ℕ) [NeZero d] (hd : d % 8 = 3)
    {s : ℂ} (hs : 0 < s.re) :
    (JacobiCharacter.complexCharacter d).LFunction s = 0 ↔
      (JacobiCharacter.complexCharacter d).primitiveCharacter.LFunction s = 0 := by
  rw [LFunction_complexCharacter_eq_mul d hd, mul_eq_zero,
    or_iff_left (prod_factor_ne_zero d hs)]

/-! ## 4. Zeros of the native real value -/

theorem LFunction_ne_zero_iff (d : ℕ) [NeZero d] (hd : d % 8 = 3) {β : ℝ} (hβ : 0 < β) :
    (JacobiCharacter.complexCharacter d).LFunction (β : ℂ) = 0 ↔ JacobiAbel.Lreal d β = 0 := by
  have h := SubOneContinuation.Lreal_eq_LFunction_complex_of_pos d hd (s := β) hβ
  constructor
  · intro h0
    have h1 : ((JacobiAbel.Lreal d β : ℝ) : ℂ) = 0 := by rw [h, h0]
    exact_mod_cast h1
  · intro h0
    rw [← h, h0]
    simp

/-- **Real zeros of the native value are symmetric about `1/2`.** -/
theorem Lreal_zero_iff_one_sub {d : ℕ} [NeZero d] (hd : d % 8 = 3) {β : ℝ}
    (h0 : 0 < β) (h1 : β < 1) : JacobiAbel.Lreal d β = 0 ↔ JacobiAbel.Lreal d (1 - β) = 0 := by
  have h2 : (0:ℝ) < 1 - β := by linarith
  rw [← LFunction_ne_zero_iff d hd h0, ← LFunction_ne_zero_iff d hd h2,
    LFunction_complexCharacter_zero_iff d hd (by simpa using h0),
    LFunction_complexCharacter_zero_iff d hd (by simpa using h2)]
  exact LFunction_zero_iff_one_sub (DirichletCharacter.primitiveCharacter_isPrimitive _)
    (inv_primitiveCharacter d) h0 h1

end A343099.ZeroSymmetry

/-! ## 5. Axiom audit -/

#print axioms A343099.ZeroSymmetry.isQuadratic_complexCharacter
#print axioms A343099.ZeroSymmetry.inv_primitiveCharacter
#print axioms A343099.ZeroSymmetry.completedLFunction_eq_zero_iff
#print axioms A343099.ZeroSymmetry.LFunction_zero_one_sub
#print axioms A343099.ZeroSymmetry.LFunction_zero_iff_one_sub
#print axioms A343099.ZeroSymmetry.LFunction_complexCharacter_zero_iff
#print axioms A343099.ZeroSymmetry.Lreal_zero_iff_one_sub

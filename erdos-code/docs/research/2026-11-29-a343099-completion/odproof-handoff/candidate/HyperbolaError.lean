import FiniteHyperbola
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith

namespace A343099.HyperbolaError

open scoped BigOperators
open FiniteHyperbola (partialFirst)

private theorem div_floor (x : ℝ) {m : ℕ} (hm : m ≠ 0) :
    ⌊x⌋₊ / m = ⌊x / (m : ℝ)⌋₊ := by
  have he : x / (m : ℝ) * (m : ℝ) = x := div_mul_cancel₀ _ (by exact_mod_cast hm)
  simpa only [he] using Nat.mul_cast_floor_div_cancel hm (x / (m : ℝ))

private theorem cuts {x u : ℝ} (hx : 0 < x) (hu : 0 < u) :
    let N := ⌊x⌋₊
    let U := ⌊u⌋₊
    let V := ⌊x/u⌋₊
    U*V ≤ N ∧ N < (U+1)*(V+1) := by
  dsimp only
  have hdiv : 0 < x/u := div_pos hx hu
  have he : u*(x/u) = x := by field_simp
  constructor
  · apply (Nat.le_floor_iff hx.le).mpr
    push_cast
    exact (mul_le_mul (Nat.floor_le hu.le) (Nat.floor_le hdiv.le) (by positivity) hu.le).trans_eq he
  · have h : x < ((⌊u⌋₊ : ℝ)+1)*((⌊x/u⌋₊ : ℝ)+1) := by
      calc
        x = u*(x/u) := he.symm
        _ < _ := mul_lt_mul (Nat.lt_floor_add_one u) (Nat.lt_floor_add_one (x/u)).le
          hdiv (by positivity)
    exact_mod_cast (Nat.floor_le hx.le).trans_lt h

/-- The optimized error bound from the ordered Abel tail at the real cut. -/
theorem bound_from_abel_tail (f : ℕ → ℤ) {d x ell I : ℝ} (hd : 0 < d) (hx : d ≤ x)
    (hf : ∀ n, |(f n : ℝ)| ≤ 1)
    (hs : ∀ n, |(partialFirst f n : ℝ)| ≤ d/2)
    (htail : let u := Real.sqrt (d*x)
      ell = (∑ m ∈ Finset.Icc 1 ⌊u⌋₊, (f m : ℝ)/(m : ℝ)) -
        (partialFirst f ⌊u⌋₊ : ℝ)/u + I)
    (hI : |I| ≤ (d/2) / Real.sqrt (d*x)) :
    |(FiniteConvolution.partialCoeff f ⌊x⌋₊ : ℝ) - x*ell| ≤ 2*Real.sqrt (d*x)+d/2 := by
  let u := Real.sqrt (d*x)
  let N := ⌊x⌋₊
  let U := ⌊u⌋₊
  let V := ⌊x/u⌋₊
  let C := (partialFirst f U : ℝ)
  let R := ∑ m ∈ Finset.Icc 1 U, (((N / m : ℕ) : ℝ) - x/(m : ℝ)) * (f m : ℝ)
  let P := ∑ j ∈ Finset.Icc 1 V, (partialFirst f (N/j) : ℝ)
  have hx0 : 0 < x := hd.trans_le hx
  have hu : 0 < u := Real.sqrt_pos.2 (mul_pos hd hx0)
  have hu2 : u^2 = d*x := Real.sq_sqrt (by positivity)
  obtain ⟨hrect,hcut⟩ := cuts hx0 hu
  have hdisc := FiniteHyperbola.partialCoeff_sub_overlap f hrect hcut
  change ell = (∑ m ∈ Finset.Icc 1 U, (f m : ℝ)/(m : ℝ)) - C/u + I at htail
  have hdiscR : (FiniteConvolution.partialCoeff f N : ℝ) =
      (∑ m ∈ Finset.Icc 1 U, ((N / m : ℕ) : ℝ) * (f m : ℝ)) + P - (V : ℝ)*C := by
    have hcast := congrArg (fun y : ℤ => (y : ℝ)) hdisc
    push_cast at hcast
    exact hcast
  have hfirst :
      (∑ m ∈ Finset.Icc 1 U, ((N / m : ℕ) : ℝ) * (f m : ℝ)) =
        R + x*(∑ m ∈ Finset.Icc 1 U, (f m : ℝ)/(m : ℝ)) := by
    unfold R
    rw [Finset.mul_sum, ← Finset.sum_add_distrib]
    apply Finset.sum_congr rfl
    intro m _
    ring
  have hE : (FiniteConvolution.partialCoeff f N : ℝ) - x*ell =
      R + P + (x/u-(V : ℝ))*C - x*I := by
    rw [hdiscR, hfirst, htail]
    ring
  have hR : |R| ≤ (U : ℝ) := by
    calc
      |R| ≤ ∑ m ∈ Finset.Icc 1 U, |(((N / m : ℕ) : ℝ) - x/(m : ℝ)) * (f m : ℝ)| :=
        Finset.abs_sum_le_sum_abs _ _
      _ ≤ ∑ _ ∈ Finset.Icc 1 U, (1 : ℝ) := by
        apply Finset.sum_le_sum
        intro m hm
        have hm0 : m ≠ 0 := by have := (Finset.mem_Icc.mp hm).1; omega
        have hq0 : 0 ≤ x/(m : ℝ) := by positivity
        have hfloor : |((⌊x/(m : ℝ)⌋₊ : ℕ) : ℝ) - x/(m : ℝ)| ≤ 1 := by
          rw [abs_of_nonpos (sub_nonpos.mpr (Nat.floor_le hq0))]
          linarith only [Nat.lt_floor_add_one (x/(m : ℝ))]
        change |(((⌊x⌋₊ / m : ℕ) : ℝ) - x/(m : ℝ)) * (f m : ℝ)| ≤ 1
        rw [div_floor x hm0, abs_mul]
        exact (mul_le_mul hfloor (hf m) (abs_nonneg _) (by positivity)).trans_eq (one_mul _)
      _ = (U : ℝ) := by simp [Nat.card_Icc]
  have hP : |P| ≤ (V : ℝ)*(d/2) := calc
    |P| ≤ ∑ j ∈ Finset.Icc 1 V, |(partialFirst f (N/j) : ℝ)| := Finset.abs_sum_le_sum_abs _ _
    _ ≤ ∑ _ ∈ Finset.Icc 1 V, d/2 := Finset.sum_le_sum (fun j _ => hs (N/j))
    _ = _ := by simp [Nat.card_Icc, nsmul_eq_mul]
  have hV : (V : ℝ) ≤ x/u := Nat.floor_le (by positivity)
  have hC : |(x/u-(V : ℝ))*C| ≤ (x/u-(V : ℝ))*(d/2) := by
    rw [abs_mul, abs_of_nonneg (sub_nonneg.mpr hV)]
    exact mul_le_mul_of_nonneg_left (hs U) (sub_nonneg.mpr hV)
  have hT : |x*I| ≤ x*((d/2)/u) := by
    rw [abs_mul, abs_of_pos hx0]
    exact mul_le_mul_of_nonneg_left hI hx0.le
  have hscale : x/u*d = u := calc
    _ = d*x/u := by ring
    _ = u := (div_eq_iff hu.ne').mpr (by nlinarith only [hu2])
  change |(FiniteConvolution.partialCoeff f N : ℝ) - x*ell| ≤ 2*u+d/2
  rw [hE]
  calc
    _ ≤ |R| + |P| + |(x/u-(V : ℝ))*C| + |x*I| :=
      (abs_sub _ _).trans (add_le_add
        ((abs_add_le _ _).trans (add_le_add (abs_add_le _ _) le_rfl)) le_rfl)
    _ ≤ 2*u+d/2 := by
      have hU : (U : ℝ) ≤ u := Nat.floor_le hu.le
      have he : x*((d/2)/u) = (x/u*d)/2 := by ring
      rw [he, hscale] at hT
      nlinarith only [hR, hP, hC, hT, hU, hscale, hd.le]

#print axioms bound_from_abel_tail

end A343099.HyperbolaError

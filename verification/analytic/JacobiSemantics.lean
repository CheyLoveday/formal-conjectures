import Mathlib

/-!
# A343099 / m6 : exact semantics of the recovered Jacobi coefficient

`Mathlib.jacobiSym a b` is the product of `legendreSym p a` over the prime
factors of `b` **with multiplicity**, for every `b : ℕ`; `jacobiSym.zero_right`
gives `J(a | 0) = 1`, and `legendreSym p a = quadraticChar (ZMod p) a`, so
`legendreSym 2 a` is the **trivial** character of `(Z/2)^*`: it is `1` for odd
`a` and `0` for even `a`.  In particular `jacobiSym` is *not* the Kronecker
symbol at even second argument.

Machine-checked consequences.

1. `jacobiSym_at_zero`: a Dirichlet series that starts at `n = 0` picks up a
   spurious `+1`.
2. `jacobiSym_two_of_odd`: for odd `d`, `J(d | 2) = 1`, whereas the primitive
   quadratic character `χ_{D_d}` has `χ_{D_d}(2) = (d|2) = ±1` when `D_d = d` is
   odd and `χ_{D_d}(2) = 0` when `D_d = 4d`.
3. `jacobiSym_sq_mul_of_coprime` / `jacobiSym_sq_mul_of_not_coprime`:
   `J(m² d | n) = J(d | n)` exactly when `gcd(m, n) = 1`, and `= 0` otherwise.
   So "square parts drop out of the recovered Jacobi coefficients" holds
   **only on the units** and is false in general (`sq_part_counterexample`):
   the Dirichlet series changes by the local factors `∏_{p | m}(1 - J(d|p)p^{-s})`.
4. `two_factor_values`: the resulting 2-adic multiplier
   `(1 - χ(2)·2^{-s})/(1 - J(d|2)·2^{-s})` equals `1`, `1/(1-2^{-s})` or
   `(1+2^{-s})/(1-2^{-s})`; at `s = 1` those are `1`, `2`, `3`.
   It is always positive (`two_factor_pos`), so the sign obligation
   `L_d(31/32) ≥ 0` is convention-independent, while the *value* is not.
-/

namespace A343099

open scoped NumberTheorySymbols

/-- `J(a | 0) = 1`. -/
theorem jacobiSym_at_zero (a : ℤ) : jacobiSym a 0 = 1 :=
  jacobiSym.zero_right a

/-- `legendreSym 2 a` is the trivial character at 2, so `J(d | 2) = 1` for odd `d`. -/
theorem jacobiSym_two_of_odd {d : ℤ} (hd : d % 2 ≠ 0) : jacobiSym d 2 = 1 := by
  have hd' : d % ((2 : ℕ) : ℤ) ≠ 0 := by simpa using hd
  have h0 : (0 : ℤ) ≤ d % ((2 : ℕ) : ℤ) := Int.emod_nonneg d (by norm_num)
  have h1 : d % ((2 : ℕ) : ℤ) < 2 := Int.emod_lt_of_pos d (by norm_num)
  have h2 : d % ((2 : ℕ) : ℤ) = 1 := by omega
  rw [jacobiSym.mod_left, h2]
  norm_num

/-- `J(d | 2) = 0` for even `d`. -/
theorem jacobiSym_two_of_even {d : ℤ} (hd : d % 2 = 0) : jacobiSym d 2 = 0 := by
  have hd' : d % ((2 : ℕ) : ℤ) = 0 := by simpa using hd
  rw [jacobiSym.mod_left, hd']
  norm_num

/-- Splitting off the square part: `J(m² d | n) = J(m | n)² * J(d | n)`. -/
theorem jacobiSym_sq_mul (m d : ℤ) (n : ℕ) :
    jacobiSym (m ^ 2 * d) n = jacobiSym m n ^ 2 * jacobiSym d n := by
  rw [jacobiSym.mul_left, jacobiSym.pow_left]

/-- On units the square part drops out. -/
theorem jacobiSym_sq_mul_of_coprime {m d : ℤ} {n : ℕ} [NeZero n]
    (h : m.gcd (n : ℤ) = 1) : jacobiSym (m ^ 2 * d) n = jacobiSym d n := by
  rw [jacobiSym_sq_mul]
  rcases jacobiSym.eq_one_or_neg_one (a := m) (b := n) h with h1 | h1 <;>
    rw [h1] <;> ring

/-- Off the units the square part kills the coefficient. -/
theorem jacobiSym_sq_mul_of_not_coprime {m d : ℤ} {n : ℕ} [NeZero n]
    (h : m.gcd (n : ℤ) ≠ 1) : jacobiSym (m ^ 2 * d) n = 0 := by
  rw [jacobiSym_sq_mul, (jacobiSym.eq_zero_iff_not_coprime (a := m) (b := n)).2 h]
  ring

/-- The unconditional claim fails: `m = 3`, `d = 5`, `n = 3` gives `0` versus `-1`. -/
theorem sq_part_counterexample :
    jacobiSym ((3 : ℤ) ^ 2 * 5) 3 = 0 ∧ jacobiSym (5 : ℤ) 3 = -1 := by
  constructor <;> norm_num

/-- Concrete values at `n = 2`, showing the loss of the supplementary law. -/
theorem two_values :
    jacobiSym (3 : ℤ) 2 = 1 ∧ jacobiSym (7 : ℤ) 2 = 1 ∧ jacobiSym (6 : ℤ) 2 = 0 := by
  refine ⟨by norm_num, by norm_num, by norm_num⟩

/-- **The 2-adic multiplier is positive for every real `s > 0`.**  Here `c` is
`χ_{D_d}(2) ∈ {-1, 0, 1}` and `j` is `J(d|2) ∈ {0, 1}`; the multiplier relating
`∑_n jacobiSym(d,n) n^{-s}` to `L(s, χ_{D_d})` is `(1 - c·t)/(1 - j·t)` with
`t = 2^{-s} ∈ (0,1)`. -/
theorem two_factor_pos {c : ℝ} {j : ℝ} (hc : |c| ≤ 1) (hj : j = 0 ∨ j = 1)
    {s : ℝ} (hs : 0 < s) :
    0 < (1 - c * (2 : ℝ) ^ (-s)) / (1 - j * (2 : ℝ) ^ (-s)) := by
  have ht0 : 0 < (2 : ℝ) ^ (-s) := Real.rpow_pos_of_pos (by norm_num) _
  have ht1 : (2 : ℝ) ^ (-s) < 1 := by
    rw [Real.rpow_lt_one_iff_of_pos (by norm_num : (0 : ℝ) < 2)]
    exact Or.inl ⟨by norm_num, by linarith⟩
  have hnum : 0 < 1 - c * (2 : ℝ) ^ (-s) := by
    have h₁ : c * (2 : ℝ) ^ (-s) ≤ |c| * (2 : ℝ) ^ (-s) :=
      mul_le_mul_of_nonneg_right (le_abs_self c) (le_of_lt ht0)
    have h₂ : |c| * (2 : ℝ) ^ (-s) ≤ 1 * (2 : ℝ) ^ (-s) :=
      mul_le_mul_of_nonneg_right hc (le_of_lt ht0)
    linarith
  have hden : 0 < 1 - j * (2 : ℝ) ^ (-s) := by
    rcases hj with h | h <;> rw [h] <;> nlinarith
  exact div_pos hnum hden

/-- At `s = 1` the three possible multipliers. -/
theorem two_factor_values :
    (1 - (1 : ℝ) * (2 : ℝ) ^ (-(1 : ℝ))) / (1 - 1 * (2 : ℝ) ^ (-(1 : ℝ))) = 1 ∧
    (1 - (0 : ℝ) * (2 : ℝ) ^ (-(1 : ℝ))) / (1 - 1 * (2 : ℝ) ^ (-(1 : ℝ))) = 2 ∧
    (1 - (-1 : ℝ) * (2 : ℝ) ^ (-(1 : ℝ))) / (1 - 1 * (2 : ℝ) ^ (-(1 : ℝ))) = 3 := by
  rw [Real.rpow_neg_one]
  norm_num

/-- The gap between the two constants of obligation (2). -/
theorem half_sub_288_625 : (1 : ℝ) / 2 - 288 / 625 = 49 / 1250 := by norm_num

/-- **The convention ambiguity dominates the constant question**: the spread
`2 = 3 - 1` of the `s = 1` multiplier is `2500/49 ≈ 51.02` times the gap
`1/2 - 288/625 = 49/1250`. -/
theorem convention_swamps_constant_gap :
    ((3 : ℝ) - 1) / ((1 : ℝ) / 2 - 288 / 625) = 2500 / 49 := by
  rw [half_sub_288_625]
  norm_num

theorem convention_exceeds_51 :
    (51 : ℝ) < ((3 : ℝ) - 1) / ((1 : ℝ) / 2 - 288 / 625) := by
  rw [convention_swamps_constant_gap]
  norm_num

/-- The 2-adic local factor is literally the geometric series
`∑_k (j · 2^{-s})^k`, hence `(1 - j · 2^{-s})⁻¹`; with `j = J(d|2) ∈ {0,1}`
this is the denominator of `two_factor_pos`. -/
theorem two_local_factor_series {j : ℝ} (hj : |j| ≤ 1) {s : ℝ} (hs : 0 < s) :
    (∑' k : ℕ, (j * (2 : ℝ) ^ (-s)) ^ k) = (1 - j * (2 : ℝ) ^ (-s))⁻¹ := by
  refine tsum_geometric_of_norm_lt_one ?_
  have ht0 : 0 < (2 : ℝ) ^ (-s) := Real.rpow_pos_of_pos (by norm_num) _
  have ht1 : (2 : ℝ) ^ (-s) < 1 := by
    rw [Real.rpow_lt_one_iff_of_pos (by norm_num : (0 : ℝ) < 2)]
    exact Or.inl ⟨by norm_num, by linarith⟩
  rw [Real.norm_eq_abs, abs_mul, abs_of_pos ht0]
  have h₁ : |j| * (2 : ℝ) ^ (-s) ≤ 1 * (2 : ℝ) ^ (-s) :=
    mul_le_mul_of_nonneg_right hj (le_of_lt ht0)
  linarith

end A343099

#print axioms A343099.jacobiSym_at_zero
#print axioms A343099.jacobiSym_two_of_odd
#print axioms A343099.jacobiSym_two_of_even
#print axioms A343099.jacobiSym_sq_mul
#print axioms A343099.jacobiSym_sq_mul_of_coprime
#print axioms A343099.jacobiSym_sq_mul_of_not_coprime
#print axioms A343099.sq_part_counterexample
#print axioms A343099.two_values
#print axioms A343099.two_local_factor_series
#print axioms A343099.two_factor_pos
#print axioms A343099.two_factor_values
#print axioms A343099.convention_swamps_constant_gap
#print axioms A343099.convention_exceeds_51

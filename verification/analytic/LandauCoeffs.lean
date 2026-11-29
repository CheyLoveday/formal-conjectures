/-
Landau coefficient nonnegativity for real Jacobi-symbol characters, plus the `p = 2` bridge
correction.

Context: swarm smx1yko1h, A343099 analytic sign work package, member m7, direction d6.

The archived real-Abel route carries a nonvanishing / sign premise for `L_d` on `[31/32,1)`.
The classical route to the `s = 1` end of that premise is Landau's argument: for a real
nonprincipal character `χ`, the Dirichlet series of `ζ(s)·L(s,χ)` has coefficients
`a_n = ∑_{e ∣ n} χ(e) ≥ 0`.  This file machine-checks that arithmetical input, both abstractly
and for the coefficient system `n ↦ J(d | n)` that the archived files build from Mathlib's
`jacobiSym`.

It also records the `p = 2` subtlety that any L-function equality bridge has to carry:
Mathlib's `legendreSym 2` is `quadraticChar (ZMod 2)`, so `jacobiSym d 2 = 1` for odd `d`,
which is *not* the Kronecker `±1 mod 8` value. Consequently the coefficient series and the
L-function of the discriminant character differ by the single Euler factor
`(1 - χ_D(2) 2^{-s}) / (1 - 2^{-s})`, and `one_sub_mul_rpow_two_pos` shows that this factor is
strictly positive for every real `s > 0`: signs and zeros at real `s > 0` are unaffected.

No `sorry`, no custom axiom, no `native_decide`.  Axioms printed at the end.
-/
import Mathlib

namespace LandauCoeffs

open ArithmeticFunction Finset

theorem geom_sum_nonneg_of_trichotomy {x : ℤ} (hx : x = 0 ∨ x = 1 ∨ x = -1) (k : ℕ) :
    0 ≤ ∑ i ∈ range (k + 1), x ^ i := by
  rcases hx with h0 | h1 | hm
  · subst h0
    rw [Finset.sum_eq_single 0]
    · simp
    · intro i _ hi
      rw [zero_pow hi]
    · intro h
      simp at h
  · subst h1
    simp only [one_pow, Finset.sum_const, Finset.card_range, nsmul_eq_mul, mul_one, Nat.cast_add,
      Nat.cast_one]
    positivity
  · subst hm
    rw [neg_one_geom_sum]
    split <;> norm_num

theorem mul_zeta_apply_nonneg (f : ArithmeticFunction ℤ) (hf : f.IsMultiplicative)
    (hpp : ∀ p k : ℕ, p.Prime → 0 ≤ ∑ i ∈ range (k + 1), f (p ^ i)) :
    ∀ n : ℕ, 0 ≤ (f * (ArithmeticFunction.zeta : ArithmeticFunction ℤ)) n := by
  intro n
  rcases eq_or_ne n 0 with rfl | hn
  · simp
  have hz : (ArithmeticFunction.zeta : ArithmeticFunction ℤ).IsMultiplicative :=
    ArithmeticFunction.isMultiplicative_zeta.natCast
  have hg : (f * (ArithmeticFunction.zeta : ArithmeticFunction ℤ)).IsMultiplicative :=
    hf.mul hz
  rw [IsMultiplicative.multiplicative_factorization _ hg hn]
  refine Finset.prod_nonneg fun p hp => ?_
  have hpprime : p.Prime := Nat.prime_of_mem_primeFactors (by
    rwa [← Nat.support_factorization])
  show 0 ≤ (f * (ArithmeticFunction.zeta : ArithmeticFunction ℤ)) (p ^ n.factorization p)
  rw [ArithmeticFunction.coe_mul_zeta_apply, Nat.sum_divisors_prime_pow hpprime]
  exact hpp p (n.factorization p) hpprime

def jacobiAF (d : ℤ) : ArithmeticFunction ℤ :=
  ⟨fun n => if n = 0 then 0 else jacobiSym d n, rfl⟩

theorem jacobiAF_apply_ne {d : ℤ} {n : ℕ} (hn : n ≠ 0) : jacobiAF d n = jacobiSym d n :=
  if_neg hn

@[simp] theorem jacobiAF_apply_zero (d : ℤ) : jacobiAF d 0 = 0 := rfl

@[simp] theorem jacobiAF_apply_one (d : ℤ) : jacobiAF d 1 = 1 := by
  rw [jacobiAF_apply_ne (by norm_num), jacobiSym.one_right]

theorem jacobiAF_isMultiplicative (d : ℤ) : (jacobiAF d).IsMultiplicative := by
  refine (IsMultiplicative.iff_ne_zero).mpr ⟨by simp, ?_⟩
  intro m n hm hn _
  rw [jacobiAF_apply_ne (mul_ne_zero hm hn), jacobiAF_apply_ne hm, jacobiAF_apply_ne hn,
    jacobiSym.mul_right' d hm hn]

theorem jacobiAF_prime_pow (d : ℤ) {p : ℕ} (hp : p ≠ 0) (i : ℕ) :
    jacobiAF d (p ^ i) = jacobiSym d p ^ i := by
  rw [jacobiAF_apply_ne (pow_ne_zero i hp), jacobiSym.pow_right]

theorem jacobi_divisor_sum_nonneg (d : ℤ) (n : ℕ) :
    0 ≤ ∑ e ∈ n.divisors, jacobiSym d e := by
  rcases eq_or_ne n 0 with rfl | hn
  · simp
  have key : (jacobiAF d * (ArithmeticFunction.zeta : ArithmeticFunction ℤ)) n
      = ∑ e ∈ n.divisors, jacobiSym d e := by
    rw [ArithmeticFunction.coe_mul_zeta_apply]
    exact Finset.sum_congr rfl fun e he => jacobiAF_apply_ne (Nat.pos_of_mem_divisors he).ne'
  rw [← key]
  refine mul_zeta_apply_nonneg (jacobiAF d) (jacobiAF_isMultiplicative d) ?_ n
  intro p k hp
  rw [Finset.sum_congr rfl (fun i _ => jacobiAF_prime_pow d (Nat.Prime.pos hp).ne' i)]
  exact geom_sum_nonneg_of_trichotomy (jacobiSym.trichotomy d p) k

theorem jacobi_divisor_sum_one (d : ℤ) : ∑ e ∈ (1 : ℕ).divisors, jacobiSym d e = 1 := by
  simp [jacobiSym.one_right]


/-! ### The `p = 2` bridge correction

Mathlib's `legendreSym 2` is `quadraticChar (ZMod 2)`, hence `jacobiSym d 2 = 1` for odd `d`.
A genuine quadratic character `χ_D` attached to the squarefree core has `χ_D(2) ∈ {0, ±1}`
instead, so the coefficient series `∑ J(d|n) n^{-s}` and `L(s, χ_D)` differ exactly by the
Euler factor `(1 - χ_D(2) 2^{-s}) / (1 - j 2^{-s})`, which is positive for every real `s > 0`.
These two lemmas record the two halves of that statement that are purely formal. -/

/-- `jacobiSym d 2 = 1` for odd `d`: Mathlib's `p = 2` convention (`legendreSym 2` is
`quadraticChar (ZMod 2)`), which is what makes the `p = 2` Euler factor of §3 necessary. -/
theorem jacobiSym_two_of_odd {d : ℤ} (hd : Odd d) : jacobiSym d 2 = 1 := by
  have h : jacobiSym d 2 = jacobiSym 1 2 := by
    rw [jacobiSym.mod_left, jacobiSym.mod_left]
    congr 1
    obtain ⟨k, rfl⟩ := hd
    omega
  rw [h, jacobiSym.one_left]

/-- The correction factor `1 - ε·2^{-s}` is positive for real `s > 0` and `ε ∈ {0, ±1}`:
so passing between the Jacobi coefficient series and the character L-function does not change
signs or create zeros. -/
theorem one_sub_mul_rpow_two_pos {ε : ℤ} (hε : ε = 0 ∨ ε = 1 ∨ ε = -1) {s : ℝ} (hs : 0 < s) :
    (0 : ℝ) < 1 - (ε : ℝ) * (2 : ℝ) ^ (-s) := by
  have hlog : (0 : ℝ) < Real.log 2 := Real.log_pos (by norm_num)
  have h2 : (2 : ℝ) ^ (-s) < 1 := by
    rw [Real.rpow_def_of_pos (by norm_num : (0 : ℝ) < 2), Real.exp_lt_one_iff]
    nlinarith
  have h2pos : (0 : ℝ) < (2 : ℝ) ^ (-s) := Real.rpow_pos_of_pos (by norm_num) _
  rcases hε with rfl | rfl | rfl
  · norm_num
  · rw [Int.cast_one, one_mul]; linarith
  · rw [Int.cast_neg, Int.cast_one, neg_mul, sub_neg_eq_add]
    linarith

/-- **From coefficients to a positive value.** A Dirichlet series with nonnegative coefficients
and a positive first coefficient is strictly positive wherever it converges. This is the
`(1,∞)` positivity step of Landau's argument: `ζ(σ)·L(σ,χ) > 0` for `σ > 1`. -/
theorem tsum_pos_of_nonneg_of_pos_one {a : ℕ → ℝ} (ha : ∀ n, 0 ≤ a n) (ha1 : 0 < a 1)
    {σ : ℝ} (hs : Summable fun n : ℕ => a n * (n : ℝ) ^ (-σ)) :
    0 < ∑' n : ℕ, a n * (n : ℝ) ^ (-σ) := by
  have hnonneg : ∀ i ∉ ({1} : Finset ℕ), 0 ≤ a i * (i : ℝ) ^ (-σ) := by
    intro i _
    exact mul_nonneg (ha i) (Real.rpow_nonneg (Nat.cast_nonneg i) _)
  have hle := hs.sum_le_tsum ({1} : Finset ℕ) hnonneg
  have hone : ∑ i ∈ ({1} : Finset ℕ), a i * (i : ℝ) ^ (-σ) = a 1 := by
    simp
  rw [hone] at hle
  exact lt_of_lt_of_le ha1 hle

-- The coefficient behaviour at the prime 2 (note: `legendreSym 2` is `quadraticChar (ZMod 2)`,
-- so it is `1` on odd integers, NOT the Kronecker `±1 mod 8` value).
-- Values pinned by evaluation (no proof term; this is a computation, not a `decide` proof):
-- Mathlib's `legendreSym 2` is `quadraticChar (ZMod 2)`, i.e. `1` on odd integers,
-- so `jacobiSym d 2 = 1` for odd `d` (the p = 2 Euler factor of the character is *not* used).
#eval jacobiSym 7 2
#eval jacobiSym 11 2
#eval jacobiSym 3 2
#eval jacobiSym 5 2
#eval jacobiSym 2 3
#eval jacobiSym 7 4
#eval jacobiSym 11 8
#eval jacobiSym 11 16

end LandauCoeffs

#print axioms LandauCoeffs.geom_sum_nonneg_of_trichotomy
#print axioms LandauCoeffs.mul_zeta_apply_nonneg
#print axioms LandauCoeffs.jacobi_divisor_sum_nonneg
#print axioms LandauCoeffs.jacobi_divisor_sum_one
#print axioms LandauCoeffs.tsum_pos_of_nonneg_of_pos_one
#print axioms LandauCoeffs.jacobiSym_two_of_odd
#print axioms LandauCoeffs.one_sub_mul_rpow_two_pos

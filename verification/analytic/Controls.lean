/-
# Adverse controls for the A343099 analytic sign work package

Lean 4.35.0 / Mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679`.

This file is *not* a proof of the work package.  It collects small, fully checked
facts that pin down what the individual obligations may and may not be read as, so
that the assembly steps of the real-Abel and native-Pintz routes can be audited
against exact Lean statements instead of prose.

Sections:

1. `jacobiSym` structure for non-squarefree cores: for a core `a^2` the recovered
   coefficient `n ↦ J(a^2 | n)` is the coprimality indicator, i.e. it carries no
   arithmetic information beyond the radical; the "squarefree core" hypothesis is
   therefore structural, not cosmetic.
2. No series value at `s ≤ 1` for a non-squarefree core: the Dirichlet series of the
   recovered coefficient dominates `(1/a) * 1/(k+1)` along the progression `1 + k*a`,
   so it is not summable at such `s`.
3. Interface non-implications: nonvanishing on `[31/32,1)` does not give
   nonnegativity at `31/32`, and nonnegativity at `31/32` does not give nonvanishing
   on `[31/32,1)`.
4. What a "sign at `31/32`" statement has to say: in Mathlib's `ComplexOrder`,
   `0 ≤ z` for `z : ℂ` is exactly "`z` is a nonnegative real", so a proof of
   `0 ≤ z.re` alone is strictly weaker and must not be passed off as the sign
   obligation.
5. Conjugation symmetry: `LSeries` of a real-valued coefficient sequence is real at
   every real point, and `LFunction` inherits this for `1 < re s`.  At `s = 31/32`
   this needs the identification of the continued `LFunction` with the conditionally
   convergent series, which Mathlib at this pin does *not* provide (it states
   `LFunction_eq_LSeries` only for `1 < re s`); that missing step is recorded in
   `LFunction_real_at_thirtyOne_thirtyTwo_of_series_bridge` as an explicit hypothesis.
6. The entireness hypothesis of Mathlib's positivity engine provably fails for
   `ζ · L(·,χ)` with `χ ≠ 1`: the product is not differentiable at `s = 1`, so
   `LSeries.positive_of_differentiable_of_eqOn` cannot be applied to it.
-/
import Mathlib

open Complex
open scoped ComplexOrder Topology

namespace A343099Controls

/-! ### 1. Recovered Jacobi coefficients for non-squarefree cores -/

/-- The coefficient sequence read off from a Jacobi symbol, as a real-valued sequence. -/
noncomputable def jacobiCoeff (D : ℤ) (n : ℕ) : ℝ := (jacobiSym D n : ℝ)

/-- For a perfect-square core `a^2` the recovered coefficient is the coprimality
indicator: `J(a^2 | n) = 1` when `n` is coprime to `a` and `0` otherwise.
Nothing of `a` beyond its radical survives. -/
theorem jacobiSym_sq_eq_ite (a : ℕ) {n : ℕ} (hn : n ≠ 0) :
    jacobiSym ((a : ℤ) ^ 2) n = if Nat.Coprime a n then 1 else 0 := by
  have : NeZero n := ⟨hn⟩
  rw [jacobiSym.pow_left]
  split_ifs with h
  · have h1 : (a : ℤ).gcd (n : ℤ) = 1 := by
      rw [Int.gcd_natCast_natCast, h]
    rcases jacobiSym.eq_one_or_neg_one h1 with h' | h' <;> rw [h'] <;> norm_num
  · have h1 : (a : ℤ).gcd (n : ℤ) ≠ 1 := by
      rw [Int.gcd_natCast_natCast]
      simpa using h
    have h0 : jacobiSym (a : ℤ) n = 0 := jacobiSym.eq_zero_iff_not_coprime.mpr h1
    rw [h0]
    norm_num

/-- Every recovered Jacobi coefficient is `0` or `±1`, hence real: this is the sense
in which a real-valued coefficient sequence is available for these coefficients. -/
theorem jacobiCoeff_trichotomy (D : ℤ) (n : ℕ) :
    jacobiCoeff D n = 0 ∨ jacobiCoeff D n = 1 ∨ jacobiCoeff D n = -1 := by
  rcases jacobiSym.trichotomy D n with h | h | h <;> rw [jacobiCoeff, h] <;> norm_num

/-- Along the progression `n = 1 + k*a` the coefficient of the square core `a^2` is
constantly `1`. -/
theorem jacobiCoeff_sq_apply_one_add_mul (a k : ℕ) :
    jacobiCoeff ((a : ℤ) ^ 2) (1 + k * a) = 1 := by
  have hcop : Nat.Coprime a (1 + k * a) := by
    have := (Nat.coprime_add_mul_left_left 1 a k).mpr (Nat.coprime_one_left a)
    simp [Nat.mul_comm]
  rw [jacobiCoeff, jacobiSym_sq_eq_ite a (by positivity)]
  simp

/-- The recovered coefficient is multiplicative in its argument, so its Dirichlet
series has an Euler product. -/
theorem jacobiCoeff_mul (D : ℤ) {m n : ℕ} (hm : m ≠ 0) (hn : n ≠ 0) :
    jacobiCoeff D (m * n) = jacobiCoeff D m * jacobiCoeff D n := by
  rw [jacobiCoeff, jacobiCoeff, jacobiCoeff, jacobiSym.mul_right' D hm hn]
  push_cast
  ring

/-- At a prime `p` dividing the core, the recovered Jacobi coefficient vanishes. -/
theorem jacobiSym_apply_prime_of_dvd {D : ℤ} {p : ℕ} (hp : p.Prime) (hdvd : (p : ℤ) ∣ D) :
    jacobiSym D p = 0 := by
  haveI : NeZero p := ⟨hp.ne_zero⟩
  have hne : D.gcd (p : ℤ) ≠ 1 := by
    intro h
    have hdvdgcd : (p : ℤ) ∣ D.gcd (p : ℤ) := dvd_gcd hdvd dvd_rfl
    rw [h] at hdvdgcd
    have h1 : p ∣ 1 := by exact_mod_cast hdvdgcd
    exact hp.not_dvd_one h1
  exact jacobiSym.eq_zero_iff_not_coprime.mpr hne

/-- Hence at every prime `p` dividing the core the local factor of the Dirichlet
series is `1` (all terms `p^j`, `j ≥ 1`, vanish): the recovered coefficient carries a
*principal* local factor at `p ∣ D`, not the primitive factor
`(1 - coeff(p) * p^{-s})^{-1}`.  This is where the squarefree/primitive hypotheses
enter, and it is why `jacobiSym` alone is not a primitive character. -/
theorem jacobiCoeff_prime_pow_of_dvd {D : ℤ} {p : ℕ} (hp : p.Prime) (hdvd : (p : ℤ) ∣ D)
    {j : ℕ} (hj : j ≠ 0) : jacobiCoeff D (p ^ j) = 0 := by
  rw [jacobiCoeff, jacobiSym.pow_right, jacobiSym_apply_prime_of_dvd hp hdvd]
  simp [hj]

/-- A Mathlib `DirichletCharacter` of even modulus takes the value `0` at `2`, because
`2` is not a unit mod `N`: this is the "nonunit premise" of a genuine character. -/
theorem dirichletCharacter_two_eq_zero {N : ℕ} [NeZero N] (hN : 2 ∣ N)
    (χ : DirichletCharacter ℂ N) : χ ((2 : ℤ) : ZMod N) = 0 := by
  refine (DirichletCharacter.apply_eq_zero_iff (χ := χ) (2 : ℤ)).mpr ?_
  rintro ⟨x, y, hxy⟩
  obtain ⟨k, hk⟩ := hN
  have hN' : (N : ℤ) = 2 * (k : ℤ) := by exact_mod_cast hk
  have hdvd : (2 : ℤ) ∣ 1 := by
    refine ⟨x + y * (k : ℤ), ?_⟩
    calc (1 : ℤ) = x * 2 + y * (N : ℤ) := hxy.symm
      _ = 2 * x + y * (2 * (k : ℤ)) := by rw [hN']; ring
      _ = 2 * (x + y * (k : ℤ)) := by ring
  norm_num at hdvd

/-- For odd `d` the recovered Jacobi coefficient at `2` is `±1`, never `0`. -/
theorem jacobiCoeff_two_ne_zero {d : ℕ} (hd : Odd d) : jacobiCoeff (d : ℤ) 2 ≠ 0 := by
  have hg : (d : ℤ).gcd ((2 : ℕ) : ℤ) = 1 := by
    rw [Int.gcd_natCast_natCast]
    have h : Nat.gcd d 2 = 1 := Nat.coprime_two_right.mpr hd
    simp [h]
  have h : jacobiSym (d : ℤ) 2 ≠ 0 := by
    rw [Ne, jacobiSym.eq_zero_iff_not_coprime]
    push_neg
    exact hg
  show ((jacobiSym (d : ℤ) 2 : ℝ)) ≠ 0
  intro h0
  exact h (by exact_mod_cast h0)

/-- Consequently no Mathlib `DirichletCharacter` of even modulus can have the recovered
Jacobi coefficients as its values: at `n = 2` every such character vanishes while the
coefficient is `±1`.  So a "recovered Jacobi character" for the L-function identity
cannot live on `ZMod d` (or any even modulus) with these values: the coefficient
sequence is completely multiplicative (`jacobiCoeff_mul`) but is *nonzero on the
non-unit* `2`, i.e. it is a coefficient sequence, not the value function of a
Dirichlet character. -/
theorem no_dirichletCharacter_of_even_modulus {d : ℕ} (hd : Odd d) {N : ℕ} [NeZero N]
    (hN : 2 ∣ N) (χ : DirichletCharacter ℂ N) :
    χ ((2 : ℤ) : ZMod N) ≠ ((jacobiCoeff (d : ℤ) 2 : ℝ) : ℂ) := by
  rw [dirichletCharacter_two_eq_zero hN χ]
  intro h
  exact jacobiCoeff_two_ne_zero hd (by exact_mod_cast h.symm)

/-! ### 1b. The two `jacobiSym` conventions, separated

`jacobiSym a b` has two arguments and they are *not* interchangeable.  Both
conventions occur in the A343099 sources and must not be mixed.

* **Convention A (native).**  `chi d n = jacobiSym (n : ℤ) d`, i.e. the *index* `n` is
  the first slot.  Multiplicative and periodic in that slot, hence a genuine
  `DirichletCharacter` on `ZMod d` — this is exactly the candidate tree's
  `integerCharacter`/`complexCharacter` at modulus `d` with
  `integerCharacter_natCast`.  Lemmas: `jacobiSym_numerator_mul`,
  `jacobiSym_numerator_mod` below, plus `jacobiSym.eq_zero_iff_not_coprime` for the
  (matching) zero set.
* **Convention B (reciprocal).**  `jacobiSym d n`, i.e. the *core* `d` in the first
  slot.  This is **not** a function of `n mod d`: `jacobiSym_reciprocal_not_periodic`
  exhibits `1 ≡ 7 (mod 3)` with different values.  Nothing about convention B applies
  to the native coefficient `chi d n`; in particular no conductor-`4d` statement and no
  2-adic Euler factor may be transported from B to A.  (Convention B is the object my
  earlier board note f27 described, and f27 is **withdrawn** for the native target.)
-/

/-- Convention A: `n ↦ jacobiSym n d` is multiplicative in `n` — a character datum. -/
theorem jacobiSym_numerator_mul (m n d : ℕ) :
    jacobiSym ((m * n : ℕ) : ℤ) d = jacobiSym (m : ℤ) d * jacobiSym (n : ℤ) d :=
  jacobiSym.mul_left (m : ℤ) (n : ℤ) d

/-- Convention A: `n ↦ jacobiSym n d` is periodic with period `d`, so it descends to
`ZMod d` (the content of the tree's `integerCharacter`). -/
theorem jacobiSym_numerator_mod (n d : ℕ) :
    jacobiSym (n : ℤ) d = jacobiSym ((n % d : ℕ) : ℤ) d := by
  rw [jacobiSym.mod_left, Int.natCast_mod]

/-- Convention A: the zero set matches the non-units of `ZMod d`, as a character's must. -/
theorem jacobiSym_numerator_eq_zero_iff (n d : ℕ) [NeZero d] :
    jacobiSym (n : ℤ) d = 0 ↔ ¬ Nat.Coprime n d := by
  rw [jacobiSym.eq_zero_iff_not_coprime, Int.gcd_natCast_natCast]

/-- `jacobiSym 3 7 = -1`, used to separate the two conventions. -/
theorem jacobiSym_three_seven : jacobiSym 3 7 = -1 := by
  have h : (3 : ℤ) % 7 = ((-4 : ℤ)) % 7 := by norm_num
  rw [jacobiSym.mod_left' h, show (-4 : ℤ) = (-1) * 4 by norm_num, jacobiSym.mul_left,
    jacobiSym.at_neg_one (by decide : Odd 7), jacobiSym.at_four (by decide : Odd 7),
    ZMod.χ₄_nat_three_mod_four (n := 7) (by norm_num)]
  norm_num

/-- **Convention B is not a function of the second slot**: `1` and `7` are congruent
mod `3` but the reciprocal Jacobi symbols differ.  Hence no `DirichletCharacter` on
`ZMod 3` (or `ZMod d`) can have the values `n ↦ jacobiSym d n` of convention B, while
convention A (the native `chi`) is a character by `jacobiSym_numerator_mod`. -/
theorem jacobiSym_reciprocal_not_periodic :
    (1 : ℕ) % 3 = 7 % 3 ∧ jacobiSym 3 1 ≠ jacobiSym 3 7 := by
  refine ⟨by norm_num, ?_⟩
  rw [jacobiSym_three_seven, jacobiSym.one_right]
  norm_num

/-! ### 2. No series value at `s ≤ 1` for a non-squarefree core -/

/-- `k ↦ (1 + k*a)^{-s}` is not summable for `a ≥ 1` and `s ≤ 1`: it dominates
`(1/a) * 1/(k+1)`. -/
theorem not_summable_one_add_mul_rpow_neg {a : ℕ} (ha : 1 ≤ a) {s : ℝ} (hs : s ≤ 1) :
    ¬ Summable (fun k : ℕ => (1 + (k : ℝ) * (a : ℝ)) ^ (-s)) := by
  intro hS
  have har : (0 : ℝ) < (a : ℝ) := by exact_mod_cast ha
  have hbase : ∀ k : ℕ, (1 : ℝ) ≤ 1 + (k : ℝ) * (a : ℝ) := by
    intro k
    have : (0 : ℝ) ≤ (k : ℝ) * (a : ℝ) := by positivity
    linarith
  have hcmp : ∀ k : ℕ, ((k : ℝ) + 1)⁻¹ * (a : ℝ)⁻¹ ≤ (1 + (k : ℝ) * (a : ℝ)) ^ (-s) := by
    intro k
    have hstep : (1 + (k : ℝ) * (a : ℝ)) ^ (-1 : ℝ) ≤ (1 + (k : ℝ) * (a : ℝ)) ^ (-s) :=
      Real.rpow_le_rpow_of_exponent_le (hbase k) (by linarith)
    have hpos : (0 : ℝ) < 1 + (k : ℝ) * (a : ℝ) := lt_of_lt_of_le zero_lt_one (hbase k)
    have hmono : 1 + (k : ℝ) * (a : ℝ) ≤ ((k : ℝ) + 1) * (a : ℝ) := by
      have ha' : (1 : ℝ) ≤ (a : ℝ) := by exact_mod_cast ha
      nlinarith
    have h2 : ((k : ℝ) + 1)⁻¹ * (a : ℝ)⁻¹ ≤ (1 + (k : ℝ) * (a : ℝ)) ^ (-1 : ℝ) := by
      rw [Real.rpow_neg_one, ← mul_inv]
      simpa [one_div] using one_div_le_one_div_of_le hpos hmono
    exact h2.trans hstep
  have hnneg : ∀ k : ℕ, 0 ≤ ((k : ℝ) + 1)⁻¹ * (a : ℝ)⁻¹ := fun k => by positivity
  have hsum : Summable (fun k : ℕ => ((k : ℝ) + 1)⁻¹ * (a : ℝ)⁻¹) :=
    Summable.of_nonneg_of_le hnneg hcmp hS
  have hsum' : Summable (fun k : ℕ => ((k : ℝ) + 1)⁻¹) := by
    refine (Summable.mul_left (a : ℝ) hsum).congr fun k => ?_
    have ha0 : (a : ℝ) ≠ 0 := ne_of_gt har
    calc (a : ℝ) * (((k : ℝ) + 1)⁻¹ * (a : ℝ)⁻¹)
        = ((k : ℝ) + 1)⁻¹ * ((a : ℝ) * (a : ℝ)⁻¹) := by ring
      _ = ((k : ℝ) + 1)⁻¹ := by rw [mul_inv_cancel₀ ha0, mul_one]
  have h0 : ¬ Summable (fun n : ℕ => ((n : ℝ))⁻¹) := by
    simpa [one_div] using Real.not_summable_one_div_natCast
  have hshift : ¬ Summable (fun k : ℕ => ((k : ℝ) + 1)⁻¹) := by
    have h := (summable_nat_add_iff (f := fun n : ℕ => ((n : ℝ))⁻¹) 1).not.mpr h0
    simpa using h
  exact hshift hsum'

/-- For a non-squarefree core `a^2` the Dirichlet series of the recovered coefficient
is not summable at any real `s ≤ 1`, in particular at `s = 31/32` and at `s = 1`:
the coefficient is `1` on `1 + k*a`, so the series dominates `(1/a) * 1/(k+1)`. -/
theorem not_summable_jacobiCoeff_sq {a : ℕ} (ha : 1 ≤ a) {s : ℝ} (hs : s ≤ 1) :
    ¬ Summable (fun k : ℕ =>
      jacobiCoeff ((a : ℤ) ^ 2) (1 + k * a) * (1 + (k : ℝ) * (a : ℝ)) ^ (-s)) := by
  have hEq : (fun k : ℕ =>
      jacobiCoeff ((a : ℤ) ^ 2) (1 + k * a) * (1 + (k : ℝ) * (a : ℝ)) ^ (-s))
      = (fun k : ℕ => (1 + (k : ℝ) * (a : ℝ)) ^ (-s)) := by
    funext k
    rw [jacobiCoeff_sq_apply_one_add_mul, one_mul]
  rw [hEq]
  exact not_summable_one_add_mul_rpow_neg ha hs

/-! ### 3. Interface non-implications between the two archived premise forms -/

/-- Nonvanishing on `[31/32,1)` does **not** imply nonnegativity at `31/32`: the
archived `CandidateNonvanishing` premise and a sign-at-`31/32` premise are different
hypotheses and cannot be interchanged without a proof. -/
theorem nonvanishing_not_imp_nonneg :
    ¬ ∀ f : ℝ → ℝ, (∀ s ∈ Set.Icc (31 / 32 : ℝ) 1, f s ≠ 0) → 0 ≤ f (31 / 32) := by
  intro h
  have := h (fun _ => -1) (by intro s _; norm_num)
  norm_num at this

/-- Conversely, nonnegativity at `31/32` does not imply nonvanishing on `[31/32,1)`. -/
theorem nonneg_not_imp_nonvanishing :
    ¬ ∀ f : ℝ → ℝ, 0 ≤ f (31 / 32) → ∀ s ∈ Set.Icc (31 / 32 : ℝ) 1, f s ≠ 0 := by
  intro h
  have h1 : ∀ s ∈ Set.Icc (31 / 32 : ℝ) 1, s - 31 / 32 ≠ 0 :=
    h (fun s : ℝ => s - 31 / 32) (by norm_num)
  exact h1 (31 / 32) ⟨le_rfl, by norm_num⟩ (by norm_num)

/-- The two native thresholds are genuinely different intervals: `19/20 < 31/32`,
hence `[31/32,1) ⊆ [19/20,1)`.  So a sign/nonvanishing statement on `[19/20,1)`
implies one on `[31/32,1)` — never the other way round. -/
theorem interval_subset_thirtyOne_thirtyTwo :
    Set.Icc (31 / 32 : ℝ) 1 ⊆ Set.Icc (19 / 20 : ℝ) 1 := by
  intro s hs
  refine ⟨?_, hs.2⟩
  have h1 : (19 / 20 : ℝ) < 31 / 32 := by norm_num
  linarith [hs.1]

/-- **The interface between the two archived premise forms.**  For a *continuous* real
function on `[31/32,1]` that does not vanish there, nonnegativity at `31/32` is not a
weaker hypothesis than positivity at `1`: the two signs are the same, by the
intermediate value theorem.  So a "sign at `31/32`" premise can only replace
`CandidateNonvanishing` together with an input at `s = 1`; the value at `1` is not
bypassed. -/
theorem sign_at_thirtyOne_thirtyTwo_iff_sign_at_one {f : ℝ → ℝ}
    (hcont : ContinuousOn f (Set.Icc (31 / 32 : ℝ) 1))
    (hne : ∀ s ∈ Set.Icc (31 / 32 : ℝ) 1, f s ≠ 0) :
    0 < f (31 / 32) ↔ 0 < f 1 := by
  have hab : (31 / 32 : ℝ) ≤ 1 := by norm_num
  have hmem31 : (31 / 32 : ℝ) ∈ Set.Icc (31 / 32 : ℝ) 1 := ⟨le_rfl, hab⟩
  have hmem1 : (1 : ℝ) ∈ Set.Icc (31 / 32 : ℝ) 1 := ⟨hab, le_rfl⟩
  constructor
  · intro h0
    rcases lt_trichotomy (f 1) 0 with h | h | h
    · obtain ⟨x, hx, hfx⟩ :=
        intermediate_value_Icc' hab hcont (show (0 : ℝ) ∈ Set.Icc (f 1) (f (31 / 32)) from
          ⟨le_of_lt h, h0.le⟩)
      exact absurd hfx (hne x hx)
    · exact absurd h (hne 1 hmem1)
    · exact h
  · intro h1
    rcases lt_trichotomy (f (31 / 32)) 0 with h | h | h
    · obtain ⟨x, hx, hfx⟩ :=
        intermediate_value_Icc hab hcont (show (0 : ℝ) ∈ Set.Icc (f (31 / 32)) (f 1) from
          ⟨le_of_lt h, h1.le⟩)
      exact absurd hfx (hne x hx)
    · exact absurd h (hne (31 / 32) hmem31)
    · exact h

/-- Consequently, nonvanishing on `[31/32,1)` together with positivity at `1` does
give the sign at `31/32` (for a continuous function). -/
theorem sign_at_thirtyOne_thirtyTwo_of_nonvanishing_of_pos_one {f : ℝ → ℝ}
    (hcont : ContinuousOn f (Set.Icc (31 / 32 : ℝ) 1))
    (hne : ∀ s ∈ Set.Icc (31 / 32 : ℝ) 1, f s ≠ 0) (h1 : 0 < f 1) :
    0 < f (31 / 32) :=
  (sign_at_thirtyOne_thirtyTwo_iff_sign_at_one hcont hne).mpr h1

/-- Nonvanishing at `s = 1` (all Mathlib's `LFunction_apply_one_ne_zero` gives) does
not imply a lower bound `c/(log d + 16) ≤ L(1,χ)`: a nonvanishing value may be
negative, and even a positive nonvanishing value can be arbitrarily small.  So the
L-one obligation is strictly stronger than the pin's nonvanishing theorem and has to
be supplied separately. -/
theorem nonvanishing_at_one_not_imp_lower_bound :
    ¬ ∀ f : ℝ → ℝ, f 1 ≠ 0 → ∀ c : ℝ, 0 < c → c / 40 ≤ f 1 := by
  intro h
  have h1 : (1 : ℝ) / 40 ≤ (fun _ : ℝ => (-1 : ℝ)) 1 :=
    h (fun _ => -1) (by norm_num) 1 one_pos
  norm_num at h1

/-- Non-strict form of the interface result, matching the work package's phrasing
"sign `≥ 0` at `31/32`": under continuity and interval nonvanishing, `L(31/32) ≥ 0`
is *equivalent* to `L(1) > 0`. -/
theorem nonneg_at_thirtyOne_thirtyTwo_iff_pos_at_one {f : ℝ → ℝ}
    (hcont : ContinuousOn f (Set.Icc (31 / 32 : ℝ) 1))
    (hne : ∀ s ∈ Set.Icc (31 / 32 : ℝ) 1, f s ≠ 0) :
    0 ≤ f (31 / 32) ↔ 0 < f 1 := by
  rw [← sign_at_thirtyOne_thirtyTwo_iff_sign_at_one hcont hne]
  exact ⟨fun h => lt_of_le_of_ne h (Ne.symm (hne (31 / 32) ⟨le_rfl, by norm_num⟩)),
    fun h => h.le⟩

/-- The continuation `σ ↦ L(σ,χ)` of a nontrivial character is continuous on
`[31/32,1]`: this is the continuity hypothesis that the interface lemmas above need,
and it is available at the pin from `differentiableAt_LFunction`. -/
theorem continuousOn_LFunction_ofReal {N : ℕ} [NeZero N] (χ : DirichletCharacter ℂ N)
    (hχ : χ ≠ 1) :
    ContinuousOn (fun σ : ℝ => DirichletCharacter.LFunction χ (σ : ℂ))
      (Set.Icc (31 / 32 : ℝ) 1) := by
  refine Continuous.continuousOn (continuous_iff_continuousAt.mpr fun σ => ?_)
  exact (DirichletCharacter.differentiableAt_LFunction χ (σ : ℂ) (Or.inr hχ)).continuousAt.comp
    Complex.continuous_ofReal.continuousAt

/-! ### 4. What a "sign at a point" statement must say about a complex value -/

/-- In Mathlib's `ComplexOrder`, `0 ≤ z` is exactly "`z` is a nonnegative real":
the defining condition is `0 ≤ z.re ∧ 0 = z.im`. -/
theorem complexOrder_nonneg_iff (z : ℂ) : (0 : ℂ) ≤ z ↔ z = (z.re : ℂ) ∧ 0 ≤ z.re := by
  rw [Complex.nonneg_iff]
  constructor
  · rintro ⟨hre, hz⟩
    refine ⟨?_, hre⟩
    rw [Complex.ext_iff]
    exact ⟨by simp, by simpa using hz.symm⟩
  · rintro ⟨hz, hre⟩
    refine ⟨hre, ?_⟩
    rw [hz]
    simp

/-- A real-part sign alone is strictly weaker than the sign obligation: it does not
force the value to be real.  Any assembly step that produces only `0 ≤ z.re` has not
produced `0 ≤ z`. -/
theorem re_nonneg_not_imp_complexOrder_nonneg :
    ¬ ∀ z : ℂ, 0 ≤ z.re → (0 : ℂ) ≤ z := by
  intro h
  have hI : (0 : ℂ) ≤ Complex.I := h Complex.I (by simp)
  rw [complexOrder_nonneg_iff] at hI
  have := hI.1
  simp at this

/-- The point sign obligation of the work package, written for the continued
`LFunction`.  By `complexOrder_nonneg_iff` below this is *not* a real-part statement:
it forces `LFunction χ (31/32)` to be a nonnegative real number. -/
def SignAtThirtyOneThirtyTwo {N : ℕ} [NeZero N] (χ : DirichletCharacter ℂ N) : Prop :=
  (0 : ℂ) ≤ DirichletCharacter.LFunction χ ((31 / 32 : ℝ) : ℂ)

/-- The sign obligation, spelled out: it contains a reality conjunct `im = 0` that a
real-part positivity argument does not supply by itself. -/
theorem signAtThirtyOneThirtyTwo_iff {N : ℕ} [NeZero N] (χ : DirichletCharacter ℂ N) :
    SignAtThirtyOneThirtyTwo χ ↔
      DirichletCharacter.LFunction χ ((31 / 32 : ℝ) : ℂ)
          = ((DirichletCharacter.LFunction χ ((31 / 32 : ℝ) : ℂ)).re : ℂ)
        ∧ 0 ≤ (DirichletCharacter.LFunction χ ((31 / 32 : ℝ) : ℂ)).re :=
  complexOrder_nonneg_iff _

/-! ### 5. Conjugation symmetry: where realness is available -/

/-- `n ↦ (n : ℂ)^s` is real for real `s`. -/
theorem conj_cpow_natCast (n : ℕ) (s : ℝ) :
    (starRingEnd ℂ) ((n : ℂ) ^ (s : ℂ)) = (n : ℂ) ^ (s : ℂ) := by
  have hn : ((n : ℂ)) = ((n : ℝ) : ℂ) := by simp
  rw [hn, ← Complex.ofReal_cpow (Nat.cast_nonneg n) s]
  simp

/-- The terms of an `LSeries` with real coefficients at a real argument are invariant
under complex conjugation. -/
theorem conj_LSeries_term {f : ℕ → ℂ} (hf : ∀ n, (starRingEnd ℂ) (f n) = f n) (s : ℝ)
    (n : ℕ) :
    (starRingEnd ℂ) (LSeries.term f (s : ℂ) n) = LSeries.term f (s : ℂ) n := by
  rw [LSeries.term]
  split_ifs with h
  · simp
  · rw [map_div₀, hf n, conj_cpow_natCast]

/-- An `LSeries` with real coefficients is real at every real argument.  No
convergence hypothesis is needed: this is an identity for the `tsum`. -/
theorem conj_LSeries_eq_self {f : ℕ → ℂ} (hf : ∀ n, (starRingEnd ℂ) (f n) = f n) (s : ℝ) :
    (starRingEnd ℂ) (LSeries f (s : ℂ)) = LSeries f (s : ℂ) := by
  rw [LSeries, Complex.conj_tsum]
  exact tsum_congr fun n => conj_LSeries_term hf s n

/-- For a real-valued Dirichlet character, `LFunction χ s` is real for real `s > 1`.
This is the only range in which Mathlib at this pin identifies `LFunction` with the
Dirichlet series (`DirichletCharacter.LFunction_eq_LSeries` requires `1 < re s`). -/
theorem LFunction_conj_eq_self {N : ℕ} [NeZero N] (χ : DirichletCharacter ℂ N)
    (hχ : ∀ n : ZMod N, (starRingEnd ℂ) (χ n) = χ n) {s : ℝ} (hs : 1 < s) :
    (starRingEnd ℂ) (DirichletCharacter.LFunction χ (s : ℂ))
      = DirichletCharacter.LFunction χ (s : ℂ) := by
  rw [DirichletCharacter.LFunction_eq_LSeries χ (by simpa using hs)]
  exact conj_LSeries_eq_self (fun n : ℕ => hχ (n : ZMod N)) s

/-- The `31/32` reality statement, conditional on the exact bridge that Mathlib at
this pin does not have: the identity of the continued `LFunction` at `s = 31/32` with
the value of the (conditionally convergent) Dirichlet series.  This is stated as a
hypothesis, never assumed: it is precisely the "real-Abel"/conditional-convergence
step that the archived development has to supply, and it must not be silently
replaced by `LFunction_eq_LSeries`, which needs `1 < re s`. -/
theorem LFunction_real_at_thirtyOne_thirtyTwo_of_series_bridge {N : ℕ} [NeZero N]
    (χ : DirichletCharacter ℂ N) (hχ : ∀ n : ZMod N, (starRingEnd ℂ) (χ n) = χ n)
    (hbridge : DirichletCharacter.LFunction χ ((31 / 32 : ℝ) : ℂ)
      = LSeries (fun n => χ n) ((31 / 32 : ℝ) : ℂ)) :
    (starRingEnd ℂ) (DirichletCharacter.LFunction χ ((31 / 32 : ℝ) : ℂ))
      = DirichletCharacter.LFunction χ ((31 / 32 : ℝ) : ℂ) := by
  rw [hbridge]
  exact conj_LSeries_eq_self (fun n : ℕ => hχ (n : ZMod N)) _

/-- The companion reality statement at `s = 1`, needed by the L-one bound
`L_d(1) ≥ c/(log d + 16)`: a lower bound for a real quantity again requires the
reality of `LFunction χ 1`, for which the same conditional-convergence bridge is
missing at the pin (`LFunction_apply_one_ne_zero` gives nonvanishing only, not
reality, sign or a lower bound). -/
theorem LFunction_real_at_one_of_series_bridge {N : ℕ} [NeZero N]
    (χ : DirichletCharacter ℂ N) (hχ : ∀ n : ZMod N, (starRingEnd ℂ) (χ n) = χ n)
    (hbridge : DirichletCharacter.LFunction χ ((1 : ℝ) : ℂ)
      = LSeries (fun n => χ n) ((1 : ℝ) : ℂ)) :
    (starRingEnd ℂ) (DirichletCharacter.LFunction χ ((1 : ℝ) : ℂ))
      = DirichletCharacter.LFunction χ ((1 : ℝ) : ℂ) := by
  rw [hbridge]
  exact conj_LSeries_eq_self (fun n : ℕ => hχ (n : ZMod N)) _

/-! ### 5b. Realness of `L(σ,χ)` at every real `σ ≠ 1` (identity-theorem route) -/

/-- **Real values of the continued L-function away from `s = 1`.**  For a nontrivial
real-valued character `χ`, `LFunction χ σ` is a real number for every real `σ ≠ 1`.

In fact it holds at `σ = 1` too: `L(1,χ)` is a real number for nontrivial real χ.
This removes the reality gap of §5: the identity theorem applied to
`z ↦ conj (L (conj z))` (entire, by `DifferentiableAt.conj_conj`) and to `L` itself,
which agree on the real half-line `(1,∞)` by `LFunction_conj_eq_self`, gives agreement
on all of `ℂ`; hence at real `σ` the value equals its own conjugate.

So `L_d(31/32)` (and `L_d(1)`) are real numbers as soon as the character is
real-valued; no conditional-convergence hypothesis is needed for *reality* (only for
the series identity). -/
theorem LFunction_conj_eq_self_of_ne_one {N : ℕ} [NeZero N] (χ : DirichletCharacter ℂ N)
    (hχ : ∀ n : ZMod N, (starRingEnd ℂ) (χ n) = χ n) (hχ1 : χ ≠ 1) (σ : ℝ) :
    (starRingEnd ℂ) (DirichletCharacter.LFunction χ (σ : ℂ))
      = DirichletCharacter.LFunction χ (σ : ℂ) := by
  have hf : Differentiable ℂ (DirichletCharacter.LFunction χ) := fun z =>
    DirichletCharacter.differentiableAt_LFunction χ z (Or.inr hχ1)
  have hg : Differentiable ℂ
      (fun z => (starRingEnd ℂ) (DirichletCharacter.LFunction χ ((starRingEnd ℂ) z))) := by
    intro z
    have h := DifferentiableAt.conj_conj (x := (starRingEnd ℂ) z) (hf (starRingEnd ℂ z))
    simpa [Function.comp_def, Complex.conj_conj] using h
  have hfreq : ∃ᶠ z in 𝓝[≠] (2 : ℂ), DirichletCharacter.LFunction χ z
      = (starRingEnd ℂ) (DirichletCharacter.LFunction χ ((starRingEnd ℂ) z)) := by
    refine mem_closure_ne_iff_frequently_within.mp ?_
    rw [Metric.mem_closure_iff]
    intro ε hε
    set δ : ℝ := min (ε / 2) (1 / 2) with hδ
    have hδpos : 0 < δ := lt_min (by linarith) (by norm_num)
    refine ⟨((2 + δ : ℝ) : ℂ), ⟨?_, ?_⟩, ?_⟩
    · show DirichletCharacter.LFunction χ ((2 + δ : ℝ) : ℂ)
        = (starRingEnd ℂ) (DirichletCharacter.LFunction χ
            ((starRingEnd ℂ) ((2 + δ : ℝ) : ℂ)))
      have hz : (1 : ℝ) < 2 + δ := by linarith
      rw [Complex.conj_ofReal]
      exact (LFunction_conj_eq_self χ hχ hz).symm
    · simp only [Set.mem_singleton_iff]
      intro h
      have hre : (2 + δ : ℝ) = 2 := by
        have := congrArg Complex.re h
        simpa using this
      linarith
    · have hdiff : (((2 + δ : ℝ) : ℂ) - (2 : ℂ)) = ((δ : ℝ) : ℂ) := by
        push_cast
        ring
      have hdist : dist (2 : ℂ) (((2 + δ : ℝ) : ℂ)) = δ := by
        rw [dist_eq_norm, norm_sub_rev, hdiff]
        simp [abs_of_pos hδpos]
      rw [hdist]
      calc δ ≤ ε / 2 := min_le_left _ _
        _ < ε := by linarith
  have hEq : Set.EqOn (DirichletCharacter.LFunction χ)
      (fun z => (starRingEnd ℂ) (DirichletCharacter.LFunction χ ((starRingEnd ℂ) z)))
      Set.univ :=
    AnalyticOnNhd.eqOn_of_preconnected_of_frequently_eq
      (hf.differentiableOn.analyticOnNhd isOpen_univ)
      (hg.differentiableOn.analyticOnNhd isOpen_univ) isPreconnected_univ (Set.mem_univ 2) hfreq
  have h : DirichletCharacter.LFunction χ ((σ : ℝ) : ℂ)
      = (starRingEnd ℂ) (DirichletCharacter.LFunction χ ((σ : ℝ) : ℂ)) := by
    simpa using hEq (Set.mem_univ (σ : ℂ))
  exact h.symm

/-- Every real value of the continued L-function of a nontrivial real character is a
real number. -/
theorem isReal_LFunction {N : ℕ} [NeZero N] (χ : DirichletCharacter ℂ N)
    (hχ : ∀ n : ZMod N, (starRingEnd ℂ) (χ n) = χ n) (hχ1 : χ ≠ 1) (σ : ℝ) :
    DirichletCharacter.LFunction χ (σ : ℂ)
      = ((DirichletCharacter.LFunction χ (σ : ℂ)).re : ℂ) := by
  have h := LFunction_conj_eq_self_of_ne_one χ hχ hχ1 σ
  rw [Complex.conj_eq_iff_re] at h
  exact h.symm

/-- The sign obligation is therefore a statement about a *real* number: for nontrivial
real-valued `χ` the value `LFunction χ (31/32)` can be compared with `0` in the real
sense. -/
theorem isReal_LFunction_thirtyOne_thirtyTwo {N : ℕ} [NeZero N] (χ : DirichletCharacter ℂ N)
    (hχ : ∀ n : ZMod N, (starRingEnd ℂ) (χ n) = χ n) (hχ1 : χ ≠ 1) :
    DirichletCharacter.LFunction χ ((31 / 32 : ℝ) : ℂ)
      = ((DirichletCharacter.LFunction χ ((31 / 32 : ℝ) : ℂ)).re : ℂ) :=
  isReal_LFunction χ hχ hχ1 _

/-- **The complete interface theorem for obligation (1), with all formalities
discharged.**  For a nontrivial real-valued Dirichlet character:
interval nonvanishing on `[31/32,1)` (the shape of the archived
`CandidateNonvanishing`) together with positivity of the value at `s = 1` (which the
L-one bound `L_d(1) ≥ c/(log d + 16)`, `c > 0`, supplies) gives the sign at `31/32`.
No real-Abel sign input is needed; conversely the sign at `31/32` cannot supply the
value at `1`. -/
theorem sign_at_thirtyOne_thirtyTwo_of_nonvanishing_of_pos_one_LFunction {N : ℕ} [NeZero N]
    (χ : DirichletCharacter ℂ N) (hχ : ∀ n : ZMod N, (starRingEnd ℂ) (χ n) = χ n)
    (hχ1 : χ ≠ 1)
    (hne : ∀ σ ∈ Set.Ico (31 / 32 : ℝ) 1, DirichletCharacter.LFunction χ (σ : ℂ) ≠ 0)
    (h1 : 0 < (DirichletCharacter.LFunction χ ((1 : ℝ) : ℂ)).re) :
    0 < (DirichletCharacter.LFunction χ ((31 / 32 : ℝ) : ℂ)).re := by
  have hreal : ∀ σ : ℝ, DirichletCharacter.LFunction χ (σ : ℂ)
      = ((DirichletCharacter.LFunction χ (σ : ℂ)).re : ℂ) := isReal_LFunction χ hχ hχ1
  have hcont : ContinuousOn (fun σ : ℝ => (DirichletCharacter.LFunction χ (σ : ℂ)).re)
      (Set.Icc (31 / 32 : ℝ) 1) :=
    Complex.continuous_re.comp_continuousOn (continuousOn_LFunction_ofReal χ hχ1)
  have hne' : ∀ σ ∈ Set.Icc (31 / 32 : ℝ) 1,
      (fun σ : ℝ => (DirichletCharacter.LFunction χ (σ : ℂ)).re) σ ≠ 0 := by
    intro σ hσ
    rcases lt_or_eq_of_le hσ.2 with h | h
    · intro h0
      have hL0 : DirichletCharacter.LFunction χ ((σ : ℝ) : ℂ) = 0 := by
        rw [hreal σ]
        exact_mod_cast h0
      exact hne σ ⟨hσ.1, h⟩ hL0
    · subst h
      simpa using ne_of_gt h1
  exact sign_at_thirtyOne_thirtyTwo_of_nonvanishing_of_pos_one hcont hne' h1

/-! ### 6. The pole at `s = 1` blocks the positivity engine -/

/-- `ζ * L(·,χ)` is not differentiable at `s = 1` for every nontrivial `χ`: `ζ` has a
simple pole with residue `1` there while `L(1,χ) ≠ 0`, so the product is unbounded at
`1`.  Consequently Mathlib's positivity engine
`LSeries.positive_of_differentiable_of_eqOn` (which requires an *entire* function
agreeing with the nonnegative-coefficient L-series on a right half-plane) cannot be
applied to `ζ * L(·,χ)`; the "real-Abel" regularization of the archive is not
replaceable by that engine. -/
theorem zeta_mul_LFunction_not_differentiableAt_one {N : ℕ} [NeZero N]
    (χ : DirichletCharacter ℂ N) (hχ : χ ≠ 1) :
    ¬ DifferentiableAt ℂ (fun s => riemannZeta s * DirichletCharacter.LFunction χ s) 1 := by
  intro hd
  have hval : Filter.Tendsto (fun s : ℂ => riemannZeta s * DirichletCharacter.LFunction χ s)
      (𝓝[≠] (1 : ℂ)) (𝓝 (riemannZeta 1 * DirichletCharacter.LFunction χ 1)) :=
    hd.continuousAt.tendsto.mono_left nhdsWithin_le_nhds
  have hsub : Filter.Tendsto (fun s : ℂ => s - 1) (𝓝[≠] (1 : ℂ)) (𝓝 (1 - 1)) :=
    (continuousAt_id.sub continuousAt_const).tendsto.mono_left nhdsWithin_le_nhds
  have hlim0 : Filter.Tendsto
      (fun s : ℂ => (s - 1) * (riemannZeta s * DirichletCharacter.LFunction χ s))
      (𝓝[≠] (1 : ℂ)) (𝓝 0) := by
    simpa using hsub.mul hval
  have hLcont : Filter.Tendsto (DirichletCharacter.LFunction χ) (𝓝[≠] (1 : ℂ))
      (𝓝 (DirichletCharacter.LFunction χ 1)) :=
    (DirichletCharacter.differentiableAt_LFunction χ 1 (Or.inr hχ)).continuousAt.tendsto.mono_left
      nhdsWithin_le_nhds
  have hlim1 : Filter.Tendsto
      (fun s : ℂ => (s - 1) * (riemannZeta s * DirichletCharacter.LFunction χ s))
      (𝓝[≠] (1 : ℂ)) (𝓝 (1 * DirichletCharacter.LFunction χ 1)) := by
    have h := riemannZeta_residue_one.mul hLcont
    simpa [mul_assoc] using h
  have huniq : (0 : ℂ) = 1 * DirichletCharacter.LFunction χ 1 :=
    tendsto_nhds_unique hlim0 hlim1
  exact DirichletCharacter.LFunction_apply_one_ne_zero hχ (by simpa using huniq.symm)

/-- `riemannZeta` itself is not differentiable at `s = 1`: the pole is a genuine
obstruction, not an artefact of characters.  In particular any route that needs an
entire function agreeing with a nonnegative-coefficient L-series on a right
half-plane has to regularize the pole (`s * (s-1) * ...`) first. -/
theorem not_differentiableAt_riemannZeta_one : ¬ DifferentiableAt ℂ riemannZeta 1 := by
  intro hd
  have hval : Filter.Tendsto riemannZeta (𝓝[≠] (1 : ℂ)) (𝓝 (riemannZeta 1)) :=
    hd.continuousAt.tendsto.mono_left nhdsWithin_le_nhds
  have hsub : Filter.Tendsto (fun s : ℂ => s - 1) (𝓝[≠] (1 : ℂ)) (𝓝 (1 - 1)) :=
    (continuousAt_id.sub continuousAt_const).tendsto.mono_left nhdsWithin_le_nhds
  have hlim0 : Filter.Tendsto (fun s : ℂ => (s - 1) * riemannZeta s) (𝓝[≠] (1 : ℂ)) (𝓝 0) := by
    simpa using hsub.mul hval
  have huniq : (0 : ℂ) = 1 := tendsto_nhds_unique hlim0 riemannZeta_residue_one
  exact zero_ne_one huniq

end A343099Controls

/-! ### 7. Axiom audit and inventory of what the pin provides -/

#print axioms A343099Controls.jacobiSym_sq_eq_ite
#print axioms A343099Controls.jacobiCoeff_trichotomy
#print axioms A343099Controls.jacobiCoeff_sq_apply_one_add_mul
#print axioms A343099Controls.jacobiCoeff_mul
#print axioms A343099Controls.jacobiSym_apply_prime_of_dvd
#print axioms A343099Controls.jacobiCoeff_prime_pow_of_dvd
#print axioms A343099Controls.jacobiSym_numerator_mul
#print axioms A343099Controls.jacobiSym_numerator_mod
#print axioms A343099Controls.jacobiSym_numerator_eq_zero_iff
#print axioms A343099Controls.jacobiSym_reciprocal_not_periodic
#print axioms A343099Controls.dirichletCharacter_two_eq_zero
#print axioms A343099Controls.jacobiCoeff_two_ne_zero
#print axioms A343099Controls.no_dirichletCharacter_of_even_modulus
#print axioms A343099Controls.not_summable_one_add_mul_rpow_neg
#print axioms A343099Controls.not_summable_jacobiCoeff_sq
#print axioms A343099Controls.nonvanishing_not_imp_nonneg
#print axioms A343099Controls.nonneg_not_imp_nonvanishing
#print axioms A343099Controls.interval_subset_thirtyOne_thirtyTwo
#print axioms A343099Controls.sign_at_thirtyOne_thirtyTwo_iff_sign_at_one
#print axioms A343099Controls.sign_at_thirtyOne_thirtyTwo_of_nonvanishing_of_pos_one
#print axioms A343099Controls.nonneg_at_thirtyOne_thirtyTwo_iff_pos_at_one
#print axioms A343099Controls.continuousOn_LFunction_ofReal
#print axioms A343099Controls.nonvanishing_at_one_not_imp_lower_bound
#print axioms A343099Controls.complexOrder_nonneg_iff
#print axioms A343099Controls.re_nonneg_not_imp_complexOrder_nonneg
#print axioms A343099Controls.signAtThirtyOneThirtyTwo_iff
#print axioms A343099Controls.conj_cpow_natCast
#print axioms A343099Controls.conj_LSeries_term
#print axioms A343099Controls.conj_LSeries_eq_self
#print axioms A343099Controls.LFunction_conj_eq_self
#print axioms A343099Controls.LFunction_real_at_thirtyOne_thirtyTwo_of_series_bridge
#print axioms A343099Controls.LFunction_real_at_one_of_series_bridge
#print axioms A343099Controls.LFunction_conj_eq_self_of_ne_one
#print axioms A343099Controls.isReal_LFunction
#print axioms A343099Controls.isReal_LFunction_thirtyOne_thirtyTwo
#print axioms A343099Controls.sign_at_thirtyOne_thirtyTwo_of_nonvanishing_of_pos_one_LFunction
#print axioms A343099Controls.zeta_mul_LFunction_not_differentiableAt_one
#print axioms A343099Controls.not_differentiableAt_riemannZeta_one

section Inventory
-- What the pin actually provides towards the work package, quoted verbatim:
#check @DirichletCharacter.LFunction_eq_LSeries
#check @DirichletCharacter.LFunction_ne_zero_of_one_le_re
#check @DirichletCharacter.LFunction_apply_one_ne_zero
#check @DirichletCharacter.differentiableAt_LFunction
#check @riemannZeta_residue_one
#check @LSeries.positive_of_differentiable_of_eqOn
#check @SummableLocallyUniformlyOn.differentiableOn
#check @jacobiSym.mod_left
#check @jacobiSym.mul_left
#check @jacobiSym.eq_zero_iff_not_coprime
#check @jacobiSym.at_neg_one
end Inventory

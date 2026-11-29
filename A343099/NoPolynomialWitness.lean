import A343099.HalvedReduced
import A343099.Uniqueness
import A343099.InteriorReduction

/-!
# A343099: why the interior witness cannot come from a parametric formula

The open goal is `A343099.BadUpper.InteriorRepWitness`: every strictly interior
reduced primitive form `(a,b,c)` of discriminant `-n`, `n ≡ 3 (mod 8)`, must
produce pairwise distinct odd `0 < x < y < z` with `x² + y² + z² = n`, where
`n = 4ac - b²`.

A natural hope is that `x, y, z` are *explicit functions of `(a,b,c)`*: a
formula, possibly after a finite case split on linear inequalities satisfied by
`(a,b,c)`.  This file proves that **no such construction can exist**, not even
with polynomials of arbitrary degree in place of linear forms, and not even
after splitting into finitely many pieces indexed by an arbitrary function of
the data.

The reason is a signature obstruction.  For fixed odd `A, B` (e.g. `A = 3`,
`B = 1`, the smallest interior data) the discriminant relation reads
`n = 4Ac - B²`, a *linear* polynomial in `c`, while a sum of three squares of
polynomials in `c` has even degree and non-negative leading coefficient.  Here
we avoid all degree theory: a polynomial identity that holds for infinitely
many values of `c` holds for all `c`, and then it can be evaluated at a `c` for
which `4Ac - B² < 0`, where a sum of squares cannot be.

Consequences for the A343099 goal:

* the "explicit polynomial formula" family of approaches (including the
  `F(a,b,c) = (x,y,z)` cross-product ansatz with a finite case split on
  `|b| < a < c`) is *refuted*, so any proof of `InteriorRepWitness` must use a
  genuinely non-polynomial construction (Euclidean algorithm / division /
  a counting or existence theorem), not coefficient comparison;
* more precisely, the failure is not caused by the reduction inequalities
  `|b| < a < c` but by the shape of `4ac - b²` as a quadratic form of signature
  `(1,2)`: no sum of three squares of linear forms can equal it on any open
  cone of `(a,b,c)`.
-/

namespace A343099.InteriorWitness

open Polynomial

/-- **Core obstruction.**  Let `A ≠ 0` and `B` be fixed integers (the first two
coefficients of the interior form).  On an infinite set `S` of values of `c`,
the number `n = 4Ac - B²` cannot equal a sum of three squares of *polynomial*
functions of `c`.

Proof: the corresponding polynomial identity extends from the infinite set `S`
to every integer `c`; evaluating at a `c` with `4Ac - B² < 0` contradicts the
non-negativity of a sum of three squares. -/
theorem no_polynomial_identity_on_infinite_set (A B : ℤ) (hA : A ≠ 0)
    (P Q R : Polynomial ℤ) (S : Set ℤ) (hS : S.Infinite)
    (h : ∀ c ∈ S, 4 * A * c - B ^ 2 =
      (P.eval c) ^ 2 + (Q.eval c) ^ 2 + (R.eval c) ^ 2) :
    False := by
  -- the difference polynomial vanishes on `S`, hence everywhere
  have hT : P ^ 2 + Q ^ 2 + R ^ 2 - (Polynomial.C (4 * A) * Polynomial.X -
      Polynomial.C (B ^ 2)) = 0 := by
    apply Polynomial.eq_zero_of_infinite_isRoot
    apply Set.Infinite.mono _ hS
    intro c hc
    have h1 := h c hc
    show (P ^ 2 + Q ^ 2 + R ^ 2 - (Polynomial.C (4 * A) * Polynomial.X -
      Polynomial.C (B ^ 2))).eval c = 0
    simp only [Polynomial.eval_sub, Polynomial.eval_add,
      Polynomial.eval_pow, Polynomial.eval_mul, Polynomial.eval_C, Polynomial.eval_X]
    linarith
  -- evaluate at a point where the right-hand side is negative
  obtain ⟨c₀, hc₀⟩ : ∃ c : ℤ, 4 * A * c - B ^ 2 < 0 := by
    rcases lt_or_gt_of_ne hA.symm with hpos | hneg
    · exact ⟨-(B ^ 2 + 1), by nlinarith⟩
    · exact ⟨B ^ 2 + 1, by nlinarith⟩
  have hval : (P.eval c₀) ^ 2 + (Q.eval c₀) ^ 2 + (R.eval c₀) ^ 2
      = 4 * A * c₀ - B ^ 2 := by
    have hcongr := congrArg (Polynomial.eval c₀) hT
    simp only [Polynomial.eval_sub, Polynomial.eval_add, Polynomial.eval_pow,
      Polynomial.eval_mul, Polynomial.eval_C, Polynomial.eval_X, Polynomial.eval_zero] at hcongr
    linarith
  nlinarith [sq_nonneg (P.eval c₀), sq_nonneg (Q.eval c₀), sq_nonneg (R.eval c₀)]

/-- **No polynomial formula valid for all large `c`.**  Version phrased with an
explicit threshold, matching the shape in which a case analysis would produce
such a formula (all sufficiently large `c` lie in the interior region
`|b| < a < c`). -/
theorem no_polynomial_identity_above (A B : ℤ) (hA : A ≠ 0)
    (P Q R : Polynomial ℤ) (C : ℤ)
    (h : ∀ c : ℤ, C ≤ c → 4 * A * c - B ^ 2 =
      (P.eval c) ^ 2 + (Q.eval c) ^ 2 + (R.eval c) ^ 2) :
    False :=
  no_polynomial_identity_on_infinite_set A B hA P Q R (Set.Ici C) (Set.Ici_infinite C)
    (fun c hc => h c hc)

/-- **No finitely piecewise polynomial formula either.**  This is the form that
a "finite case split on `(a,b,c)`" would produce: for every `c` in a tail, one
of finitely many polynomial triples (chosen by an arbitrary function of `c`)
computes the square root triple.  Still impossible: some piece is selected on an
infinite set, and the previous obstruction applies to it. -/
theorem no_piecewise_polynomial_identity {k : ℕ} (piece : ℤ → Fin k)
    (P Q R : Fin k → Polynomial ℤ) (A B C : ℤ) (hA : A ≠ 0)
    (h : ∀ c : ℤ, C ≤ c → 4 * A * c - B ^ 2 =
      (P (piece c)).eval c ^ 2 + (Q (piece c)).eval c ^ 2 + (R (piece c)).eval c ^ 2) :
    False := by
  have hinf : (Set.Ici C : Set ℤ).Infinite := Set.Ici_infinite C
  -- one of the finitely many pieces must be selected infinitely often
  have hex : ∃ i : Fin k, ({c : ℤ | C ≤ c ∧ piece c = i}).Infinite := by
    by_contra hcon
    push Not at hcon
    have hfin : (Set.Ici C : Set ℤ).Finite := by
      have heq : (Set.Ici C : Set ℤ) = ⋃ i : Fin k, {c : ℤ | C ≤ c ∧ piece c = i} := by
        ext c
        simp only [Set.mem_Ici, Set.mem_iUnion, Set.mem_ofPred_eq]
        exact ⟨fun hc => ⟨piece c, hc, rfl⟩, fun ⟨i, hc, _⟩ => hc⟩
      rw [heq]
      exact Set.finite_iUnion hcon
    exact hinf hfin
  obtain ⟨i, hi⟩ := hex
  exact no_polynomial_identity_on_infinite_set A B hA (P i) (Q i) (R i) _
    hi (fun c hc => by rw [← hc.2]; exact h c hc.1)

/-! ## The concrete instance `a = 3`, `b = ±1`

For `a = 3` and `b = 1` the discriminant relation is `n = 12c - 1`, and the
interior condition `|b| < a < c` holds for every `c ≥ 5`.  So the obstruction
applies verbatim to the whole `a = 3` family, the first family in which
interior forms occur (`n = 59, 83, 107, 131, …`). -/

/-- No polynomial construction works in the `a = 3`, `b = 1` interior family. -/
theorem no_formula_a_eq_three (P Q R : Polynomial ℤ) (C : ℤ)
    (h : ∀ c : ℤ, C ≤ c → 12 * c - 1 =
      (P.eval c) ^ 2 + (Q.eval c) ^ 2 + (R.eval c) ^ 2) :
    False := by
  have h' : ∀ c : ℤ, C ≤ c → 4 * 3 * c - 1 ^ 2 =
      (P.eval c) ^ 2 + (Q.eval c) ^ 2 + (R.eval c) ^ 2 := by
    intro c hc
    have := h c hc
    linarith
  exact no_polynomial_identity_above 3 1 (by norm_num) P Q R C h'

end A343099.InteriorWitness

#print axioms A343099.InteriorWitness.no_polynomial_identity_on_infinite_set
#print axioms A343099.InteriorWitness.no_polynomial_identity_above
#print axioms A343099.InteriorWitness.no_piecewise_polynomial_identity
#print axioms A343099.InteriorWitness.no_formula_a_eq_three

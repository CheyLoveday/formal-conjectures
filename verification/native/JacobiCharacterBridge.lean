/-
# The Dirichlet character given by Jacobi symbols `(n / d)`

This file builds, at the pinned Mathlib, the actual object presupposed by every
sign statement in the analytic work package: the Dirichlet character mod `d`
whose coefficients are the Jacobi symbols `jacobiSym n d = (n | d)`.

What is established (all sorry-free, no extra axioms, no `native_decide`):

* `jacobiChar`           : `DirichletCharacter ℂ d`, the character `a ↦ (a.val | d)`.
* `jacobiChar_apply_natCast` : its coefficients really are the Jacobi symbols,
  `χ (n : ZMod d) = (jacobiSym n d : ℂ)` for every `n : ℕ`. This is the
  "preserve the actual Jacobi coefficient definitions" requirement: no stand-in
  coefficient sequence is introduced, and `L_d` means `DirichletCharacter.LFunction`.
* `jacobiChar_apply_im`  : the character is real-valued (`(χ a).im = 0`), so a
  statement `0 ≤ L_d(σ)` is a statement about a real number and not an ordering
  convention on `ℂ`.
* `jacobiChar_eq_one_or_neg_one` : on units the values are `±1`.
* `jacobiChar_sq_one`    : `χ ^ 2 = 1` (quadratic character) — the hypothesis
  consumed by the Landau/nonvanishing machinery in
  `Mathlib.NumberTheory.LSeries.Nonvanishing`.
* `jacobiChar_apply_natCast_pred`, `jacobiChar_apply_neg_one` : the value at `-1`
  is `ZMod.χ₄ d`, i.e. the parity (even/odd) of the character is `d mod 4`.
* `jacobiChar_ne_one`    : nontriviality for `d % 4 = 3`.

Payoffs for the work package, obtained by feeding the above to the pinned
Mathlib API (nothing new is assumed):

* `jacobiChar_LFunction_apply_one_ne_zero` : `L_d(1) ≠ 0` for `d % 4 = 3`.
  Note what this is and is not: it is nonvanishing of the *value at s = 1*, not
  a sign, and it says nothing about `[31/32, 1)`.
* `jacobiChar_differentiable_LFunction`, `jacobiChar_continuous_LFunction` :
  `L_d` is differentiable on all of `ℂ`, hence continuous on `[31/32, 1)`.
  This discharges the continuity hypothesis that any "a continuous nonvanishing
  function has constant sign" argument needs for the actual object.
* `jacobiChar_LFunction_eq_LSeries` : on `re s > 1` the L-function is the
  Dirichlet series of the Jacobi coefficients.

What is NOT established here (exact remaining obligations, see the report):

1. `IsPrimitive (jacobiChar d)` for squarefree `d` (conductor `= d`), which is
   what `completedLFunction_one_sub` (the functional equation) requires.
2. Real-valuedness of `L_d(σ)` for real `σ ∈ [31/32, 1)`: the Hurwitz-zeta
   representation `ZMod.LFunction` is built from is not known to be real on the
   real axis at the pin (no conjugation lemma for `hurwitzZeta` is available).
3. The sign `0 ≤ L_d(31/32)` itself, and the interval statement
   `∀ σ ∈ [31/32,1), L_d(σ) ≠ 0`.
-/

import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.LSeries.Nonvanishing
import Mathlib.NumberTheory.LSeries.DirichletContinuation

namespace JacobiCoeff

variable {d : ℕ} [NeZero d]

/-- The Dirichlet character modulo `d` with coefficients the Jacobi symbols `(n | d)`.

For odd `d` this is the quadratic character attached to the Kronecker symbol
`(d | ·)`, written on the other side: `χ a = (a | d)`. -/
noncomputable def jacobiChar (d : ℕ) [NeZero d] : DirichletCharacter ℂ d where
  toMonoidHom :=
    { toFun := fun a : ZMod d => ((jacobiSym (a.val : ℤ) d : ℤ) : ℂ)
      map_one' := by
        show ((jacobiSym (((1 : ZMod d)).val : ℤ) d : ℤ) : ℂ) = 1
        have h1 : ((((1 : ZMod d)).val : ℕ) : ℤ) = (1 : ℤ) % (d : ℤ) := by
          have hcast : (1 : ZMod d) = ((1 : ℕ) : ZMod d) := by norm_num
          rw [hcast, ZMod.val_natCast, Int.natCast_mod]
          norm_num
        rw [h1, ← jacobiSym.mod_left, jacobiSym.one_left]
        norm_num
      map_mul' := by
        intro a b
        show ((jacobiSym ((a * b).val : ℤ) d : ℤ) : ℂ)
          = ((jacobiSym (a.val : ℤ) d : ℤ) : ℂ) * ((jacobiSym (b.val : ℤ) d : ℤ) : ℂ)
        have hstep : (((a * b).val : ℕ) : ℤ) = (a.val : ℤ) * (b.val : ℤ) % (d : ℤ) := by
          rw [ZMod.val_mul, Int.natCast_mod, Int.natCast_mul]
        rw [hstep, ← jacobiSym.mod_left, jacobiSym.mul_left]
        push_cast
        ring }
  map_nonunit' := by
    intro a ha
    show ((jacobiSym (a.val : ℤ) d : ℤ) : ℂ) = 0
    have hnotunit : ¬ IsUnit (((a.val : ℕ)) : ZMod d) := by
      rwa [ZMod.natCast_zmod_val]
    have hcop : ¬ (a.val).Coprime d :=
      fun h => hnotunit ((ZMod.isUnit_iff_coprime a.val d).mpr h)
    have hgcd : (a.val).gcd d ≠ 1 :=
      fun h => hcop ((Nat.coprime_iff_gcd_eq_one).mpr h)
    have hg : (a.val : ℤ).gcd (d : ℤ) ≠ 1 := by
      rw [Int.gcd_natCast_natCast]
      exact_mod_cast hgcd
    have h0 : jacobiSym (a.val : ℤ) d = 0 :=
      (jacobiSym.eq_zero_iff_not_coprime (a := (a.val : ℤ)) (b := d)).mpr hg
    rw [h0]
    simp

/-- The coefficients of `jacobiChar d` are the Jacobi symbols `(n | d)`. -/
theorem jacobiChar_apply_natCast (n : ℕ) :
    jacobiChar d (n : ZMod d) = ((jacobiSym (n : ℤ) d : ℤ) : ℂ) := by
  show ((jacobiSym (((n : ZMod d)).val : ℤ) d : ℤ) : ℂ) = ((jacobiSym (n : ℤ) d : ℤ) : ℂ)
  have h1 : ((((n : ZMod d)).val : ℕ) : ℤ) = (n : ℤ) % (d : ℤ) := by
    rw [ZMod.val_natCast, Int.natCast_mod]
  rw [h1, ← jacobiSym.mod_left]

/-- `jacobiChar d` is real-valued. -/
theorem jacobiChar_apply_im (a : ZMod d) : (jacobiChar d a).im = 0 := by
  show (((jacobiSym (a.val : ℤ) d : ℤ) : ℂ)).im = 0
  simp

/-- `jacobiChar d` is fixed by complex conjugation. -/
theorem jacobiChar_star_apply (a : ZMod d) : star (jacobiChar d a) = jacobiChar d a := by
  have h : jacobiChar d a = ((jacobiSym (a.val : ℤ) d : ℤ) : ℂ) := rfl
  rw [h]
  simp

/-- On units the Jacobi character takes the values `±1`. -/
theorem jacobiChar_eq_one_or_neg_one {a : ZMod d} (ha : IsUnit a) :
    jacobiChar d a = 1 ∨ jacobiChar d a = -1 := by
  have ha' : IsUnit (((a.val : ℕ)) : ZMod d) := by rwa [ZMod.natCast_zmod_val]
  have hcop : (a.val).Coprime d := (ZMod.isUnit_iff_coprime a.val d).mp ha'
  have hg : (a.val : ℤ).gcd (d : ℤ) = 1 := by
    rw [Int.gcd_natCast_natCast]
    exact_mod_cast ((Nat.coprime_iff_gcd_eq_one).mp hcop)
  rcases jacobiSym.eq_one_or_neg_one (a := (a.val : ℤ)) (b := d) hg with h | h
  · left
    rw [show jacobiChar d a = ((jacobiSym (a.val : ℤ) d : ℤ) : ℂ) from rfl, h]
    norm_num
  · right
    rw [show jacobiChar d a = ((jacobiSym (a.val : ℤ) d : ℤ) : ℂ) from rfl, h]
    norm_num

/-- The Jacobi character is quadratic: `χ ^ 2 = 1`. -/
theorem jacobiChar_sq_one (d : ℕ) [NeZero d] : jacobiChar d ^ 2 = 1 := by
  refine MulChar.ext fun a => ?_
  rw [pow_two, MulChar.mul_apply, MulChar.one_apply a.isUnit]
  rcases jacobiChar_eq_one_or_neg_one (d := d) a.isUnit with h | h <;> rw [h] <;> norm_num

/-- The Jacobi character is a quadratic character, i.e. `χ ^ 2 = 1` in the sense consumed by
`DirichletCharacter.zetaMul_nonneg` and the Landau/nonvanishing machinery. -/
theorem jacobiChar_isQuadratic (d : ℕ) [NeZero d] : (jacobiChar d).IsQuadratic :=
  MulChar.isQuadratic_iff_sq_eq_one.mpr (jacobiChar_sq_one d)

/-- A prime modulus `≠ 2` has a nonsquare, so the Jacobi character is nontrivial there too. -/
theorem jacobiChar_ne_one_of_prime (hp : d.Prime) (h2 : d ≠ 2) : jacobiChar d ≠ 1 := by
  haveI : Fact d.Prime := ⟨hp⟩
  -- `x ↦ x ^ 2` is not injective on the field `ZMod d` (`d` odd), hence not surjective.
  have hnotinj : ¬ Function.Injective (fun x : ZMod d => x ^ 2) := by
    intro hinj
    have hsq : (1 : ZMod d) ^ 2 = (-1 : ZMod d) ^ 2 := by ring
    have hone : (1 : ZMod d) = -1 := hinj hsq
    rcases ZMod.neg_one_eq_one_iff.mp hone.symm with h | h
    · exact hp.ne_one h
    · exact h2 h
  have hnotsurj : ¬ Function.Surjective (fun x : ZMod d => x ^ 2) :=
    fun hs => hnotinj (Finite.injective_iff_surjective.mpr hs)
  obtain ⟨n, hn⟩ : ∃ n : ZMod d, ∀ x : ZMod d, x ^ 2 ≠ n := by
    simpa only [Function.Surjective, not_forall, not_exists] using hnotsurj
  have hnsq : ¬ IsSquare n := by
    rintro ⟨r, hr⟩
    exact hn r (by rw [pow_two]; exact hr.symm)
  have hne0 : n ≠ 0 := by
    rintro rfl
    exact hnsq ⟨0, by ring⟩
  have hunit : IsUnit n := isUnit_iff_ne_zero.mpr hne0
  have hnsq_int : ¬ IsSquare ((n.val : ℤ) : ZMod d) := by
    push_cast
    rwa [ZMod.natCast_zmod_val]
  have hJ : jacobiSym (n.val : ℤ) d = -1 :=
    (ZMod.nonsquare_iff_jacobiSym_eq_neg_one (a := (n.val : ℤ)) (p := d)).mpr hnsq_int
  intro h
  have hval : jacobiChar d n = -1 := by
    rw [show jacobiChar d n = ((jacobiSym (n.val : ℤ) d : ℤ) : ℂ) from rfl, hJ]
    norm_num
  rw [h, MulChar.one_apply hunit] at hval
  norm_num at hval

omit [NeZero d] in
/-- **Convention warning.** Quadratic reciprocity relates the two possible readings of
"the Jacobi coefficient sequence": `n ↦ (n | d)` (the character built here, level `d`) and the
Kronecker-style `n ↦ (d | n)` of period `4d`. They differ by the reciprocity sign, so they are
different functions; `L_d` has to be pinned to one of them before any sign is asserted. -/
theorem jacobiSym_reciprocal {n : ℕ} (hn : Odd n) (hd : Odd d) :
    jacobiSym (n : ℤ) d = (-1) ^ (n / 2 * (d / 2)) * jacobiSym (d : ℤ) n :=
  jacobiSym.quadratic_reciprocity hn hd

/-- `(-1 : ZMod d)` is the predecessor of `d`. -/
theorem neg_one_eq_natCast_pred {d : ℕ} (hd : 1 ≤ d) :
    (-1 : ZMod d) = ((d - 1 : ℕ) : ZMod d) := by
  have h : ((d - 1 : ℕ) : ZMod d) = (d : ZMod d) - 1 := by
    rw [Nat.cast_sub hd]
    norm_num
  rw [h, ZMod.natCast_self]
  norm_num

/-- The value of the Jacobi character at `-1` is `χ₄ d`, i.e. `d mod 4` decides the parity. -/
theorem jacobiChar_apply_pred (hd : 1 ≤ d) (hodd : Odd d) :
    jacobiChar d ((d - 1 : ℕ) : ZMod d) = ((ZMod.χ₄ (d : ZMod 4) : ℤ) : ℂ) := by
  rw [jacobiChar_apply_natCast]
  have hpred : (((d - 1 : ℕ)) : ℤ) = (d : ℤ) - 1 := Nat.cast_sub hd
  rw [hpred]
  have hmod : ((d : ℤ) - 1) % (d : ℤ) = (-1) % (d : ℤ) := by
    rw [Int.emod_eq_emod_iff_emod_sub_eq_zero]
    have hd' : (d : ℤ) - 1 - (-1) = (d : ℤ) := by ring
    rw [hd', Int.emod_self]
  have hsym : jacobiSym ((d : ℤ) - 1) d = jacobiSym (-1) d := by
    rw [jacobiSym.mod_left ((d : ℤ) - 1) d, jacobiSym.mod_left (-1) d, hmod]
  rw [hsym, jacobiSym.at_neg_one hodd]

/-- The Jacobi character at `-1` is `-1` when `d ≡ 3` mod `4`. -/
theorem jacobiChar_apply_neg_one (h4 : d % 4 = 3) : jacobiChar d (-1) = -1 := by
  have hd : 1 ≤ d := by omega
  have hodd : Odd d := Nat.odd_iff.mpr (Nat.odd_of_mod_four_eq_three h4)
  rw [neg_one_eq_natCast_pred hd, jacobiChar_apply_pred hd hodd,
    ZMod.χ₄_nat_three_mod_four h4]
  norm_num

/-- Nontriviality of the Jacobi character when `d ≡ 3` mod `4`. -/
theorem jacobiChar_ne_one (h4 : d % 4 = 3) : jacobiChar d ≠ 1 := by
  intro h
  have hval : jacobiChar d (-1) = -1 := jacobiChar_apply_neg_one h4
  rw [h, MulChar.one_apply (isUnit_neg_one : IsUnit (-1 : ZMod d))] at hval
  norm_num at hval

/-- `L_d(1) ≠ 0` for the Jacobi character, when `d ≡ 3` mod `4`.

This is nonvanishing of the *value* at `s = 1`; it is not a sign and not an
interval statement. -/
theorem jacobiChar_LFunction_apply_one_ne_zero (h4 : d % 4 = 3) :
    DirichletCharacter.LFunction (jacobiChar d) 1 ≠ 0 :=
  DirichletCharacter.LFunction_apply_one_ne_zero (jacobiChar_ne_one h4)

/-- `L_d` is differentiable on `ℂ`, hence in particular continuous on `[31/32, 1)`. -/
theorem jacobiChar_differentiable_LFunction (h4 : d % 4 = 3) :
    Differentiable ℂ (DirichletCharacter.LFunction (jacobiChar d)) :=
  DirichletCharacter.differentiable_LFunction (jacobiChar_ne_one h4)

/-- Continuity of `L_d` on the interval where the sign obligation lives. -/
theorem jacobiChar_continuous_LFunction (h4 : d % 4 = 3) :
    Continuous (DirichletCharacter.LFunction (jacobiChar d)) :=
  (jacobiChar_differentiable_LFunction h4).continuous

/-- `L_d(1) ≠ 0` for the Jacobi character at prime level `d ≠ 2`. -/
theorem jacobiChar_LFunction_apply_one_ne_zero_of_prime (hp : d.Prime) (h2 : d ≠ 2) :
    DirichletCharacter.LFunction (jacobiChar d) 1 ≠ 0 :=
  DirichletCharacter.LFunction_apply_one_ne_zero (jacobiChar_ne_one_of_prime hp h2)

/-- `L_d` is differentiable on `ℂ` at prime level `d ≠ 2`. -/
theorem jacobiChar_differentiable_LFunction_of_prime (hp : d.Prime) (h2 : d ≠ 2) :
    Differentiable ℂ (DirichletCharacter.LFunction (jacobiChar d)) :=
  DirichletCharacter.differentiable_LFunction (jacobiChar_ne_one_of_prime hp h2)

/-- `L_d` is continuous at prime level `d ≠ 2`. -/
theorem jacobiChar_continuous_LFunction_of_prime (hp : d.Prime) (h2 : d ≠ 2) :
    Continuous (DirichletCharacter.LFunction (jacobiChar d)) :=
  (jacobiChar_differentiable_LFunction_of_prime hp h2).continuous

/-- On `re s > 1`, `L_d` is the Dirichlet series of the Jacobi coefficients. -/
theorem jacobiChar_LFunction_eq_LSeries {s : ℂ} (hs : 1 < s.re) :
    DirichletCharacter.LFunction (jacobiChar d) s
      = LSeries (fun n : ℕ => ((jacobiSym (n : ℤ) d : ℤ) : ℂ)) s := by
  rw [DirichletCharacter.LFunction_eq_LSeries _ hs]
  simp only [jacobiChar_apply_natCast]

end JacobiCoeff

#print axioms JacobiCoeff.jacobiChar_apply_natCast
#print axioms JacobiCoeff.jacobiChar_apply_im
#print axioms JacobiCoeff.jacobiChar_eq_one_or_neg_one
#print axioms JacobiCoeff.jacobiChar_sq_one
#print axioms JacobiCoeff.jacobiChar_isQuadratic
#print axioms JacobiCoeff.jacobiSym_reciprocal
#print axioms JacobiCoeff.jacobiChar_apply_pred
#print axioms JacobiCoeff.jacobiChar_ne_one
#print axioms JacobiCoeff.jacobiChar_ne_one_of_prime
#print axioms JacobiCoeff.jacobiChar_LFunction_apply_one_ne_zero
#print axioms JacobiCoeff.jacobiChar_LFunction_apply_one_ne_zero_of_prime
#print axioms JacobiCoeff.jacobiChar_differentiable_LFunction
#print axioms JacobiCoeff.jacobiChar_continuous_LFunction
#print axioms JacobiCoeff.jacobiChar_LFunction_eq_LSeries

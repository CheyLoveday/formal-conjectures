import PeriodicSum
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.NumberTheory.LSeries.Nonvanishing
import Mathlib.Algebra.BigOperators.Intervals

namespace A343099.JacobiCharacter

open scoped BigOperators

def chi (d n : ℕ) : ℤ := jacobiSym (n : ℤ) d

def partialChi (d N : ℕ) : ℤ := ∑ n ∈ Finset.Icc 1 N, chi d n

/-- The actual Jacobi coefficients descend to the ring of residues. -/
def integerCharacter (d : ℕ) [NeZero d] : DirichletCharacter ℤ d where
  toFun a := jacobiSym (a.val : ℤ) d
  map_one' := by
    change jacobiSym ((1 : ZMod d).val : ℤ) d = 1
    rw [ZMod.val_one_eq_one_mod, Int.natCast_mod, Int.natCast_one,
      ← jacobiSym.mod_left, jacobiSym.one_left]
  map_mul' a b := by
    change jacobiSym ((a*b).val : ℤ) d =
      jacobiSym (a.val : ℤ) d * jacobiSym (b.val : ℤ) d
    rw [ZMod.val_mul, Int.natCast_mod, Int.natCast_mul, ← jacobiSym.mod_left,
      jacobiSym.mul_left]
  map_nonunit' a ha := by
    change jacobiSym (a.val : ℤ) d = 0
    rw [jacobiSym.eq_zero_iff_not_coprime]
    have hc : ¬ a.val.Coprime d := by
      intro h
      exact ha (ZMod.natCast_zmod_val a ▸ (ZMod.isUnit_iff_coprime a.val d).mpr h)
    exact_mod_cast hc

theorem integerCharacter_intCast (d : ℕ) [NeZero d] (z : ℤ) :
    integerCharacter d (z : ZMod d) = jacobiSym z d := by
  change jacobiSym (↑(z : ZMod d).val) d = jacobiSym z d
  rw [ZMod.val_intCast, ← jacobiSym.mod_left]

theorem integerCharacter_natCast (d : ℕ) [NeZero d] (n : ℕ) :
    integerCharacter d (n : ZMod d) = chi d n := by
  simpa [chi] using integerCharacter_intCast d (n : ℤ)

theorem chi_one (d : ℕ) : chi d 1 = 1 := jacobiSym.one_left d

theorem chi_bounded (d n : ℕ) : |chi d n| ≤ 1 := by
  rcases jacobiSym.trichotomy (n : ℤ) d with h | h | h <;> norm_num [chi, h]

theorem chi_mul (d m n : ℕ) : chi d (m*n) = chi d m * chi d n := by
  exact_mod_cast jacobiSym.mul_left (m : ℤ) (n : ℤ) d

theorem chi_periodic (d n : ℕ) : chi d (n+d) = chi d n := by
  unfold chi
  push_cast
  apply jacobiSym.mod_left'
  simp

theorem integerCharacter_neg_one (d : ℕ) [NeZero d] (hd : d % 8 = 3) :
    integerCharacter d (-1 : ZMod d) = -1 := by
  rw [show (-1 : ZMod d) = ((-1 : ℤ) : ZMod d) by simp, integerCharacter_intCast]
  rw [jacobiSym.at_neg_one (Nat.odd_iff.mpr (by omega))]
  exact ZMod.χ₄_nat_three_mod_four (by omega)

theorem integerCharacter_ne_one (d : ℕ) [NeZero d] (hd : d % 8 = 3) :
    integerCharacter d ≠ 1 := by
  intro h
  have hunit : IsUnit (-1 : ZMod d) := isUnit_one.neg
  have he := integerCharacter_neg_one d hd
  rw [h, MulChar.one_apply hunit] at he
  norm_num at he

/-- Sum over a complete period using the exact character on the residue ring. -/
theorem period_sum (d : ℕ) (hd : d % 8 = 3) :
    (∑ n ∈ Finset.range d, chi d n) = 0 := by
  have : NeZero d := ⟨by omega⟩
  classical
  calc
    _ = ∑ a : ZMod d, integerCharacter d a := by
      apply Finset.sum_bij (fun (n : ℕ) _ => (n : ZMod d))
      · intro n hn
        exact Finset.mem_univ _
      · intro m hm n hn h
        have hm' := Finset.mem_range.mp hm
        have hn' := Finset.mem_range.mp hn
        have hv := congrArg ZMod.val h
        simpa only [ZMod.val_natCast_of_lt hm', ZMod.val_natCast_of_lt hn'] using hv
      · intro a _
        exact ⟨a.val, Finset.mem_range.mpr (ZMod.val_lt a), ZMod.natCast_zmod_val a⟩
      · intro n _
        exact (integerCharacter_natCast d n).symm
    _ = 0 := MulChar.sum_eq_zero_of_ne_one (integerCharacter_ne_one d hd)

theorem partialChi_bound (d : ℕ) (hd : d % 8 = 3) (N : ℕ) :
    2 * |partialChi d N| ≤ (d : ℤ) := by
  have hperiod : (∑ n ∈ Finset.range d, chi d (n+1)) = 0 := by
    have h := Finset.sum_range_succ' (chi d) d
    rw [Finset.sum_range_succ, period_sum d hd, zero_add, show chi d d = chi d 0 from
      by simpa only [Nat.zero_add] using chi_periodic d 0] at h
    omega
  have h := A343099.Consolidated.Character.half_period_bound (fun n => chi d (n+1))
    (show 0 < d by omega)
    (fun n => by simpa only [Nat.add_assoc, Nat.add_comm d 1] using chi_periodic d (n+1))
    hperiod (fun n => chi_bounded d (n+1)) N
  unfold partialChi
  rw [show Finset.Icc 1 N = Finset.Ico 1 (N+1) by ext x; simp,
    Finset.sum_Ico_eq_sum_range]
  simpa only [Nat.add_sub_cancel, Nat.add_comm 1] using h

theorem partialChi_real_bound (d : ℕ) (hd : d % 8 = 3) (N : ℕ) :
    |(partialChi d N : ℝ)| ≤ (d : ℝ)/2 := by
  have h : 2 * |(partialChi d N : ℝ)| ≤ (d : ℝ) := by
    exact_mod_cast partialChi_bound d hd N
  linarith only [h]

noncomputable def complexCharacter (d : ℕ) [NeZero d] : DirichletCharacter ℂ d :=
  (integerCharacter d).ringHomComp (Int.castRingHom ℂ)

theorem complexCharacter_natCast (d : ℕ) [NeZero d] (n : ℕ) :
    complexCharacter d (n : ZMod d) = (chi d n : ℂ) := by
  simp [complexCharacter, integerCharacter_natCast]

theorem complexCharacter_ne_one (d : ℕ) [NeZero d] (hd : d % 8 = 3) :
    complexCharacter d ≠ 1 :=
  (MulChar.ringHomComp_ne_one_iff (Int.cast_injective (α := ℂ))).mpr
    (integerCharacter_ne_one d hd)

theorem continuous_real_line (d : ℕ) [NeZero d] (hd : d % 8 = 3) :
    Continuous (fun s : ℝ => (complexCharacter d).LFunction (s : ℂ)) :=
  (DirichletCharacter.differentiable_LFunction (complexCharacter_ne_one d hd)).continuous.comp
    Complex.continuous_ofReal

theorem nonzero_of_one_le (d : ℕ) [NeZero d] (hd : d % 8 = 3)
    {s : ℝ} (hs : 1 ≤ s) : (complexCharacter d).LFunction (s : ℂ) ≠ 0 :=
  DirichletCharacter.LFunction_ne_zero_of_one_le_re (complexCharacter d) (Or.inl (complexCharacter_ne_one d hd))
    (by simpa using hs)

#print axioms nonzero_of_one_le
#print axioms integerCharacter_natCast
#print axioms period_sum
#print axioms partialChi_real_bound
#print axioms complexCharacter_ne_one
#print axioms continuous_real_line

end A343099.JacobiCharacter

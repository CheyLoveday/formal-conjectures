import A22373x.ClassicalInputs
import Mathlib.Data.Nat.Factorization.Induction
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.Order.BigOperators.GroupWithZero.Finset
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

open scoped BigOperators

namespace A22373x

private theorem power_of_two_le_six {z : ℕ} (hz : z ≤ 6) (hp : ∃ e : ℕ, z = 2 ^ e) :
    z = 1 ∨ z = 2 ∨ z = 4 := by
  obtain ⟨e, he⟩ := hp
  have hlt : e < 3 := by
    by_contra hn
    have hpow : (2 : ℕ) ^ (3 : ℕ) ≤ 2 ^ e :=
      Nat.pow_le_pow_right (by decide : 0 < (2 : ℕ)) (by omega)
    rw [← he] at hpow
    norm_num at hpow
    omega
  have he' : e = 0 ∨ e = 1 ∨ e = 2 := by omega
  rcases he' with rfl | rfl | rfl <;> norm_num at he ⊢ <;> omega

theorem lowMultiplicity_class_bounds (gauss : GaussOrbitIdentities) (zero : ZeroOrbitIdentities)
    {n : ℕ} (hn : 3 < n) (hp : 0 < count n) (hle : count n ≤ 3) :
    (n % 8 = 3 ∧ classNumber n ≤ 6) ∨
      (OtherResidue n ∧ classNumber (4 * n) ≤ 16) := by
  rcases admissible_of_positive_count hp with h3 | hother
  · exact Or.inl ⟨h3, by have he := gauss.residueThree n hn h3; omega⟩
  · refine Or.inr ⟨hother, ?_⟩
    have he := gauss.otherResidues n hn hother
    have hrep := repeated_le_count n
    by_cases hz : zeroCount n = 0
    · omega
    · have hzpos : 0 < zeroCount n := by omega
      have hgt : 2 * zeroCount n < classNumber (4 * n) := by omega
      have hdvd := zero.genus n hn hother hzpos
      have hfour : 4 * zeroCount n ≤ classNumber (4 * n) := by
        obtain ⟨k, hk⟩ := hdvd
        have hk2 : 2 ≤ k := by
          by_contra hk'
          have hcases : k = 0 ∨ k = 1 := by omega
          rcases hcases with rfl | rfl <;> simp at hk <;> omega
        calc
          4 * zeroCount n = (2 * zeroCount n) * 2 := by ring
          _ ≤ (2 * zeroCount n) * k := Nat.mul_le_mul_left _ hk2
          _ = classNumber (4 * n) := hk.symm
      have hzsmall : zeroCount n ≤ 6 := by omega
      rcases power_of_two_le_six hzsmall (zero.power n hn hzpos) with h1 | h2 | h4
      · omega
      · omega
      · rw [h4] at hdvd
        obtain ⟨k, hk⟩ := hdvd
        omega

private def parityFactor (m : ℕ) : ℕ := if 2 ∣ m then 2 else 1

private theorem parityFactor_pos (m : ℕ) : 0 < parityFactor m := by
  unfold parityFactor
  split <;> decide

private theorem parityFactor_le_two (m : ℕ) : parityFactor m ≤ 2 := by
  unfold parityFactor
  split <;> decide

private theorem parityFactor_mul {a b : ℕ} (hab : a.Coprime b) :
    parityFactor (a * b) = parityFactor a * parityFactor b := by
  by_cases ha : 2 ∣ a <;> by_cases hb : 2 ∣ b
  · have hd := Nat.dvd_gcd ha hb
    change Nat.gcd a b = 1 at hab
    rw [hab] at hd
    exact False.elim ((by decide : ¬ 2 ∣ (1 : ℕ)) hd)
  all_goals simp [parityFactor, Nat.prime_two.dvd_mul, ha, hb]

private theorem totient_prime_power_bound (p e : ℕ) (hp : p.Prime) (he : 0 < e) :
    p ^ e ≤ parityFactor (p ^ e) * (p ^ e).totient ^ 2 := by
  obtain ⟨k, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : e ≠ 0)
  rw [Nat.totient_prime_pow_succ hp]
  have hpk : 1 ≤ p ^ k := pow_pos hp.pos _
  have hpk' : p ^ k ≤ (p ^ k) ^ 2 := by
    simpa only [pow_two, one_mul] using Nat.mul_le_mul_right (p ^ k) hpk
  have hlocal : p ≤ parityFactor (p ^ (k + 1)) * (p - 1) ^ 2 := by
    by_cases h2 : p = 2
    · subst p
      have hd : 2 ∣ (2 : ℕ) ^ (k + 1) := ⟨2 ^ k, by rw [pow_succ']⟩
      rw [parityFactor, if_pos hd] <;> decide
    · have hp2 : 2 ≤ p := hp.two_le
      have hs : 2 ≤ p - 1 := by omega
      have hs' : 2 * (p - 1) ≤ (p - 1) ^ 2 := by
        simpa only [pow_two] using Nat.mul_le_mul_right (p - 1) hs
      calc
        p ≤ (p - 1) ^ 2 := by omega
        _ = 1 * (p - 1) ^ 2 := (one_mul _).symm
        _ ≤ parityFactor (p ^ (k + 1)) * (p - 1) ^ 2 :=
          Nat.mul_le_mul_right _ (parityFactor_pos _)
  calc
    p ^ (k + 1) = p * p ^ k := by rw [pow_succ']
    _ ≤ (parityFactor (p ^ (k + 1)) * (p - 1) ^ 2) * (p ^ k) ^ 2 :=
      Nat.mul_le_mul hlocal hpk'
    _ = parityFactor (p ^ (k + 1)) * (p ^ k * (p - 1)) ^ 2 := by ring

private theorem totient_parity_bound : ∀ m : ℕ, m ≤ parityFactor m * m.totient ^ 2 := by
  refine Nat.recOnPosPrimePosCoprime totient_prime_power_bound ?_ ?_ ?_
  · simp
  · norm_num [parityFactor]
  · intro a b _ _ hab ha hb
    calc
      a * b ≤ (parityFactor a * a.totient ^ 2) * (parityFactor b * b.totient ^ 2) :=
        Nat.mul_le_mul ha hb
      _ = parityFactor (a * b) * (a * b).totient ^ 2 := by
        rw [parityFactor_mul hab, Nat.totient_mul hab]
        ring

theorem conductor_le_twice_totient_sq (f : ℕ) : f ≤ 2 * f.totient ^ 2 :=
  (totient_parity_bound f).trans (Nat.mul_le_mul_right _ (parityFactor_le_two f))

def fastTotient (f : ℕ) : ℕ :=
  (f / primeProduct f) * ∏ p ∈ f.primeFactors, (p - 1)

theorem fastTotient_eq (f : ℕ) : fastTotient f = f.totient :=
  (Nat.totient_eq_div_primeFactors_mul f).symm

private theorem unitIndex_le (d f : ℕ) : unitIndex d f ≤ maxUnitIndex d := by
  unfold unitIndex
  split
  · unfold maxUnitIndex
    split
    · decide
    · split <;> decide
  · exact le_rfl

private theorem maxUnitIndex_le (d : ℕ) : maxUnitIndex d ≤ 3 := by
  unfold maxUnitIndex
  split
  · decide
  · split <;> decide

private theorem eulerFactor_ge (d p : ℕ) : p - 1 ≤ eulerFactor d p := by
  unfold eulerFactor
  split
  · omega
  · split <;> split <;> omega

theorem conductor_data (ringClass : RingClassIdentities) {d f : ℕ}
    (hd : IsFundamentalAbs d) (hf : 0 < f) (hpos : 0 < classNumber d)
    (hh : classNumber (d * f ^ 2) ≤ 16) :
    classNumber d * fastTotient f ≤ 16 * maxUnitIndex d ∧
      fastTotient f ≤ 48 ∧ f ≤ 4608 := by
  have hP : 0 < primeProduct f :=
    Finset.prod_pos (fun _ hp => (Nat.prime_of_mem_primeFactors hp).pos)
  have hprod : (∏ p ∈ f.primeFactors, (p - 1)) ≤ ∏ p ∈ f.primeFactors, eulerFactor d p :=
    Finset.prod_le_prod (fun p _ => eulerFactor_ge d p)
  have hmul : (classNumber d * f.totient) * primeProduct f ≤
      (classNumber (d * f ^ 2) * unitIndex d f) * primeProduct f := by
    calc
      (classNumber d * f.totient) * primeProduct f =
          (classNumber d * f) * ∏ p ∈ f.primeFactors, (p - 1) := by
        rw [mul_assoc, show f.totient * primeProduct f = f * ∏ p ∈ f.primeFactors, (p - 1)
          from Nat.totient_mul_prod_primeFactors f, ← mul_assoc]
      _ ≤ orderNumerator d (classNumber d) f := Nat.mul_le_mul_left _ hprod
      _ = (classNumber (d * f ^ 2) * unitIndex d f) * primeProduct f := by
        simpa only [orderDenominator, mul_assoc] using (ringClass.formula d f hd hf).symm
  have hlower := Nat.le_of_mul_le_mul_right hmul hP
  have hcap : classNumber d * f.totient ≤ 16 * maxUnitIndex d :=
    hlower.trans (Nat.mul_le_mul hh (unitIndex_le d f))
  have h48 : f.totient ≤ 48 := by
    calc
      f.totient = 1 * f.totient := (one_mul _).symm
      _ ≤ classNumber d * f.totient := Nat.mul_le_mul_right _ hpos
      _ ≤ 16 * maxUnitIndex d := hcap
      _ ≤ 48 := Nat.mul_le_mul_left _ (maxUnitIndex_le d)
  have hbound : f ≤ 4608 := by
    calc
      f ≤ 2 * f.totient ^ 2 := conductor_le_twice_totient_sq f
      _ ≤ 2 * (48 : ℕ) ^ 2 := Nat.mul_le_mul_left _ (Nat.pow_le_pow_left h48 2)
      _ = 4608 := by decide
  simpa only [fastTotient_eq] using And.intro hcap (And.intro h48 hbound)

end A22373x

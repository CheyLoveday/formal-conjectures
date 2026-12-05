import FormalConjecturesForMathlib.Data.Nat.Full
import FormalConjecturesForMathlib.Data.Nat.Prime.Finset
import Mathlib.Tactic

#check Nat.Full
#check Nat.Full.zero_right
#check Finset.Coprime
#check Finset.Coprime_pair_iff
#print Nat.Full
#print Finset.Coprime

-- Full does not include the Erdos939Sums positivity condition.
example : (6 : ℕ).Full 0 ∧ ¬ 0 < 0 :=
  ⟨Nat.Full.zero_right 6, by decide⟩
example : (6 : ℕ).Full 1 := Nat.Full.one_right 6

-- Joint coprimality is not pairwise coprimality: gcd(6,10,15)=1,
-- while gcd(6,10)=2.
example : ({6, 10, 15} : Finset ℕ).Coprime := by decide
example : ¬ Nat.Coprime 6 10 := by decide
example : ({6, 10, 15} : Finset ℕ).gcd id = 1 := by decide

-- A duplicate list has length three but only two finset elements.
example : [1, 1, 2].length = 3 := by decide
example : [1, 1, 2].toFinset.card = 2 := by decide
example : [1, 1, 2].toFinset.card ≠ 5 - 2 := by decide
example : ({1, 1, 2} : Finset ℕ).card = 2 := by decide

-- Kernel-checked concrete Full computation, separate from native evaluation.
example : (6 : ℕ).Full (2^6 * 3^12) := by
  norm_num [Nat.Full, Nat.primeFactors, Nat.primeFactorsList]

#print axioms Nat.Full.zero_right
#print axioms Finset.Coprime_pair_iff

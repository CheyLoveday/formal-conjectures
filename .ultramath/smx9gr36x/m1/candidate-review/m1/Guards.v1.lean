import Mathlib

open scoped BigOperators
open Finset

def leg (r q B c j : ℕ) : ℕ := c * (q ^ r) ^ (r - j) * (B ^ r) ^ j

lemma leg_factorization {r q B c j : ℕ} (hq : q.Prime) (hc : c ≠ 0) (hB : B ≠ 0)
    (hqc : ¬ q ∣ c) (hqB : ¬ q ∣ B) :
    (leg r q B c j).factorization q = r * (r - j) := by
  have hqp : (q ^ r) ^ (r - j) ≠ 0 := pow_ne_zero _ (pow_ne_zero _ hq.ne_zero)
  have hBp : (B ^ r) ^ j ≠ 0 := pow_ne_zero _ (pow_ne_zero _ hB)
  unfold leg
  rw [Nat.factorization_mul (mul_ne_zero hc hqp) hBp, Nat.factorization_mul hc hqp]
  simp only [Finsupp.add_apply, Nat.factorization_pow, Finsupp.smul_apply,
    Nat.factorization_eq_zero_of_not_dvd hqc, Nat.factorization_eq_zero_of_not_dvd hqB,
    hq.factorization_self, smul_eq_mul, mul_one, mul_zero, add_zero, zero_add]
  exact Nat.mul_comm _ _

lemma leg_pos {r q B c j : ℕ} (hq : 0 < q) (hB : 0 < B) (hc : 0 < c) :
    0 < leg r q B c j := by
  unfold leg
  positivity

lemma leg_factorization_inj {r q B c d j k : ℕ} (hq : q.Prime)
    (hc : c ≠ 0) (hd : d ≠ 0) (hB : B ≠ 0)
    (hqc : ¬ q ∣ c) (hqd : ¬ q ∣ d) (hqB : ¬ q ∣ B)
    (h : leg r q B c j = leg r q B d k) : r - j = r - k := by
  have hf := congrArg (fun n : ℕ => n.factorization q) h
  rw [leg_factorization hq hc hB hqc hqB, leg_factorization hq hd hB hqd hqB] at hf
  by_cases hr : r = 0
  · subst r
    simp
  · exact Nat.eq_of_mul_eq_mul_left (Nat.pos_of_ne_zero hr) hf

#print axioms leg_factorization
#print axioms leg_factorization_inj

import Mathlib

open scoped BigOperators
open Finset

def leg (r q B c j : ℕ) : ℕ := c * (q ^ r) ^ (r - j) * (B ^ r) ^ j

lemma leg_factorization {r q B c j : ℕ} (hq : q.Prime) (hc : c ≠ 0) (hB : B ≠ 0)
    (hqc : ¬ q ∣ c) (hqB : ¬ q ∣ B) :
    (leg r q B c j).factorization q = r * (r - j) := by
  unfold leg
  rw [Nat.factorization_mul, Nat.factorization_mul]
  · simp only [Finsupp.add_apply, Nat.factorization_pow, Finsupp.smul_apply,
      Nat.factorization_eq_zero_of_not_dvd hqc, Nat.factorization_eq_zero_of_not_dvd hqB,
      hq.factorization_self, smul_eq_mul, mul_one, mul_zero, add_zero, zero_add]
  · exact pow_ne_zero _ (by positivity)
  · exact pow_ne_zero _ (by positivity)
  · exact mul_ne_zero hc (pow_ne_zero _ (pow_ne_zero _ hq.ne_zero))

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
  have hr : 0 < r := by
    by_contra hr
    simp only [Nat.not_lt, Nat.le_zero] at hr
    subst r
    simp [leg] at h
    have hcval := hc
    have hdval := hd
    nlinarith
  have hr0 : r ≠ 0 := Nat.ne_of_gt hr
  exact Nat.eq_of_mul_eq_mul_left (Nat.pos_of_ne_zero hr0) hf

#print axioms leg_factorization
#print axioms leg_factorization_inj

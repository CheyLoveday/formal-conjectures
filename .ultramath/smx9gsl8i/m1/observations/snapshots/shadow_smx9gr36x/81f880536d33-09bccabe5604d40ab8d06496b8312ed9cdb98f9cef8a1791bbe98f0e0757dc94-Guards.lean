import Mathlib

open scoped BigOperators
open Finset

namespace Nat

def Full (k : ℕ) (n : ℕ) : Prop := ∀ p ∈ n.primeFactors, p ^ k ∣ n

end Nat

@[reducible] def Finset.Coprime (S : Finset ℕ) : Prop := S.gcd id = 1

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

lemma full_pow (a r : ℕ) (hr : r ≠ 0) : r.Full (a ^ r) := by
  intro p hp
  rw [Nat.primeFactors_pow a hr] at hp
  exact pow_dvd_pow_of_dvd (Nat.dvd_of_mem_primeFactors hp) r

lemma leg_full {r q B c j : ℕ} (hr : 0 < r) (hj : 0 < j) (hjr : j ≤ r)
    (hq : q.Prime) (hcB : c ∣ B) (hqc : ¬ q ∣ c) (hqB : ¬ q ∣ B) :
    r.Full (leg r q B c j) := by
  intro p hp
  have hpdata := Nat.mem_primeFactors.mp hp
  have hpp : p.Prime := hpdata.1
  have hpdvd : p ∣ leg r q B c j := hpdata.2.1
  by_cases hpB : p ∣ B
  · have hp1 : p ^ r ∣ (B ^ r) ^ j :=
      (pow_dvd_pow_of_dvd hpB r).trans (dvd_pow_self _ (Nat.ne_of_gt hj))
    exact hp1.mul_left _
  by_cases hpc : p ∣ c
  · have hpB : p ∣ B := hpc.trans hcB
    have hp1 : p ^ r ∣ (B ^ r) ^ j :=
      (pow_dvd_pow_of_dvd hpB r).trans (dvd_pow_self _ (Nat.ne_of_gt hj))
    exact hp1.mul_left _
  have hpq : p ∣ q := by
    unfold leg at hpdvd
    rcases hpp.dvd_mul.mp hpdvd with h | h
    · rcases hpp.dvd_mul.mp h with h | h
      · exact False.elim (hpc h)
      · exact hpp.dvd_of_dvd_pow (hpp.dvd_of_dvd_pow h)
    · exact False.elim (hpB (hpp.dvd_of_dvd_pow (hpp.dvd_of_dvd_pow h)))
  have hpq_eq : p = q := (Nat.prime_dvd_prime_iff_eq hpp hq).mp hpq
  have hlt : j < r := by
    apply lt_of_le_of_ne hjr
    intro hjeq
    subst j
    subst p
    simp [leg] at hpdvd
    rcases hq.dvd_mul.mp hpdvd with h | h
    · exact hqc h
    · exact hqB (hq.dvd_of_dvd_pow (hq.dvd_of_dvd_pow h))
  have hp1 : p ^ r ∣ (q ^ r) ^ (r - j) :=
    (pow_dvd_pow_of_dvd hpq r).trans (dvd_pow_self _ (by omega))
  exact (hp1.mul_left c).mul_right _

lemma diff_coprime_B {r q B : ℕ} (hr : 0 < r) (hYX : B ^ r ≤ q ^ r)
    (hqB : q.Coprime B) : ((q ^ r - B ^ r) ^ r).Coprime B := by
  have hpow : (q ^ r).Coprime (B ^ r) := hqB.pow r r
  have hbase : (q ^ r - B ^ r).Coprime B :=
    ((Nat.coprime_sub_self_left hYX).mpr hpow).of_dvd_right (dvd_pow_self B hr.ne')
  exact hbase.pow_left r

lemma B_dvd_leg {r q B c j : ℕ} (hr : 0 < r) (hj : 0 < j) : B ∣ leg r q B c j := by
  have hB1 : B ∣ (B ^ r) ^ j :=
    (dvd_pow_self B hr.ne').trans (dvd_pow_self _ (Nat.ne_of_gt hj))
  exact hB1.mul_left _

lemma diff_ne_leg {r q B c j : ℕ} (hr : 0 < r) (hj : 0 < j)
    (hB : B ≠ 1) (hcop : ((q ^ r - B ^ r) ^ r).Coprime B) :
    (q ^ r - B ^ r) ^ r ≠ leg r q B c j := by
  intro h
  have h1 : B ∣ (q ^ r - B ^ r) ^ r := h ▸ B_dvd_leg hr hj
  have h2 : B ∣ Nat.gcd ((q ^ r - B ^ r) ^ r) B := Nat.dvd_gcd h1 dvd_rfl
  rw [hcop] at h2
  exact hB (Nat.dvd_one.mp h2)


lemma Prime.not_dvd_of_pos_of_lt {q c : ℕ} (hq : q.Prime) (hc : 0 < c) (hcq : c < q) :
    ¬ q ∣ c := by
  intro hd
  exact (Nat.not_le_of_lt hcq) (Nat.le_of_dvd hc hd)


lemma nat_prime_not_dvd_of_pos_of_lt {q c : ℕ} (hq : q.Prime) (hc : 0 < c) (hcq : c < q) :
    ¬ q ∣ c := Prime.not_dvd_of_pos_of_lt hq hc hcq

#print axioms leg_factorization
#print axioms leg_factorization_inj
#print axioms full_pow
#print axioms leg_full
#print axioms diff_coprime_B
#print axioms diff_ne_leg

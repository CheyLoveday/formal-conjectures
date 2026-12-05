import Mathlib

namespace Erdos939Common

/-- Positive common multiple of any finite family; every member also bounds it. -/
def modulus (s : Finset ℕ) : ℕ := s.prod id

lemma modulus_pos {s : Finset ℕ} (hs : ∀ c ∈ s, 0 < c) : 0 < modulus s := by
  exact Finset.prod_pos hs

lemma dvd_modulus {s : Finset ℕ} {c : ℕ} (hc : c ∈ s) : c ∣ modulus s := by
  exact Finset.dvd_prod_of_mem id hc

lemma le_modulus {s : Finset ℕ} (hs : ∀ c ∈ s, 0 < c) {c : ℕ} (hc : c ∈ s) :
    c ≤ modulus s := by
  exact Nat.le_of_dvd (modulus_pos hs) (dvd_modulus hc)

/-- A prime at least `B+2`; this strengthens the original `q>B` guard. -/
lemma exists_prime_above (B : ℕ) : ∃ q : ℕ, B + 2 ≤ q ∧ q.Prime := by
  exact Nat.exists_infinite_primes (B + 2)

lemma not_dvd_of_pos_of_lt {n q : ℕ} (hn : 0 < n) (h : n < q) : ¬ q ∣ n := by
  intro hd
  have := Nat.le_of_dvd hn hd
  omega

lemma coprime_of_prime_of_not_dvd {q n : ℕ} (hq : q.Prime) (h : ¬ q ∣ n) :
    Nat.Coprime q n := hq.coprime_iff_not_dvd.mpr h

lemma one_lt_sixth_power (a : ℕ) : 1 < a ^ 6 ↔ 1 < a := by
  exact one_lt_pow_iff_of_nonneg (by omega) (by decide)

lemma one_lt_diff_pow {q B r : ℕ} (hr : 0 < r) (hq : B + 2 ≤ q) :
    1 < (q ^ r - B ^ r) ^ r := by
  have hbase : B ^ r < q ^ r := Nat.pow_lt_pow_left (by omega) (Nat.ne_of_gt hr)
  have hdvd : q - B ∣ q ^ r - B ^ r := Nat.sub_dvd_pow_sub_pow q B r
  have hle : q - B ≤ q ^ r - B ^ r := Nat.le_of_dvd (by omega) hdvd
  have hdiff : 1 < q ^ r - B ^ r := by omega
  exact one_lt_pow₀ hdiff (Nat.ne_of_gt hr)

lemma coprime_diff_pow_term {q B r j c : ℕ} (hr : 0 < r)
    (hYB : B ^ r ≤ q ^ r) (hqB : Nat.Coprime q B) (hcB : c ∣ B) :
    Nat.Coprime ((q ^ r - B ^ r) ^ r)
      (c * (q ^ r) ^ (r - j) * (B ^ r) ^ j) := by
  have hpow : Nat.Coprime (q ^ r) (B ^ r) := hqB.pow r r
  have hdq : Nat.Coprime (q ^ r - B ^ r) (q ^ r) :=
    (Nat.coprime_self_sub_left hYB).mpr hpow.symm
  have hdB : Nat.Coprime (q ^ r - B ^ r) (B ^ r) :=
    (Nat.coprime_sub_self_left hYB).mpr hpow
  have hDq : Nat.Coprime ((q ^ r - B ^ r) ^ r) ((q ^ r) ^ (r - j)) :=
    (hdq.pow_left r).pow_right (r - j)
  have hDB : Nat.Coprime ((q ^ r - B ^ r) ^ r) ((B ^ r) ^ j) :=
    (hdB.pow_left r).pow_right j
  have hcBr : c ∣ B ^ r := hcB.trans (dvd_pow_self B (Nat.ne_of_gt hr))
  have hDc : Nat.Coprime ((q ^ r - B ^ r) ^ r) c :=
    Nat.Coprime.of_dvd_right hcBr (hdB.pow_left r)
  exact (hDc.mul_right hDq).mul_right hDB

lemma term_normalise (q B r j c : ℕ) :
    c * (q ^ r) ^ (r - j) * (B ^ r) ^ j =
      q ^ (r * (r - j)) * (c * B ^ (r * j)) := by
  simp only [pow_mul]
  ac_rfl

lemma prime_not_dvd_mul_pow {q c B k : ℕ} (hq : q.Prime)
    (hqc : ¬ q ∣ c) (hqB : ¬ q ∣ B) : ¬ q ∣ c * B ^ k := by
  intro h
  have hd := (Nat.Prime.dvd_mul hq).mp h
  rcases hd with hd | hd
  · exact hqc hd
  · exact hqB (hq.dvd_of_dvd_pow hd)

lemma term_factorization {q B r j c : ℕ} (hq : q.Prime)
    (hqc : ¬ q ∣ c) (hc : c ≠ 0) (hqB : ¬ q ∣ B) (hB : B ≠ 0) :
    (c * (q ^ r) ^ (r - j) * (B ^ r) ^ j).factorization q = r * (r - j) := by
  rw [term_normalise]
  rw [Nat.factorization_mul (pow_ne_zero _ hq.ne_zero)
    (mul_ne_zero hc (pow_ne_zero _ hB))]
  have hres : (c * B ^ (r * j)).factorization q = 0 :=
    Nat.factorization_eq_zero_of_not_dvd (prime_not_dvd_mul_pow hq hqc hqB)
  simp [Nat.factorization_pow, Nat.Prime.factorization_self hq, hres]

end Erdos939Common

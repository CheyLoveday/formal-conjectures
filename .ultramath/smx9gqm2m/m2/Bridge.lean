import Mathlib

/-- Verbatim from FormalConjecturesForMathlib.Data.Nat.Full. -/
def Nat.Full (k : ℕ) (n : ℕ) : Prop := ∀ p ∈ n.primeFactors, p ^ k ∣ n

/-- Verbatim from FormalConjecturesForMathlib.Data.Nat.Prime.Finset. -/
@[reducible] def Finset.Coprime (S : Finset ℕ) : Prop := S.gcd id = 1

namespace Erdos939

/-- Verbatim definition from the read-only canonical 939 module. -/
def Erdos939Sums (r : ℕ) :=
    {S : Finset ℕ | S.card = r - 2 ∧ S.Coprime ∧ r.Full (∑ s ∈ S, s) ∧
      ∀ s ∈ S, 0 < s ∧ r.Full s}

end Erdos939

namespace Erdos939Bridge

lemma Full.zero (k : ℕ) : k.Full 0 := by
  simp [Nat.Full]

lemma Full.one (k : ℕ) : k.Full 1 := by
  simp [Nat.Full]

lemma Full.mul {k a b : ℕ} (ha : a ≠ 0) (hb : b ≠ 0)
    (hfa : k.Full a) (hfb : k.Full b) : k.Full (a * b) := by
  intro p hp
  rw [Nat.primeFactors_mul ha hb, Finset.mem_union] at hp
  rcases hp with hp | hp
  · exact dvd_mul_of_dvd_left (hfa p hp) b
  · exact dvd_mul_of_dvd_right (hfb p hp) a

lemma Full.pow_self (a k : ℕ) : k.Full (a ^ k) := by
  cases k with
  | zero => exact Full.one 0
  | succ k =>
      intro p hp
      rw [Nat.primeFactors_pow a (Nat.succ_ne_zero k)] at hp
      exact pow_dvd_pow_of_dvd (Nat.dvd_of_mem_primeFactors hp) (k + 1)

/-- Coefficient absorption: if `c ∣ B`, then `c * B ^ (r * j)` is `r`-full.
The positive exponents rules out the zero-exponent and `0 ^ 0` edge cases. -/
lemma full_mul_pow_of_dvd {r c B j : ℕ} (hr : 0 < r) (hj : 0 < j)
    (hc : c ≠ 0) (hB : B ≠ 0) (hcB : c ∣ B) :
    r.Full (c * B ^ (r * j)) := by
  intro p hp
  rw [Nat.primeFactors_mul hc (pow_ne_zero _ hB), Finset.mem_union,
    Nat.primeFactors_pow B (Nat.mul_ne_zero (Nat.ne_of_gt hr) (Nat.ne_of_gt hj))] at hp
  have hpB : p ∣ B := by
    rcases hp with hp | hp
    · exact (Nat.dvd_of_mem_primeFactors hp).trans hcB
    · exact Nat.dvd_of_mem_primeFactors hp
  have hpr : p ^ r ∣ B ^ r := pow_dvd_pow_of_dvd hpB r
  have hpow : B ^ r ∣ B ^ (r * j) := by
    rw [pow_mul]
    exact dvd_pow_self _ (Nat.ne_of_gt hj)
  exact dvd_mul_of_dvd_right (hpr.trans hpow) c

lemma coprime_of_pair {S : Finset ℕ} {a b : ℕ}
    (ha : a ∈ S) (hb : b ∈ S) (h : Nat.Coprime a b) : S.Coprime := by
  unfold Finset.Coprime
  apply Nat.dvd_one.mp
  rw [Nat.Coprime] at h
  rw [← h]
  exact Nat.dvd_gcd (by simpa using Finset.gcd_dvd (f := id) ha)
    (by simpa using Finset.gcd_dvd (f := id) hb)

/-- Exact transport from a finite indexed family to the canonical Finset representation.
In particular, `hinj` is the guard that a duplicate list would fail to provide. -/
lemma nonempty_of_image {α : Type*} [DecidableEq ℕ] {r : ℕ}
    (s : Finset α) (f : α → ℕ) (hinj : Set.InjOn f s) (hcard : s.card = r - 2)
    (hpair : ∃ a ∈ s, ∃ b ∈ s, Nat.Coprime (f a) (f b))
    (hsum : r.Full (∑ a ∈ s, f a))
    (hlegs : ∀ a ∈ s, 0 < f a ∧ r.Full (f a)) :
    (Erdos939.Erdos939Sums r).Nonempty := by
  refine ⟨s.image f, ?_, ?_, ?_, ?_⟩
  · exact (Finset.card_image_iff.mpr hinj).trans hcard
  · obtain ⟨a, ha, b, hb, hab⟩ := hpair
    exact coprime_of_pair (Finset.mem_image.mpr ⟨a, ha, rfl⟩)
      (Finset.mem_image.mpr ⟨b, hb, rfl⟩) hab
  · rw [Finset.sum_image hinj]
    exact hsum
  · intro y hy
    obtain ⟨a, ha, rfl⟩ := Finset.mem_image.mp hy
    exact hlegs a ha

/-- A joint gcd is one as soon as one inserted leg is coprime to one leg of the remainder. -/
lemma coprime_insert_of_mem {d s : ℕ} {S : Finset ℕ}
    (hs : s ∈ S) (h : Nat.Coprime d s) : (insert d S).Coprime := by
  unfold Finset.Coprime
  rw [Finset.gcd_insert]
  apply Nat.dvd_one.mp
  rw [Nat.Coprime] at h
  rw [← h]
  exact Nat.dvd_gcd (Nat.gcd_dvd_left _ _)
    ((Nat.gcd_dvd_right _ _).trans (by simpa using Finset.gcd_dvd (f := id) hs))

lemma ne_of_coprime_of_one_lt {a b : ℕ} (h : Nat.Coprime a b)
    (ha : 1 < a) (hb : 1 < b) : a ≠ b := by
  intro hab
  subst b
  rw [Nat.Coprime, Nat.gcd_self] at h
  omega

lemma factorization_prime_pow_mul {q a c : ℕ} (hq : q.Prime)
    (hqc : ¬ q ∣ c) (hc : c ≠ 0) : (q ^ a * c).factorization q = a := by
  rw [Nat.factorization_mul (pow_ne_zero _ hq.ne_zero) hc]
  simp [Nat.factorization_pow, Nat.Prime.factorization_self hq,
    Nat.factorization_eq_zero_of_not_dvd hqc]

lemma eq_exponent_of_prime_pow_mul_eq {q a b c d : ℕ} (hq : q.Prime)
    (hqc : ¬ q ∣ c) (hc : c ≠ 0) (hqd : ¬ q ∣ d) (hd : d ≠ 0)
    (h : q ^ a * c = q ^ b * d) : a = b := by
  have hf := congrArg (fun n : ℕ => n.factorization q) h
  simpa only [factorization_prime_pow_mul hq hqc hc,
    factorization_prime_pow_mul hq hqd hd] using hf

lemma ne_of_prime_pow_mul_eq_ne_exponent {q a b c d : ℕ} (hq : q.Prime)
    (hqc : ¬ q ∣ c) (hc : c ≠ 0) (hqd : ¬ q ∣ d) (hd : d ≠ 0)
    (hab : a ≠ b) : q ^ a * c ≠ q ^ b * d := by
  exact fun h => hab (eq_exponent_of_prime_pow_mul_eq hq hqc hc hqd hd h)

end Erdos939Bridge

#print axioms Erdos939Bridge.Full.mul
#print axioms Erdos939Bridge.Full.pow_self
#print axioms Erdos939Bridge.full_mul_pow_of_dvd
#print axioms Erdos939Bridge.coprime_insert_of_mem
#print axioms Erdos939Bridge.coprime_of_pair
#print axioms Erdos939Bridge.nonempty_of_image
#print axioms Erdos939Bridge.factorization_prime_pow_mul
#print axioms Erdos939Bridge.ne_of_prime_pow_mul_eq_ne_exponent

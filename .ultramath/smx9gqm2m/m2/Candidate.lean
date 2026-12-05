import Mathlib

/- Standalone assembly of the independently replayed construction. -/

/- ===== Guards.lean ===== -/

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

/- ===== Split.lean ===== -/

open scoped BigOperators
open Finset

lemma choose_three_mul_six (r : ℕ) : 6 * r.choose 3 = r * (r - 1) * (r - 2) := by
  calc
    6 * r.choose 3 = (Nat.factorial 3) * r.choose 3 := by norm_num [Nat.factorial]
    _ = r.descFactorial 3 := (Nat.descFactorial_eq_factorial_mul_choose r 3).symm
    _ = r * (r - 1) * (r - 2) := by
      simp [Nat.descFactorial]
      ring

lemma split_large {r t : ℕ} (hr : r ≥ 6) (ht : t = r / 2 - 2) :
    t * t + t < 2 * r.choose 3 := by
  have ht1 : 1 ≤ t := by omega
  have hrt : 2 * t + 4 ≤ r := by omega
  have hp : (2 * t + 4) * (2 * t + 3) * (2 * t + 2) ≤
      r * (r - 1) * (r - 2) := by
    have h1 : 2 * t + 3 ≤ r - 1 := by omega
    have h2 : 2 * t + 2 ≤ r - 2 := by omega
    exact Nat.mul_le_mul (Nat.mul_le_mul hrt h1) h2
  have hc := choose_three_mul_six r
  nlinarith

lemma split_bound {r t : ℕ} (hr : r ≥ 6) (ht : t = r / 2 - 2) :
    t + t.choose 2 < 2 * r.choose 3 := by
  have hlarge := split_large hr ht
  have hc : t.choose 2 ≤ t * t := by simpa [pow_two] using Nat.choose_le_pow t 2
  omega

lemma odd_range_eq (r : ℕ) :
    (range (r + 1)).filter Odd = (range ((r + 1) / 2)).image (fun k => 2 * k + 1) := by
  ext j
  simp only [mem_filter, mem_range, mem_image]
  constructor
  · rintro ⟨hjr, ⟨k, rfl⟩⟩
    refine ⟨k, ?_, rfl⟩
    omega
  · rintro ⟨k, hk, rfl⟩
    refine ⟨?_, ⟨k, rfl⟩⟩
    omega

lemma odd_range_card (r : ℕ) : ((range (r + 1)).filter Odd).card = (r + 1) / 2 := by
  rw [odd_range_eq, Finset.card_image_iff.mpr]
  · exact Finset.card_range _
  · intro a ha b hb hab
    dsimp only at hab
    omega

#print axioms choose_three_mul_six
#print axioms split_large
#print axioms split_bound
#print axioms odd_range_card

def splitCoeff (r t i : ℕ) : ℕ :=
  if i + 1 < t then i + 1 else 2 * r.choose 3 - t.choose 2

lemma splitCoeff_pos {r t i : ℕ} (hr : r ≥ 6) (ht : t = r / 2 - 2) (hi : i < t) :
    0 < splitCoeff r t i := by
  unfold splitCoeff
  split_ifs with h
  · omega
  · have hb := split_bound hr ht
    have ht0 : 0 < t := by omega
    omega

lemma splitCoeff_le {r t i : ℕ} (hr : r ≥ 6) (ht : t = r / 2 - 2) (hi : i < t) :
    splitCoeff r t i ≤ 2 * r.choose 3 := by
  unfold splitCoeff
  split_ifs with h
  · have hb := split_bound hr ht
    omega
  · exact Nat.sub_le _ _

lemma splitCoeff_injOn {r t : ℕ} (hr : r ≥ 6) (ht : t = r / 2 - 2) :
    Set.InjOn (splitCoeff r t) (↑(range t) : Set ℕ) := by
  intro i hi j hj hij
  have hi' : i < t := mem_range.mp hi
  have hj' : j < t := mem_range.mp hj
  have hb := split_bound hr ht
  have hlarge : t < 2 * r.choose 3 - t.choose 2 := by omega
  unfold splitCoeff at hij
  split_ifs at hij with h1 h2 <;> omega

lemma sum_range_add_one (n : ℕ) : ∑ i ∈ range n, (i + 1) = (n + 1).choose 2 := by
  have hs := Finset.sum_range_id (n + 1)
  rw [Finset.sum_range_succ'] at hs
  simpa [Nat.choose_two_right] using hs

lemma sum_splitCoeff {r t : ℕ} (hr : r ≥ 6) (ht : t = r / 2 - 2) :
    ∑ i ∈ range t, splitCoeff r t i = 2 * r.choose 3 := by
  have ht0 : 0 < t := by
    have := split_large hr ht
    omega
  cases t with
  | zero => omega
  | succ n =>
    rw [sum_range_succ]
    have hfirst : ∑ i ∈ range n, splitCoeff r (n + 1) i = ∑ i ∈ range n, (i + 1) := by
      apply sum_congr rfl
      intro i hi
      have hin : i < n := mem_range.mp hi
      simp [splitCoeff, show i + 1 < n + 1 by omega]
    rw [hfirst, sum_range_add_one]
    have hlast : splitCoeff r (n + 1) n = 2 * r.choose 3 - (n + 1).choose 2 := by
      simp [splitCoeff]
    rw [hlast]
    have hb := split_bound hr ht
    omega

#print axioms splitCoeff_pos
#print axioms splitCoeff_injOn
#print axioms sum_splitCoeff

/- ===== OddIdentity.lean ===== -/

open scoped BigOperators
open Finset

lemma odd_binomial_int (x y : ℤ) (r : ℕ) :
    (x + y) ^ r = (x - y) ^ r +
      ∑ j ∈ range (r + 1), if Odd j then
        2 * (x ^ (r - j) * y ^ j * (r.choose j : ℤ)) else 0 := by
  let F : ℕ → ℤ := fun j => x ^ (r - j) * y ^ j * (r.choose j : ℤ)
  have hadd : (x + y) ^ r = ∑ j ∈ range (r + 1), F j := by
    calc
      (x + y) ^ r = ∑ j ∈ range (r + 1),
          x ^ j * y ^ (r - j) * (r.choose j : ℤ) := add_pow x y r
      _ = ∑ j ∈ range (r + 1), F (r - j) := by
        apply sum_congr rfl
        intro j hj
        have hjr : j ≤ r := by simpa [mem_range] using Nat.lt_succ_iff.mp (mem_range.mp hj)
        simp only [F]
        have hsubsub : r - (r - j) = j := by omega
        rw [hsubsub, Nat.choose_symm hjr]
      _ = ∑ j ∈ range (r + 1), F j := sum_range_reflect F (r + 1)
  have hsub : (x - y) ^ r = ∑ j ∈ range (r + 1), (-1 : ℤ) ^ j * F j := by
    let H : ℕ → ℤ := fun j =>
      (-1 : ℤ) ^ (j + r) * x ^ j * y ^ (r - j) * (r.choose j : ℤ)
    calc
      (x - y) ^ r = ∑ j ∈ range (r + 1), H j := sub_pow x y r
      _ = ∑ j ∈ range (r + 1), H (r - j) := (sum_range_reflect H (r + 1)).symm
      _ = ∑ j ∈ range (r + 1), (-1 : ℤ) ^ j * F j := by
        apply sum_congr rfl
        intro j hj
        have hjr : j ≤ r := by simpa using Nat.lt_succ_iff.mp (mem_range.mp hj)
        simp only [H, F]
        have hsubsub : r - (r - j) = j := by omega
        rw [hsubsub, Nat.choose_symm hjr]
        have he : r - j + r = j + 2 * (r - j) := by omega
        rw [he, pow_add]
        simp [mul_pow]
        ring
  change (x + y) ^ r = (x - y) ^ r +
    ∑ j ∈ range (r + 1), if Odd j then 2 * F j else 0
  rw [hadd, hsub]
  have hterm : ∀ j ∈ range (r + 1),
      (if Odd j then 2 * F j else 0) = F j - (-1 : ℤ) ^ j * F j := by
    intro j hj
    rcases Nat.even_or_odd j with he | ho
    · rw [if_neg (Nat.not_odd_iff_even.mpr he), he.neg_one_pow]
      ring
    · rw [if_pos ho, ho.neg_one_pow]
      ring
  calc
    ∑ j ∈ range (r + 1), F j =
        (∑ j ∈ range (r + 1), (-1 : ℤ) ^ j * F j) +
          ∑ j ∈ range (r + 1), (F j - (-1 : ℤ) ^ j * F j) := by
            rw [sum_sub_distrib]
            abel
    _ = (∑ j ∈ range (r + 1), (-1 : ℤ) ^ j * F j) +
          ∑ j ∈ range (r + 1), if Odd j then 2 * F j else 0 := by
            congr 1
            exact sum_congr rfl (fun j hj => (hterm j hj).symm)

lemma odd_binomial_nat (x y r : ℕ) (hyx : y ≤ x) :
    (x + y) ^ r = (x - y) ^ r +
      ∑ j ∈ (range (r + 1)).filter Odd, 2 * r.choose j * x ^ (r - j) * y ^ j := by
  have h := odd_binomial_int (x : ℤ) (y : ℤ) r
  rw [← Int.natCast_sub hyx] at h
  have h' : ((x : ℤ) + (y : ℤ)) ^ r = ((x : ℤ) - (y : ℤ)) ^ r +
      ∑ j ∈ range (r + 1), if Odd j then
        2 * (r.choose j : ℤ) * (x : ℤ) ^ (r - j) * (y : ℤ) ^ j else 0 := by
    rw [h, Int.natCast_sub hyx]
    congr 1
    apply sum_congr rfl
    intro j hj
    split_ifs <;> ring
  rw [show (∑ j ∈ (range (r + 1)).filter Odd,
      2 * r.choose j * x ^ (r - j) * y ^ j) =
      ∑ j ∈ range (r + 1), if Odd j then
        2 * r.choose j * x ^ (r - j) * y ^ j else 0 by
    rw [Finset.sum_filter]]
  exact_mod_cast h'


#print axioms odd_binomial_int
#print axioms odd_binomial_nat

/- ===== Package.lean ===== -/

open scoped BigOperators
open Finset

def oddIndices (r : ℕ) : Finset ℕ := (range (r + 1)).filter Odd
def mainIndices (r : ℕ) : Finset ℕ := (oddIndices r).erase 3
def unsplitLeg (r q B j : ℕ) : ℕ := leg r q B (2 * r.choose j) j
def splitLeg (r t q B i : ℕ) : ℕ := leg r q B (splitCoeff r t i) 3

def constructSet (r t q B : ℕ) : Finset ℕ :=
  insert ((q ^ r - B ^ r) ^ r)
    ((mainIndices r).image (unsplitLeg r q B) ∪
      (range t).image (splitLeg r t q B))

lemma oddIndices_mem_iff {r j : ℕ} : j ∈ oddIndices r ↔ j ≤ r ∧ Odd j := by
  simp [oddIndices, Nat.lt_succ_iff]

lemma mainIndices_mem_iff {r j : ℕ} : j ∈ mainIndices r ↔ j ≠ 3 ∧ j ≤ r ∧ Odd j := by
  rw [mainIndices, mem_erase, oddIndices_mem_iff]

lemma odd_of_mem_main {r j : ℕ} (hj : j ∈ mainIndices r) : Odd j := (mainIndices_mem_iff.mp hj).2.2
lemma le_of_mem_main {r j : ℕ} (hj : j ∈ mainIndices r) : j ≤ r := (mainIndices_mem_iff.mp hj).2.1
lemma ne_three_of_mem_main {r j : ℕ} (hj : j ∈ mainIndices r) : j ≠ 3 := (mainIndices_mem_iff.mp hj).1
lemma pos_of_mem_main {r j : ℕ} (hj : j ∈ mainIndices r) : 0 < j := (odd_of_mem_main hj).pos

lemma choose_coeff_pos {r j : ℕ} (hj : j ≤ r) : 0 < 2 * r.choose j :=
  Nat.mul_pos (by decide) (Nat.choose_pos hj)

lemma unsplitLeg_injOn {r t q B : ℕ} (hr : 6 ≤ r) (ht : t = r / 2 - 2)
    (hq : q.Prime) (hB : 1 < B) (hBq : B < q)
    (hUq : ∀ j, j ≤ r → 2 * r.choose j < q) :
    Set.InjOn (unsplitLeg r q B) (↑(mainIndices r) : Set ℕ) := by
  intro j hj k hk heq
  have hjr := le_of_mem_main hj
  have hkr := le_of_mem_main hk
  have hqc : ¬ q ∣ 2 * r.choose j := nat_prime_not_dvd_of_pos_of_lt hq (choose_coeff_pos hjr) (hUq j hjr)
  have hqd : ¬ q ∣ 2 * r.choose k := nat_prime_not_dvd_of_pos_of_lt hq (choose_coeff_pos hkr) (hUq k hkr)
  have hqB : ¬ q ∣ B := nat_prime_not_dvd_of_pos_of_lt hq (by omega) hBq
  have hf := leg_factorization_inj hq (choose_coeff_pos hjr).ne' (choose_coeff_pos hkr).ne'
    (by omega : B ≠ 0) hqc hqd hqB heq
  omega

lemma splitLeg_injOn {r t q B : ℕ} (hr : 6 ≤ r) (ht : t = r / 2 - 2)
    (hq : q.Prime) (hB : 1 < B) (hBq : B < q)
    (hVq : ∀ i, i < t → splitCoeff r t i < q) :
    Set.InjOn (splitLeg r t q B) (↑(range t) : Set ℕ) := by
  intro i hi j hj heq
  apply splitCoeff_injOn hr ht hi hj
  have heq' : splitCoeff r t i *
      ((q ^ r) ^ (r - 3) * (B ^ r) ^ 3) =
      splitCoeff r t j * ((q ^ r) ^ (r - 3) * (B ^ r) ^ 3) := by
    simpa only [splitLeg, leg, mul_assoc] using heq
  have hF : 0 < (q ^ r) ^ (r - 3) * (B ^ r) ^ 3 := by
    have : 0 < q := hq.pos
    have : 0 < B := by omega
    positivity
  exact Nat.eq_of_mul_eq_mul_right hF heq' 

lemma unsplit_disjoint_split {r t q B : ℕ} (hr : 6 ≤ r) (ht : t = r / 2 - 2)
    (hq : q.Prime) (hB : 1 < B) (hBq : B < q)
    (hUq : ∀ j, j ≤ r → 2 * r.choose j < q)
    (hVq : ∀ i, i < t → splitCoeff r t i < q) :
    Disjoint ((mainIndices r).image (unsplitLeg r q B))
      ((range t).image (splitLeg r t q B)) := by
  rw [Finset.disjoint_left]
  intro a ha hb
  obtain ⟨j, hj, rfl⟩ := mem_image.mp ha
  obtain ⟨i, hi, heq⟩ := mem_image.mp hb
  have hjr := le_of_mem_main hj
  have hit := mem_range.mp hi
  have hcp := splitCoeff_pos hr ht hit
  have hqc : ¬ q ∣ 2 * r.choose j := nat_prime_not_dvd_of_pos_of_lt hq (choose_coeff_pos hjr) (hUq j hjr)
  have hqd : ¬ q ∣ splitCoeff r t i := nat_prime_not_dvd_of_pos_of_lt hq hcp (hVq i hit)
  have hqB : ¬ q ∣ B := nat_prime_not_dvd_of_pos_of_lt hq (by omega) hBq
  have hf := leg_factorization_inj hq (choose_coeff_pos hjr).ne' hcp.ne'
    (by omega : B ≠ 0) hqc hqd hqB heq.symm
  have : j = 3 := by omega
  exact ne_three_of_mem_main hj this

lemma diff_not_mem_unsplit {r t q B : ℕ} (hr : 6 ≤ r) (ht : t = r / 2 - 2)
    (hq : q.Prime) (hB : 1 < B) (hBq : B < q) :
    (q ^ r - B ^ r) ^ r ∉ (mainIndices r).image (unsplitLeg r q B) := by
  intro h
  obtain ⟨j, hj, heq⟩ := mem_image.mp h
  have hYX : B ^ r ≤ q ^ r := by gcongr
  have hqB : q.Coprime B := hq.coprime_iff_not_dvd.mpr
    (nat_prime_not_dvd_of_pos_of_lt hq (by omega) hBq)
  have hcop := diff_coprime_B (by omega : 0 < r) hYX hqB
  exact diff_ne_leg (by omega) (pos_of_mem_main hj) (by omega) hcop heq.symm

lemma diff_not_mem_split {r t q B : ℕ} (hr : 6 ≤ r) (ht : t = r / 2 - 2)
    (hq : q.Prime) (hB : 1 < B) (hBq : B < q) :
    (q ^ r - B ^ r) ^ r ∉ (range t).image (splitLeg r t q B) := by
  intro h
  obtain ⟨i, hi, heq⟩ := mem_image.mp h
  have hYX : B ^ r ≤ q ^ r := by gcongr
  have hqB : q.Coprime B := hq.coprime_iff_not_dvd.mpr
    (nat_prime_not_dvd_of_pos_of_lt hq (by omega) hBq)
  have hcop := diff_coprime_B (by omega : 0 < r) hYX hqB
  exact diff_ne_leg (by omega) (by decide : 0 < 3) (by omega) hcop heq.symm

lemma constructSet_card {r t q B : ℕ} (hr : 6 ≤ r) (ht : t = r / 2 - 2)
    (hq : q.Prime) (hB : 1 < B) (hBq : B < q)
    (hUq : ∀ j, j ≤ r → 2 * r.choose j < q)
    (hVq : ∀ i, i < t → splitCoeff r t i < q) :
    (constructSet r t q B).card = r - 2 := by
  have hUinj := unsplitLeg_injOn hr ht hq hB hBq hUq
  have hVinj := splitLeg_injOn hr ht hq hB hBq hVq
  have hdisj := unsplit_disjoint_split hr ht hq hB hBq hUq hVq
  have hDU := diff_not_mem_unsplit hr ht hq hB hBq
  have hDV := diff_not_mem_split hr ht hq hB hBq
  have hD : (q ^ r - B ^ r) ^ r ∉
      (mainIndices r).image (unsplitLeg r q B) ∪ (range t).image (splitLeg r t q B) := by
    simp only [mem_union, not_or]
    exact ⟨hDU, hDV⟩
  have h3 : 3 ∈ oddIndices r := oddIndices_mem_iff.mpr ⟨by omega, by decide⟩
  have hoc : (oddIndices r).card = (r + 1) / 2 := odd_range_card r
  rw [constructSet, card_insert_of_notMem hD,
    card_union_of_disjoint hdisj, card_image_iff.mpr hUinj, card_image_iff.mpr hVinj,
    mainIndices, card_erase_of_mem h3, card_range, hoc]
  omega

lemma sum_splitLegs {r t q B : ℕ} (hr : 6 ≤ r) (ht : t = r / 2 - 2)
    (hVinj : Set.InjOn (splitLeg r t q B) (↑(range t) : Set ℕ)) :
    ∑ a ∈ (range t).image (splitLeg r t q B), a = unsplitLeg r q B 3 := by
  rw [sum_image hVinj]
  calc
    ∑ i ∈ range t, splitLeg r t q B i =
        (∑ i ∈ range t, splitCoeff r t i) * ((q ^ r) ^ (r - 3) * (B ^ r) ^ 3) := by
      rw [Finset.sum_mul]
      apply sum_congr rfl
      intro i hi
      simp only [splitLeg, leg, mul_assoc]
    _ = unsplitLeg r q B 3 := by
      rw [sum_splitCoeff hr ht]
      simp only [unsplitLeg, leg, mul_assoc]

lemma constructSet_sum {r t q B : ℕ} (hr : 6 ≤ r) (ht : t = r / 2 - 2)
    (hq : q.Prime) (hB : 1 < B) (hBq : B < q)
    (hUq : ∀ j, j ≤ r → 2 * r.choose j < q)
    (hVq : ∀ i, i < t → splitCoeff r t i < q) (hYX : B ^ r ≤ q ^ r) :
    ∑ a ∈ constructSet r t q B, a = (q ^ r + B ^ r) ^ r := by
  have hUinj := unsplitLeg_injOn hr ht hq hB hBq hUq
  have hVinj := splitLeg_injOn hr ht hq hB hBq hVq
  have hdisj := unsplit_disjoint_split hr ht hq hB hBq hUq hVq
  have hDU := diff_not_mem_unsplit hr ht hq hB hBq
  have hDV := diff_not_mem_split hr ht hq hB hBq
  have hD : (q ^ r - B ^ r) ^ r ∉
      (mainIndices r).image (unsplitLeg r q B) ∪ (range t).image (splitLeg r t q B) := by
    simp only [mem_union, not_or]
    exact ⟨hDU, hDV⟩
  have h3 : 3 ∈ oddIndices r := oddIndices_mem_iff.mpr ⟨by omega, by decide⟩
  rw [constructSet, sum_insert hD, sum_union hdisj,
    sum_image hUinj, sum_splitLegs hr ht hVinj]
  have he := Finset.sum_erase_add (oddIndices r) (unsplitLeg r q B) h3
  rw [mainIndices, he]
  exact (odd_binomial_nat (q ^ r) (B ^ r) r hYX).symm

lemma mem_constructSet {r t q B a : ℕ} :
    a ∈ constructSet r t q B ↔ a = (q ^ r - B ^ r) ^ r ∨
      (∃ j ∈ mainIndices r, unsplitLeg r q B j = a) ∨
      (∃ i ∈ range t, splitLeg r t q B i = a) := by
  simp [constructSet]

lemma constructSet_coprime {r t q B : ℕ} (hr : 6 ≤ r) (ht : t = r / 2 - 2)
    (hq : q.Prime) (hB : 1 < B) (hBq : B < q)
    (hUB : ∀ j, j ≤ r → 2 * r.choose j ∣ B) :
    (constructSet r t q B).Coprime := by
  have hr0 : 0 < r := by omega
  have hYX : B ^ r ≤ q ^ r := Nat.pow_le_pow_left hBq.le r
  have hqnotB : ¬ q ∣ B := nat_prime_not_dvd_of_pos_of_lt hq (by omega) hBq
  have hqcop : q.Coprime B := hq.coprime_iff_not_dvd.mpr hqnotB
  apply Nat.eq_one_iff_not_exists_prime_dvd.mpr
  intro p hp hpg
  apply hp.ne_one
  apply Nat.dvd_one.mp
  rw [← hqcop]
  have hDmem : (q ^ r - B ^ r) ^ r ∈ constructSet r t q B := by
    rw [mem_constructSet]
    exact Or.inl rfl
  have h1mem : unsplitLeg r q B 1 ∈ constructSet r t q B := by
    rw [mem_constructSet]
    exact Or.inr (Or.inl ⟨1, mainIndices_mem_iff.mpr ⟨by decide, by omega, by decide⟩, rfl⟩)
  have hpD : p ∣ (q ^ r - B ^ r) ^ r := hpg.trans (Finset.gcd_dvd hDmem)
  have hpU : p ∣ unsplitLeg r q B 1 := hpg.trans (Finset.gcd_dvd h1mem)
  have hpbase : p ∣ q ^ r - B ^ r := hp.dvd_of_dvd_pow hpD
  have hpq_or_hpB : p ∣ q ∨ p ∣ B := by
    unfold unsplitLeg leg at hpU
    rcases hp.dvd_mul.mp hpU with h | h
    · rcases hp.dvd_mul.mp h with h | h
      · exact Or.inr (h.trans (hUB 1 (by omega)))
      · exact Or.inl (hp.dvd_of_dvd_pow (hp.dvd_of_dvd_pow h))
    · exact Or.inr (hp.dvd_of_dvd_pow (hp.dvd_of_dvd_pow h))
  have hpq : p ∣ q := by
    rcases hpq_or_hpB with hpq | hpB
    · exact hpq
    · have hpBp : p ∣ B ^ r := hpB.trans (dvd_pow_self B hr0.ne')
      have hsum := (Nat.dvd_add_iff_left hpBp).mp hpbase
      rw [Nat.sub_add_cancel hYX] at hsum
      exact hp.dvd_of_dvd_pow hsum
  have hpB : p ∣ B := by
    have hpqp : p ∣ q ^ r := hpq.trans (dvd_pow_self q hr0.ne')
    have hsum : p ∣ (q ^ r - B ^ r) + B ^ r := by
      rw [Nat.sub_add_cancel hYX]
      exact hpqp
    have hpBp : p ∣ B ^ r := (Nat.dvd_add_iff_right hpbase).mpr hsum
    exact hp.dvd_of_dvd_pow hpBp
  exact Nat.dvd_gcd hpq hpB

lemma constructSet_pos_full {r t q B : ℕ} (hr : 6 ≤ r) (ht : t = r / 2 - 2)
    (hq : q.Prime) (hB : 1 < B) (hBq : B < q)
    (hUq : ∀ j, j ≤ r → 2 * r.choose j < q)
    (hVq : ∀ i, i < t → splitCoeff r t i < q)
    (hUB : ∀ j, j ≤ r → 2 * r.choose j ∣ B)
    (hVB : ∀ i, i < t → splitCoeff r t i ∣ B) :
    ∀ s ∈ constructSet r t q B, 0 < s ∧ r.Full s := by
  have hr0 : 0 < r := by omega
  have hqB : ¬ q ∣ B := nat_prime_not_dvd_of_pos_of_lt hq (by omega) hBq
  have hYX : B ^ r < q ^ r := Nat.pow_lt_pow_left hBq hr0.ne'
  intro s hs
  rw [mem_constructSet] at hs
  rcases hs with rfl | ⟨j, hj, rfl⟩ | ⟨i, hi, rfl⟩
  · exact ⟨Nat.pow_pos (Nat.sub_pos_of_lt hYX), full_pow _ _ hr0.ne'⟩
  · have hjr := le_of_mem_main hj
    have hcp := choose_coeff_pos hjr
    have hqc := nat_prime_not_dvd_of_pos_of_lt hq hcp (hUq j hjr)
    exact ⟨leg_pos hq.pos (by omega) hcp,
      leg_full hr0 (pos_of_mem_main hj) hjr hq (hUB j hjr) hqc hqB⟩
  · have hit := mem_range.mp hi
    have hcp := splitCoeff_pos hr ht hit
    have hqc := nat_prime_not_dvd_of_pos_of_lt hq hcp (hVq i hit)
    exact ⟨leg_pos hq.pos (by omega) hcp,
      leg_full hr0 (by decide) (by omega) hq (hVB i hit) hqc hqB⟩

lemma constructSet_full_sum {r t q B : ℕ} (hr : 6 ≤ r) (ht : t = r / 2 - 2)
    (hq : q.Prime) (hB : 1 < B) (hBq : B < q)
    (hUq : ∀ j, j ≤ r → 2 * r.choose j < q)
    (hVq : ∀ i, i < t → splitCoeff r t i < q) :
    r.Full (∑ s ∈ constructSet r t q B, s) := by
  rw [constructSet_sum hr ht hq hB hBq hUq hVq (Nat.pow_le_pow_left hBq.le r)]
  exact full_pow _ _ (by omega)


#print axioms constructSet_card
#print axioms constructSet_sum
#print axioms constructSet_coprime
#print axioms constructSet_pos_full
#print axioms constructSet_full_sum

/- ===== Final.lean ===== -/

open scoped BigOperators
open Finset
open Nat

namespace Erdos939

def Erdos939Sums (r : ℕ) :=
    {S : Finset ℕ | S.card = r - 2 ∧ S.Coprime ∧ r.Full (∑ s ∈ S, s) ∧
      ∀ s ∈ S, 0 < s ∧ r.Full s}

lemma coeff_le_two_pow_succ (r j : ℕ) : 2 * r.choose j ≤ 2 ^ (r + 1) := by
  calc
    2 * r.choose j ≤ 2 * 2 ^ r := Nat.mul_le_mul_left 2 (Nat.choose_le_two_pow r j)
    _ = 2 ^ (r + 1) := by rw [pow_succ]; ring

lemma split_le_two_pow_succ {r t i : ℕ} (hr : 6 ≤ r) (ht : t = r / 2 - 2) (hi : i < t) :
    splitCoeff r t i ≤ 2 ^ (r + 1) :=
  (splitCoeff_le hr ht hi).trans (coeff_le_two_pow_succ r 3)

theorem main : ∀ r ≥ 6, (Erdos939Sums r).Nonempty := by
  intro r hr
  let t : ℕ := r / 2 - 2
  let N : ℕ := 2 ^ (r + 1)
  let B : ℕ := N.factorial
  have ht : t = r / 2 - 2 := rfl
  have hN2 : 2 ≤ N := by
    dsimp [N]
    rw [pow_succ]
    have hp : 0 < 2 ^ r := pow_pos (by decide) r
    omega
  have hNB : N ≤ B := by
    dsimp [B]
    exact Nat.self_le_factorial N
  have hB : 1 < B := by omega
  have hUB : ∀ j, j ≤ r → 2 * r.choose j ∣ B := by
    intro j hj
    exact Nat.dvd_factorial (choose_coeff_pos hj) (coeff_le_two_pow_succ r j)
  have hVB : ∀ i, i < t → splitCoeff r t i ∣ B := by
    intro i hi
    exact Nat.dvd_factorial (splitCoeff_pos hr ht hi) (split_le_two_pow_succ hr ht hi)
  obtain ⟨q, hBq0, hq⟩ := Nat.exists_infinite_primes (B + 1)
  have hBq : B < q := by omega
  have hUq : ∀ j, j ≤ r → 2 * r.choose j < q := by
    intro j hj
    have hle := Nat.le_of_dvd (by omega : 0 < B) (hUB j hj)
    omega
  have hVq : ∀ i, i < t → splitCoeff r t i < q := by
    intro i hi
    have hle := Nat.le_of_dvd (by omega : 0 < B) (hVB i hi)
    omega
  refine ⟨constructSet r t q B, ?_⟩
  change (constructSet r t q B).card = r - 2 ∧ (constructSet r t q B).Coprime ∧
    r.Full (∑ s ∈ constructSet r t q B, s) ∧
      ∀ s ∈ constructSet r t q B, 0 < s ∧ r.Full s
  exact ⟨constructSet_card hr ht hq hB hBq hUq hVq,
    constructSet_coprime hr ht hq hB hBq hUB,
    constructSet_full_sum hr ht hq hB hBq hUq hVq,
    constructSet_pos_full hr ht hq hB hBq hUq hVq hUB hVB⟩

example : (Erdos939Sums 6).Nonempty := main 6 (by decide)
example : (Erdos939Sums 7).Nonempty := main 7 (by decide)
example : (Erdos939Sums 8).Nonempty := main 8 (by decide)
example : ({16, 16} : Finset ℕ).card = 1 := by decide

#print axioms main
end Erdos939

#check Erdos939.main
#print Erdos939.Erdos939Sums
#print axioms Erdos939.main

import OddIdentity
import Split
import Guards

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

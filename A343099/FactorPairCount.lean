import A343099.Structural

/-!
# A343099: the exact number of coprime factorisations

For `n > 0` the number of coprime factorisations `n = u * v` with `u ≤ v` is
exactly `2^(ω(n) - 1)`.  `A343099.Boundary.factorPairs_lower` gives `≥`; here we
prove `≤` by exhibiting every factor pair as a normalized pair
`(fpart n S, fpart n (primeFactors n \ S))`, so that `factorPairs n` is covered
by the `2^(ω(n)-1)` subsets of `primeFactors n \ {p₀}`.
-/

namespace A343099.AmbigCount

open Finset

lemma factorization_eq_of_coprime_dvd {n w p : ℕ} (hw : w ≠ 0) (hdiv : w ∣ n)
    (hcop : Nat.gcd w (n / w) = 1) (hpw : p ∣ w) (hp : p.Prime) :
    w.factorization p = n.factorization p := by
  have hn : n ≠ 0 := by
    rintro rfl
    rw [Nat.zero_div, Nat.gcd_zero_right] at hcop
    rw [hcop] at hpw
    exact hp.not_dvd_one hpw
  have hnw : n / w ≠ 0 := by
    rw [Nat.div_ne_zero_iff]
    exact ⟨hw, Nat.le_of_dvd (Nat.pos_of_ne_zero hn) hdiv⟩
  have hfac : n.factorization p = w.factorization p + (n / w).factorization p := by
    conv_lhs => rw [← Nat.mul_div_cancel' hdiv]
    rw [Nat.factorization_mul hw hnw]
    rfl
  have hzero : (n / w).factorization p = 0 := by
    apply Nat.factorization_eq_zero_of_not_dvd
    intro hdvd
    have hgcd : p ∣ Nat.gcd w (n / w) := Nat.dvd_gcd hpw hdvd
    rw [hcop] at hgcd
    exact hp.not_dvd_one hgcd
  omega

/-- A divisor `w` of `n` that is coprime to its cofactor is the `S`-part of `n`
for `S = w.primeFactors`. -/
lemma fpart_primeFactors {n w : ℕ} (hw : w ≠ 0) (hdiv : w ∣ n)
    (hcop : Nat.gcd w (n / w) = 1) :
    A343099.Boundary.fpart n w.primeFactors = w := by
  conv_rhs => rw [Nat.prod_primeFactors_pow_factorization hw]
  rw [A343099.Boundary.fpart]
  apply Finset.prod_congr rfl
  intro p hp
  have hpp : p.Prime := Nat.prime_of_mem_primeFactors hp
  have hpw : p ∣ w := (Nat.mem_primeFactors.mp hp).2.1
  rw [factorization_eq_of_coprime_dvd hw hdiv hcop hpw hpp]

/-- Every factor pair is of the normalized form `fpart` on a subset of the primes. -/
theorem factorPairs_card_le {n : ℕ} (hn : 0 < n) :
    (A343099.Boundary.factorPairs n).card ≤ 2 ^ (n.primeFactors.card - 1) := by
  rcases Nat.lt_or_ge n 2 with h1 | h1
  · have hn1 : n = 1 := by omega
    subst hn1
    have hfr : A343099.Boundary.factorPairs 1 = {(1, 1)} := by decide
    rw [hfr, Nat.primeFactors_one]
    decide
  · have hn1 : n ≠ 1 := by omega
    have hP0 : n ≠ 0 := by omega
    obtain ⟨p, hp, hpd⟩ := Nat.exists_prime_and_dvd hn1
    have hne : n.primeFactors.Nonempty := ⟨p, Nat.mem_primeFactors.mpr ⟨hp, hpd, hP0⟩⟩
    obtain ⟨p₀, hp₀⟩ := hne
    have hp₀dvd : p₀ ∣ n := (Nat.mem_primeFactors.mp hp₀).2.1
    set g : Finset ℕ → ℕ × ℕ := fun S =>
      (min (A343099.Boundary.fpart n S) (A343099.Boundary.fpart n (n.primeFactors \ S)),
       max (A343099.Boundary.fpart n S) (A343099.Boundary.fpart n (n.primeFactors \ S)))
      with hg
    have hsub : ∀ S ∈ (n.primeFactors.erase p₀).powerset,
        g S ∈ A343099.Boundary.factorPairs n := by
      intro S hS
      rw [Finset.mem_powerset] at hS
      have hS' : S ⊆ n.primeFactors := fun p hp => (Finset.mem_erase.mp (hS hp)).2
      have ha : 0 < A343099.Boundary.fpart n S := A343099.Boundary.fpart_pos hS'
      have hb : 0 < A343099.Boundary.fpart n (n.primeFactors \ S) :=
        A343099.Boundary.fpart_pos Finset.sdiff_subset
      have hmul : A343099.Boundary.fpart n S *
          A343099.Boundary.fpart n (n.primeFactors \ S) = n :=
        A343099.Boundary.fpart_mul_compl hP0 hS'
      have hcop : Nat.Coprime (A343099.Boundary.fpart n S)
          (A343099.Boundary.fpart n (n.primeFactors \ S)) :=
        A343099.Boundary.fpart_coprime hS'
      rw [A343099.Boundary.factorPairs, Finset.mem_filter, Finset.mem_product,
        Finset.mem_range, Finset.mem_range]
      refine ⟨⟨?_, ?_⟩, min_le_max, ?_, ?_⟩
      · -- first coordinate is at most n
        simp only [hg]
        have h2 : min (A343099.Boundary.fpart n S)
            (A343099.Boundary.fpart n (n.primeFactors \ S)) ≤
            A343099.Boundary.fpart n S * A343099.Boundary.fpart n (n.primeFactors \ S) :=
          le_trans (min_le_left _ _)
            (Nat.le_mul_of_pos_right (n := A343099.Boundary.fpart n S) hb)
        omega
      · -- second coordinate is at most n
        simp only [hg]
        have h2 : max (A343099.Boundary.fpart n S)
             (A343099.Boundary.fpart n (n.primeFactors \ S)) ≤
            A343099.Boundary.fpart n S * A343099.Boundary.fpart n (n.primeFactors \ S) :=
          max_le (Nat.le_mul_of_pos_right (n := A343099.Boundary.fpart n S) hb)
            (Nat.le_mul_of_pos_left (n := A343099.Boundary.fpart n S)
              (A343099.Boundary.fpart n (n.primeFactors \ S)) ha)
        omega
      · show min (A343099.Boundary.fpart n S)
            (A343099.Boundary.fpart n (n.primeFactors \ S)) *
            max (A343099.Boundary.fpart n S) (A343099.Boundary.fpart n (n.primeFactors \ S)) = n
        rw [A343099.Boundary.min_mul_max_eq]
        exact hmul
      · show Nat.Coprime (min (A343099.Boundary.fpart n S)
            (A343099.Boundary.fpart n (n.primeFactors \ S)))
            (max (A343099.Boundary.fpart n S) (A343099.Boundary.fpart n (n.primeFactors \ S)))
        exact A343099.Boundary.coprime_min_max hcop
    have hcover : A343099.Boundary.factorPairs n ⊆ (n.primeFactors.erase p₀).powerset.image g := by
      intro q hq
      obtain ⟨-, hle, huv, hcop⟩ := Finset.mem_filter.mp hq
      have hq1 : 0 < q.1 := by
        rcases Nat.eq_zero_or_pos q.1 with h | h
        · rw [h, Nat.zero_mul] at huv; omega
        · exact h
      have hq2 : 0 < q.2 := by
        rcases Nat.eq_zero_or_pos q.2 with h | h
        · rw [h, Nat.mul_zero] at huv; omega
        · exact h
      by_cases hpu : p₀ ∣ q.1
      · -- the prime p₀ sits in q.1, so the p₀-free member is q.2
        have hpv : ¬ p₀ ∣ q.2 := by
          intro hd
          have hg : p₀ ∣ Nat.gcd q.1 q.2 := Nat.dvd_gcd hpu hd
          rw [show Nat.gcd q.1 q.2 = 1 from hcop] at hg
          exact (Nat.mem_primeFactors.mp hp₀).1.not_dvd_one hg
        have hdiv : q.2 ∣ n := ⟨q.1, by rw [Nat.mul_comm]; exact huv.symm⟩
        have hcopw : Nat.gcd q.2 (n / q.2) = 1 := by
          have hq : n / q.2 = q.1 := by
            rw [← huv, Nat.mul_comm]
            exact Nat.mul_div_cancel_left q.1 (n := q.2) hq2
          rw [hq]
          exact hcop.symm
        have hfp : A343099.Boundary.fpart n q.2.primeFactors = q.2 :=
          fpart_primeFactors (by omega) hdiv hcopw
        have hSsub : q.2.primeFactors ⊆ n.primeFactors.erase p₀ := by
          intro p hp
          rw [Finset.mem_erase]
          refine ⟨?_, ?_⟩
          · intro hpe
            rw [hpe] at hp
            exact hpv (Nat.dvd_of_mem_primeFactors hp)
          · exact Nat.mem_primeFactors.mpr
              ⟨Nat.prime_of_mem_primeFactors hp,
                Nat.dvd_trans (Nat.dvd_of_mem_primeFactors hp) hdiv, hP0⟩
        have hmul2 : q.2 * A343099.Boundary.fpart n (n.primeFactors \ q.2.primeFactors) = n := by
          have := A343099.Boundary.fpart_mul_compl hP0 (n := n)
            (S := q.2.primeFactors) (fun p hp => Nat.mem_primeFactors.mpr
              ⟨Nat.prime_of_mem_primeFactors hp,
                Nat.dvd_trans (Nat.dvd_of_mem_primeFactors hp) hdiv, hP0⟩)
          rw [hfp] at this
          exact this
        have hother : A343099.Boundary.fpart n (n.primeFactors \ q.2.primeFactors) = q.1 :=
          Nat.eq_of_mul_eq_mul_left (by omega : 0 < q.2)
            (by rw [hmul2, ← huv, Nat.mul_comm])
        refine Finset.mem_image.mpr ⟨q.2.primeFactors, Finset.mem_powerset.mpr hSsub, ?_⟩
        have : g q.2.primeFactors = (min q.2 q.1, max q.2 q.1) := by
          simp only [hg, hfp, hother]
        rw [this, min_eq_right hle, max_eq_left hle]
      · -- the p₀-free member is q.1
        have hdiv : q.1 ∣ n := ⟨q.2, huv.symm⟩
        have hcopw : Nat.gcd q.1 (n / q.1) = 1 := by
          have hq : n / q.1 = q.2 := by
            rw [← huv]
            exact Nat.mul_div_right q.2 hq1
          rw [hq]
          exact hcop
        have hfp : A343099.Boundary.fpart n q.1.primeFactors = q.1 :=
          fpart_primeFactors (by omega) hdiv hcopw
        have hSsub : q.1.primeFactors ⊆ n.primeFactors.erase p₀ := by
          intro p hp
          rw [Finset.mem_erase]
          refine ⟨?_, ?_⟩
          · intro hpe
            rw [hpe] at hp
            exact hpu (Nat.dvd_of_mem_primeFactors hp)
          · exact Nat.mem_primeFactors.mpr
              ⟨Nat.prime_of_mem_primeFactors hp,
                Nat.dvd_trans (Nat.dvd_of_mem_primeFactors hp) hdiv, hP0⟩
        have hmul2 : q.1 * A343099.Boundary.fpart n (n.primeFactors \ q.1.primeFactors) = n := by
          have := A343099.Boundary.fpart_mul_compl hP0 (n := n)
            (S := q.1.primeFactors) (fun p hp => Nat.mem_primeFactors.mpr
              ⟨Nat.prime_of_mem_primeFactors hp,
                Nat.dvd_trans (Nat.dvd_of_mem_primeFactors hp) hdiv, hP0⟩)
          rw [hfp] at this
          exact this
        have hother : A343099.Boundary.fpart n (n.primeFactors \ q.1.primeFactors) = q.2 :=
          Nat.eq_of_mul_eq_mul_left (by omega : 0 < q.1)
            (by rw [hmul2, ← huv])
        refine Finset.mem_image.mpr ⟨q.1.primeFactors, Finset.mem_powerset.mpr hSsub, ?_⟩
        have : g q.1.primeFactors = (min q.1 q.2, max q.1 q.2) := by
          simp only [hg, hfp, hother]
        rw [this, min_eq_left hle, max_eq_right hle]
    calc (A343099.Boundary.factorPairs n).card
        ≤ ((n.primeFactors.erase p₀).powerset.image g).card := Finset.card_le_card hcover
      _ ≤ ((n.primeFactors.erase p₀).powerset).card := Finset.card_image_le
      _ = 2 ^ (n.primeFactors.card - 1) := by
          rw [Finset.card_powerset, Finset.card_erase_of_mem hp₀]

/-- **The exact factor-pair count**: for `n ≡ 3 (mod 8)` the reduced-form boundary
family has exactly `2^(ω(n)-1)` members. -/
theorem factorPairs_card {n : ℕ} (hn8 : n % 8 = 3) :
    (A343099.Boundary.factorPairs n).card = 2 ^ (n.primeFactors.card - 1) := by
  have hn : 0 < n := by omega
  exact Nat.le_antisymm (factorPairs_card_le hn) (A343099.Boundary.factorPairs_lower hn8)

end A343099.AmbigCount

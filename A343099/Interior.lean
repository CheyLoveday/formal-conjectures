import A343099.StructuralOma

/-!
# A343099: the strict interior split-prime form

This file proves `A343099.StrictInteriorSplitPrimeForm` unconditionally.

Given `n % 8 = 3`, an odd prime `q` with `4 * q ^ 2 < n`, and a nonzero root of
`-n` modulo `q`, we build an explicit reduced primitive positive-definite form
of discriminant `-n` that is *not* one of the `2 ^ (ω n - 1)` boundary forms of
`A343099/BoundaryLower.lean`, so `hPrim n` is strictly larger than the boundary
count.

The construction is elementary.  Reduce the root to `0 < r0 < q`, then take the
odd element `b` of the pair `{r0, q - r0}`: `b ^ 2 ≡ r0 ^ 2 ≡ -n (mod q)`, and
`b` odd with `n ≡ 3 (mod 8)` gives `b ^ 2 + n ≡ 0 (mod 4)`, hence
`4 * q ∣ b ^ 2 + n`.  Writing `b ^ 2 + n = 4 * q * c`, the triple
`(q, b, c)` is a reduced primitive form of discriminant `-n` because
`0 < b < q < c ≤ n`.  Since every boundary form satisfies `a = b` or `a = c`
(`gForm1` has `a = b`, `gForm2` has `a = c`) while the new form has
`|b| < a < c`, it is not in the boundary image.
-/

namespace A343099.Interior

open Finset

/-! ## §1. A small odd representative of a root of `-n` modulo `q` -/

/-- Reduce a nonzero root of `-n` modulo `q` into the range `(0, q)`. -/
theorem exists_reduced_root {n q r : ℕ} (hq2 : 2 ≤ q) (hqr : ¬ q ∣ r)
    (hdvd : q ∣ r ^ 2 + n) :
    ∃ r0 : ℕ, 0 < r0 ∧ r0 < q ∧ ¬ q ∣ r0 ∧ q ∣ r0 ^ 2 + n := by
  refine ⟨r % q, ?_, Nat.mod_lt _ (by omega), ?_, ?_⟩
  · rcases Nat.eq_zero_or_pos (r % q) with h | h
    · exact absurd (Nat.dvd_of_mod_eq_zero h) hqr
    · exact h
  · intro hd
    have h0 : r % q = 0 := Nat.eq_zero_of_dvd_of_lt hd (Nat.mod_lt _ (by omega))
    exact hqr (Nat.dvd_of_mod_eq_zero h0)
  · have h1 : r % q ≡ r [MOD q] := Nat.mod_modEq r q
    have h2 : (r % q) ^ 2 ≡ r ^ 2 [MOD q] := h1.pow 2
    have h3 : (r % q) ^ 2 + n ≡ r ^ 2 + n [MOD q] := h2.add (Nat.ModEq.refl n)
    have h4 : r ^ 2 + n ≡ 0 [MOD q] := Nat.modEq_zero_iff_dvd.mpr hdvd
    exact Nat.modEq_zero_iff_dvd.mp (h3.trans h4)

/-- `q - r0` is a root of `-n` modulo `q` whenever `r0` is. -/
theorem dvd_root_sub {n q r0 : ℕ} (hr0 : r0 < q) (h : q ∣ r0 ^ 2 + n) :
    q ∣ (q - r0) ^ 2 + n := by
  have hle : r0 ≤ q := hr0.le
  have hz1 : ((q - r0 : ℕ) : ℤ) = (q : ℤ) - (r0 : ℤ) := by
    push_cast [Nat.cast_sub hle]; ring
  have hid : (((q - r0) ^ 2 + n : ℕ) : ℤ) =
      (((r0 ^ 2 + n : ℕ) : ℤ)) - (2 * (r0 : ℤ) - (q : ℤ)) * (q : ℤ) := by
    have hsq : (((q - r0) ^ 2 : ℕ) : ℤ) =
        ((r0 : ℤ)) ^ 2 - (2 * (r0 : ℤ) - (q : ℤ)) * (q : ℤ) := by
      rw [show (((q - r0) ^ 2 : ℕ) : ℤ) = (((q - r0 : ℕ) : ℤ)) ^ 2 by push_cast; ring, hz1]
      ring
    rw [show (((q - r0) ^ 2 + n : ℕ) : ℤ) =
      (((q - r0) ^ 2 : ℕ) : ℤ) + (n : ℤ) by push_cast; ring, hsq]
    push_cast
    ring
  have h1 : (q : ℤ) ∣ (((r0 ^ 2 + n : ℕ) : ℤ)) := by
    obtain ⟨k, hk⟩ := h
    exact ⟨(k : ℤ), by rw [hk]; push_cast; ring⟩
  have h2 : (q : ℤ) ∣ (2 * (r0 : ℤ) - (q : ℤ)) * (q : ℤ) :=
    ⟨2 * (r0 : ℤ) - (q : ℤ), by ring⟩
  have h3 : (q : ℤ) ∣ (((q - r0) ^ 2 + n : ℕ) : ℤ) := by
    rw [hid]
    exact dvd_sub h1 h2
  exact_mod_cast h3

/-- The odd element of `{r0, q - r0}` is a small odd root of `-n` modulo `q`. -/
theorem exists_odd_root {n q r : ℕ} (hq : q.Prime) (hqodd : q % 2 = 1)
    (hqr : ¬ q ∣ r) (hdvd : q ∣ r ^ 2 + n) :
    ∃ b : ℕ, 0 < b ∧ b < q ∧ Odd b ∧ ¬ q ∣ b ∧ q ∣ b ^ 2 + n := by
  obtain ⟨r0, hr0pos, hr0lt, hr0ndvd, hr0dvd⟩ :=
    exists_reduced_root hq.two_le hqr hdvd
  by_cases hodd : Odd r0
  · exact ⟨r0, hr0pos, hr0lt, hodd, hr0ndvd, hr0dvd⟩
  · have heven0 : r0 % 2 = 0 := by
      rcases Nat.even_or_odd r0 with h | h
      · exact Nat.even_iff.mp h
      · exact absurd h hodd
    have hoddq : (q - r0) % 2 = 1 := by
      have := Nat.sub_add_cancel hr0lt.le
      omega
    refine ⟨q - r0, by omega, by omega, Nat.odd_iff.mpr hoddq, ?_,
      dvd_root_sub hr0lt hr0dvd⟩
    intro hd
    have hqq : q ∣ q := dvd_refl q
    have hsub := Nat.dvd_sub hqq hd
    rw [Nat.sub_sub_self hr0lt.le] at hsub
    exact hr0ndvd hsub

/-- An odd integer together with `n ≡ 3 (mod 8)` gives `4 ∣ b ^ 2 + n`. -/
theorem four_dvd_root {n b : ℕ} (hn8 : n % 8 = 3) (hb : Odd b) : 4 ∣ b ^ 2 + n := by
  obtain ⟨a, ha⟩ := hb
  have hb2 : b ^ 2 % 8 = 1 := by
    rw [ha]
    exact A343099.oddSquare_mod_eight a
  have h8 : (b ^ 2 + n) % 8 = 4 := by omega
  exact Nat.dvd_of_mod_eq_zero (by omega)

/-- `4` is coprime to an odd prime. -/
theorem coprime_four {q : ℕ} (hqodd : q % 2 = 1) : Nat.Coprime 4 q := by
  have h2 : Nat.Coprime 2 q := Nat.coprime_two_left.mpr (Nat.odd_iff.mpr hqodd)
  have h4 : Nat.Coprime (2 ^ 2) q := h2.pow_left 2
  simpa using h4

/-! ## §2. The interior form -/

/-- **The interior form.**  Under the hypotheses of direction (1) there is a
reduced primitive form of discriminant `-n` which is not in the image of the
boundary construction `A343099.Boundary.gForm` on `factorPairs n`. -/
theorem exists_interior_form {n q : ℕ} (hn8 : n % 8 = 3) (hq : q.Prime)
    (hqodd : q % 2 = 1) (hlarge : 4 * q ^ 2 < n)
    (hroot : A343099.NonzeroRootNegMod n q) :
    ∃ F : ℤ × ℤ × ℤ, F ∈ A343099.reducedPrimFormTriples n ∧
      (∀ p ∈ A343099.Boundary.factorPairs n,
        A343099.Boundary.gForm p.1 p.2 ≠ F) := by
  obtain ⟨r, hr, hqr, hdvd⟩ := hroot
  obtain ⟨b, hb1, hbq, hbodd, hqb, hbdvd⟩ := exists_odd_root hq hqodd hqr hdvd
  have h4 : 4 ∣ b ^ 2 + n := four_dvd_root hn8 hbodd
  have h4q : 4 * q ∣ b ^ 2 + n :=
    (coprime_four hqodd).mul_dvd_of_dvd_of_dvd h4 hbdvd
  obtain ⟨c, hc⟩ := h4q
  -- elementary bounds
  have hq1 : 1 ≤ q := by omega
  have hq2 : 2 ≤ q := hq.two_le
  have h4qpos : 0 < 4 * q := by omega
  have hn3 : 3 ≤ n := by omega
  have hqn : q ≤ n := by nlinarith
  have hbn : b ≤ n := by omega
  have hcpos : 0 < c := by
    rcases Nat.eq_zero_or_pos c with h | h
    · rw [h, mul_zero] at hc
      have hb2 : 0 < b ^ 2 := pow_pos hb1 2
      omega
    · exact h
  have hqclt : q < c := by
    have h1 : 4 * q * q < 4 * q * c := by nlinarith
    exact Nat.lt_of_mul_lt_mul_left h1
  have hcn : c ≤ n := by
    have hble : b ^ 2 ≤ q ^ 2 := Nat.pow_le_pow_left hbq.le 2
    have h1 : q ^ 2 + n ≤ 4 * q * n := by nlinarith
    have h2 : b ^ 2 + n ≤ 4 * q * n := by linarith
    rw [hc] at h2
    exact Nat.le_of_mul_le_mul_left h2 h4qpos
  -- the gcd
  have hgcdq : Nat.gcd q b = 1 := by
    have hd : Nat.gcd q b ∣ q := Nat.gcd_dvd_left q b
    rcases (Nat.dvd_prime hq).mp hd with h | h
    · exact h
    · exact absurd (h ▸ Nat.gcd_dvd_right q b) hqb
  have hgcd : Nat.gcd q (Nat.gcd b c) = 1 := by
    have h1 : Nat.gcd q (Nat.gcd b c) ∣ Nat.gcd q b :=
      Nat.dvd_gcd (Nat.gcd_dvd_left q (Nat.gcd b c))
        ((Nat.gcd_dvd_right q (Nat.gcd b c)).trans (Nat.gcd_dvd_left b c))
    rw [hgcdq] at h1
    exact Nat.dvd_one.mp h1
  -- discriminant
  have hdisc : (b : ℤ) ^ 2 - 4 * (q : ℤ) * (c : ℤ) = -(n : ℤ) := by
    have h1 : ((b ^ 2 + n : ℕ) : ℤ) = 4 * (q : ℤ) * (c : ℤ) := by
      rw [hc]; push_cast; ring
    have h2 : ((b : ℤ)) ^ 2 + (n : ℤ) = 4 * (q : ℤ) * (c : ℤ) := by
      rw [← h1]; push_cast; ring
    linarith
  refine ⟨((q : ℤ), (b : ℤ), (c : ℤ)), ?_, ?_⟩
  · -- membership
    have hmem : ((q : ℤ), (b : ℤ), (c : ℤ)) ∈ A343099.reducedPrimFormTriples n := by
      rw [A343099.reducedPrimFormTriples]
      refine Finset.mem_filter.mpr ⟨?_, ?_⟩
      · refine Finset.mem_product.mpr ⟨?_, Finset.mem_product.mpr ⟨?_, ?_⟩⟩
        · rw [Finset.mem_Icc]
          show (1 : ℤ) ≤ (q : ℤ) ∧ (q : ℤ) ≤ (n : ℤ)
          exact ⟨by exact_mod_cast hq1, by exact_mod_cast hqn⟩
        · have hb0 : (0 : ℤ) ≤ (b : ℤ) := by exact_mod_cast Nat.zero_le b
          have hn0 : (0 : ℤ) ≤ (n : ℤ) := by exact_mod_cast Nat.zero_le n
          rw [Finset.mem_Icc]
          show -(n : ℤ) ≤ (b : ℤ) ∧ (b : ℤ) ≤ (n : ℤ)
          exact ⟨by linarith, by exact_mod_cast hbn⟩
        · rw [Finset.mem_Icc]
          show (1 : ℤ) ≤ (c : ℤ) ∧ (c : ℤ) ≤ (n : ℤ)
          exact ⟨by exact_mod_cast hcpos, by exact_mod_cast hcn⟩
      · refine ⟨hdisc, ?_, ?_, ?_, ?_, ?_⟩
        · show |(b : ℤ)| ≤ (q : ℤ)
          rw [abs_of_nonneg (by exact_mod_cast Nat.zero_le b)]
          exact_mod_cast hbq.le
        · show (q : ℤ) ≤ (c : ℤ)
          exact_mod_cast hqclt.le
        · intro _
          show (0 : ℤ) ≤ (b : ℤ)
          exact_mod_cast Nat.zero_le b
        · intro _
          show (0 : ℤ) ≤ (b : ℤ)
          exact_mod_cast Nat.zero_le b
        · rw [Int.gcd_eq_natAbs, Int.gcd_eq_natAbs, Int.natAbs_natCast, Int.natAbs_natCast,
            Int.natAbs_natCast]
          exact hgcd
    exact hmem
  · -- not a boundary form
    intro p hp hEq
    have hprop : (A343099.Boundary.gForm p.1 p.2).1 = (A343099.Boundary.gForm p.1 p.2).2.1 ∨
        (A343099.Boundary.gForm p.1 p.2).1 = (A343099.Boundary.gForm p.1 p.2).2.2 := by
      by_cases h : 3 * p.1 ≤ p.2
      · left
        rw [A343099.Boundary.gForm_fst_le h, A343099.Boundary.gForm_snd_le h]
      · right
        rw [A343099.Boundary.gForm_fst_gt h, A343099.Boundary.gForm_thd_gt h]
    rw [hEq] at hprop
    have hqb' : (q : ℤ) ≠ (b : ℤ) := by
      intro hh
      have : q = b := by exact_mod_cast hh
      omega
    have hqc' : (q : ℤ) ≠ (c : ℤ) := by
      intro hh
      have : q = c := by exact_mod_cast hh
      omega
    rcases hprop with hh | hh
    · exact hqb' hh
    · exact hqc' hh

/-! ## §3. Strictness of the reduced-form count -/

/-- Any element of `reducedPrimFormTriples n` outside the boundary image makes
`hPrim n` strictly larger than the number of coprime factorisations. -/
theorem lt_hPrim_of_interior {n : ℕ} (hn8 : n % 8 = 3) (F : ℤ × ℤ × ℤ)
    (hF : F ∈ A343099.reducedPrimFormTriples n)
    (hne : ∀ p ∈ A343099.Boundary.factorPairs n, A343099.Boundary.gForm p.1 p.2 ≠ F) :
    2 ^ (n.primeFactors.card - 1) < A343099.hPrim n := by
  set S := (A343099.Boundary.factorPairs n).image
    (fun p : ℕ × ℕ => A343099.Boundary.gForm p.1 p.2) with hS
  have hinj : Set.InjOn (fun p : ℕ × ℕ => A343099.Boundary.gForm p.1 p.2)
      ↑(A343099.Boundary.factorPairs n) := by
    intro p hp q hq hpq
    exact A343099.Boundary.gForm_inj hn8 hp hq hpq
  have hcard : S.card = (A343099.Boundary.factorPairs n).card := by
    rw [hS]
    exact Finset.card_image_of_injOn hinj
  have hsub : S ⊆ A343099.reducedPrimFormTriples n := by
    intro x hx
    rw [hS] at hx
    obtain ⟨p, hp, rfl⟩ := Finset.mem_image.mp hx
    simp only [A343099.Boundary.factorPairs, Finset.mem_filter, Finset.mem_product,
      Finset.mem_range] at hp
    obtain ⟨-, hle, huv, hcop⟩ := hp
    have hu : 0 < p.1 := Nat.pos_of_ne_zero (fun h => by rw [h, zero_mul] at huv; omega)
    have hv : 0 < p.2 := Nat.pos_of_ne_zero (fun h => by rw [h, mul_zero] at huv; omega)
    exact A343099.Boundary.gForm_mem hn8 huv hcop hu hv hle
  have hproper : S ⊂ A343099.reducedPrimFormTriples n := by
    rw [Finset.ssubset_iff_of_subset hsub]
    refine ⟨F, hF, ?_⟩
    intro hFS
    rw [hS] at hFS
    obtain ⟨p, hp, hpe⟩ := Finset.mem_image.mp hFS
    exact hne p hp hpe
  have hlt : S.card < A343099.hPrim n := by
    rw [A343099.hPrim]
    exact Finset.card_lt_card hproper
  calc 2 ^ (n.primeFactors.card - 1) ≤ S.card := by
        rw [hcard]
        exact A343099.Boundary.factorPairs_lower hn8
    _ < A343099.hPrim n := hlt

/-! ## §4. The target theorem -/

/-- **`StrictInteriorSplitPrimeForm`**, proved unconditionally. -/
theorem strictInteriorSplitPrimeForm : A343099.StrictInteriorSplitPrimeForm := by
  intro n q hbad hq hqodd hlarge hroot
  have hn8 : n % 8 = 3 := hbad.1
  obtain ⟨F, hF, hne⟩ := exists_interior_form hn8 hq hqodd hlarge hroot
  exact lt_hPrim_of_interior hn8 F hF hne

end A343099.Interior

/-! ## §5. Integration with the registered reduction

`OMA.S_oeis_a343099.main_of_structural_interface` takes three inputs.  Feeding
it the theorem above removes `StrictInteriorSplitPrimeForm` from the list. -/

namespace OMA.S_oeis_a343099

/-- The registered conclusion from the **two** remaining inputs: one-sided
Gauss and the squarefree class-number comparison. -/
theorem main_of_gauss_and_comparison
    (hG : A343099.OneSidedGauss)
    (hcomp : A343099.BadSquarefreeClassNumberComparison) :
    ∀ n : ℕ, n % 8 = 3 →
      (IsSumThreeDistinctOddSquares n ↔ n ∉ exceptions) :=
  main_of_structural_interface hG A343099.Interior.strictInteriorSplitPrimeForm hcomp

/-- Alternative analytic formulation: the registered conclusion from
one-sided Gauss and the `Bad`-free reduced-form lower bound. -/
theorem main_of_gauss_and_reducedFormLowerBound
    (hG : A343099.OneSidedGauss)
    (hLB : A343099.ReducedFormLowerBound) :
    ∀ n : ℕ, n % 8 = 3 →
      (IsSumThreeDistinctOddSquares n ↔ n ∉ exceptions) :=
  main_of_reducedFormLowerBound hG A343099.Interior.strictInteriorSplitPrimeForm hLB

end OMA.S_oeis_a343099

#print axioms OMA.S_oeis_a343099.main_of_gauss_and_reducedFormLowerBound
#print axioms A343099.Interior.strictInteriorSplitPrimeForm
#print axioms OMA.S_oeis_a343099.main_of_gauss_and_comparison
#print A343099.Interior.strictInteriorSplitPrimeForm

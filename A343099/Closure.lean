import A343099.Finite

namespace A343099

/-- Scale a nonzero root of `-d` modulo `q` to a nonzero root of
`-(d*f^2)`.  The prime-support obstruction is exactly what prevents the
scaled root from becoming zero modulo `q`. -/
lemma nonzeroRootNegMod_mul_sq
    (hsupport : PrimeSupportObstruction) {d f q r : ℕ}
    (hbad : Bad (d * f ^ 2)) (hq : q.Prime) (hqmod : q % 8 = 5 ∨ q % 8 = 7)
    (hr : 0 < r) (hqr : ¬ q ∣ r) (hroot : q ∣ r ^ 2 + d) :
    NonzeroRootNegMod (d * f ^ 2) q := by
  have hqf : ¬ q ∣ f := by
    rintro ⟨k, rfl⟩
    have hqn : q ∣ d * (q * k) ^ 2 := ⟨d * q * k ^ 2, by ring⟩
    have hs := hsupport hbad hq hqn
    omega
  refine ⟨r * f, ?_, ?_, ?_⟩
  · exact mul_pos hr (Nat.pos_of_ne_zero fun hf ↦ hqf (hf ▸ dvd_zero q))
  · intro hqrf
    exact ((Nat.Prime.dvd_mul hq).mp hqrf).elim hqr hqf
  · obtain ⟨k, hk⟩ := hroot
    refine ⟨f ^ 2 * k, ?_⟩
    calc
      (r * f) ^ 2 + d * f ^ 2 = f ^ 2 * (r ^ 2 + d) := by ring
      _ = f ^ 2 * (q * k) := by rw [hk]
      _ = q * (f ^ 2 * k) := by ring

/-- One application of the small split-prime obstruction. -/
lemma false_of_bad_root
    (hsupport : PrimeSupportObstruction) (hsplit : SmallSplitPrimeObstruction)
    {d f q r : ℕ} (hbad : Bad (d * f ^ 2))
    (hq : q.Prime) (hqodd : q % 2 = 1) (hqmod : q % 8 = 5 ∨ q % 8 = 7)
    (hr : 0 < r) (hqr : ¬ q ∣ r) (hroot : q ∣ r ^ 2 + d)
    (hlarge : 4 * q ^ 2 < d * f ^ 2) : False :=
  hsplit hbad hq hqodd hlarge
    (nonzeroRootNegMod_mul_sq hsupport hbad hq hqmod hr hqr hroot)

/-- For a squarefree core, every multiplier from `9` onwards is excluded
by the split-prime table. -/
lemma false_of_bad_large_core_multiplier
    (hsupport : PrimeSupportObstruction) (hsplit : SmallSplitPrimeObstruction)
    {d f : ℕ} (hbad : Bad (d * f ^ 2)) (hd : d ∈ cores) (hf : 9 ≤ f) : False := by
  rw [mem_cores_iff] at hd
  rcases hd with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  all_goals
    have hfsq : 9 ^ 2 ≤ f ^ 2 := Nat.pow_le_pow_left hf 2
    first
    | exact false_of_bad_root hsupport hsplit hbad (q := 5) (r := 2)
        (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by nlinarith)
    | exact false_of_bad_root hsupport hsplit hbad (q := 5) (r := 1)
        (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by nlinarith)
    | exact false_of_bad_root hsupport hsplit hbad (q := 13) (r := 3)
        (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by nlinarith)
    | exact false_of_bad_root hsupport hsplit hbad (q := 23) (r := 5)
        (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by nlinarith)
    | exact false_of_bad_root hsupport hsplit hbad (q := 29) (r := 14)
        (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by nlinarith)
    | exact false_of_bad_root hsupport hsplit hbad (q := 47) (r := 5)
        (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by nlinarith)
    | exact false_of_bad_root hsupport hsplit hbad (q := 7) (r := 3)
        (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by nlinarith)
    | exact false_of_bad_root hsupport hsplit hbad (q := 23) (r := 3)
        (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by nlinarith)
    | exact false_of_bad_root hsupport hsplit hbad (q := 7) (r := 2)
        (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by nlinarith)
    | exact false_of_bad_root hsupport hsplit hbad (q := 13) (r := 6)
        (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by nlinarith)

/-- The complete multiplier-`3` computation.  Of these eleven cases, two
survive, four have explicit representations, and five are excluded by the
split-prime obstruction. -/
lemma bad_core_multiplier_three
    (hsupport : PrimeSupportObstruction) (hsplit : SmallSplitPrimeObstruction)
    {d : ℕ} (hbad : Bad (d * 3 ^ 2)) (hd : d ∈ cores) :
    d * 3 ^ 2 ∈ exceptions := by
  rw [mem_cores_iff] at hd
  rcases hd with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · decide
  · decide
  · exfalso
    exact false_of_bad_root hsupport hsplit hbad (q := 5) (r := 1)
      (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide)
  · exact (hbad.2 (by simpa using representable_387)).elim
  · exfalso
    exact false_of_bad_root hsupport hsplit hbad (q := 5) (r := 2)
      (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide)
  · exact (hbad.2 (by simpa using representable_603)).elim
  · exact (hbad.2 (by simpa using representable_1107)).elim
  · exact (hbad.2 (by simpa using representable_1467)).elim
  · exfalso
    exact false_of_bad_root hsupport hsplit hbad (q := 7) (r := 3)
      (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide)
  · exfalso
    exact false_of_bad_root hsupport hsplit hbad (q := 23) (r := 3)
      (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide)
  · exfalso
    exact false_of_bad_root hsupport hsplit hbad (q := 13) (r := 6)
      (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide)

/-- Square-multiplier elimination, conditional only on the two structural
obstructions.  No cutoff or finite-core computation is used here. -/
lemma mem_exceptions_of_bad_core_multiplier
    (hsupport : PrimeSupportObstruction) (hsplit : SmallSplitPrimeObstruction)
    {d f : ℕ} (hd : d ∈ cores) (hf : Odd f) (hbad : Bad (d * f ^ 2)) :
    d * f ^ 2 ∈ exceptions := by
  have hf5 : f = 1 ∨ f = 3 ∨ f = 5 ∨ f = 7 ∨ 9 ≤ f := by
    obtain ⟨t, ht⟩ := hf
    omega
  rcases hf5 with rfl | rfl | rfl | rfl | hf9
  · simpa using cores_subset_exceptions hd
  · exact bad_core_multiplier_three hsupport hsplit hbad hd
  · have hfn : 5 ∣ d * 5 ^ 2 := ⟨5 * d, by ring⟩
    have hs := hsupport hbad (by decide) hfn
    norm_num at hs
  · have hfn : 7 ∣ d * 7 ^ 2 := ⟨7 * d, by ring⟩
    have hs := hsupport hbad (by decide) hfn
    norm_num at hs
  · exact (false_of_bad_large_core_multiplier hsupport hsplit hbad hd hf9).elim

/-- Conditional closure of the exact A343099 characterization.  The three
explicit arguments are the mathematical input not available in this Mathlib
snapshot: the two structural obstructions and the squarefree-core theorem.
There are no hidden axioms or unfinished proofs in this reduction. -/
theorem bad_iff_mem_exceptions_of_obstructions
    (hsupport : PrimeSupportObstruction) (hsplit : SmallSplitPrimeObstruction)
    (hcores : SquarefreeCoreClassification) {n : ℕ} :
    Bad n ↔ n ∈ exceptions := by
  constructor
  · intro hn
    obtain ⟨f, d, hfactor, hdsq⟩ := exists_sq_mul_squarefree n
    have hnodd : Odd (d * f ^ 2) := by
      rw [mul_comm, hfactor]
      exact bad_odd hn
    have hf : Odd f := odd_of_mul_odd_sq hnodd
    have hdbad : Bad d := bad_squarefree_descent hn hfactor hf
    have hbad : Bad (d * f ^ 2) := by rwa [mul_comm, hfactor]
    rw [← hfactor]
    simpa [mul_comm] using mem_exceptions_of_bad_core_multiplier hsupport hsplit
      (hcores hdsq hdbad) hf hbad
  · exact bad_of_mem_exceptions

/-- Conditional closure with the analytic cutoff and finite sieve kept as
separate assumptions. -/
theorem bad_iff_mem_exceptions_of_cutoff_and_sieve
    (hsupport : PrimeSupportObstruction) (hsplit : SmallSplitPrimeObstruction)
    (hcutoff : SquarefreeCoreCutoff) (hsieve : FiniteCoreSieve) {n : ℕ} :
    Bad n ↔ n ∈ exceptions :=
  bad_iff_mem_exceptions_of_obstructions hsupport hsplit
    (coreClassification_of_cutoff_and_sieve hcutoff hsieve)

end A343099

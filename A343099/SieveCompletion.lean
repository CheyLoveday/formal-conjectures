import A343099.Sieve

namespace A343099

lemma not_squarefree_of_prime_sq_dvd {p n : ℕ} (hp : p.Prime) (hd : p * p ∣ n) :
    ¬ Squarefree n := by
  intro hn
  exact (Nat.squarefree_iff_prime_squarefree.mp hn p hp) hd

/-- The remaining arithmetic coverage equation for H3. -/
def SieveCoverage : Prop :=
  ∀ n : ℕ, n < 100000000 → n % 8 = 3 →
    (∀ q ∈ sievePrimes, ¬ (4 * q ^ 2 < n ∧ BoundedRootNegMod n q)) →
    n ∈ sieve39n

lemma representable_35 : Representable 35 := by
  apply representable_of_witness (a := 0) (b := 1) (c := 2) <;> decide

lemma representable_91 : Representable 91 := by
  apply representable_of_witness (a := 0) (b := 1) (c := 4) <;> decide

lemma representable_115 : Representable 115 := by
  apply representable_of_witness (a := 1) (b := 2) (c := 4) <;> decide

lemma representable_195 : Representable 195 := by
  apply representable_of_witness (a := 0) (b := 2) (c := 6) <;> decide

lemma representable_235 : Representable 235 := by
  apply representable_of_witness (a := 0) (b := 1) (c := 7) <;> decide

lemma representable_315 : Representable 315 := by
  apply representable_of_witness (a := 0) (b := 2) (c := 8) <;> decide

lemma representable_403 : Representable 403 := by
  apply representable_of_witness (a := 1) (b := 6) (c := 7) <;> decide

lemma representable_427 : Representable 427 := by
  apply representable_of_witness (a := 4) (b := 5) (c := 7) <;> decide

lemma representable_435 : Representable 435 := by
  apply representable_of_witness (a := 2) (b := 3) (c := 9) <;> decide

lemma representable_483 : Representable 483 := by
  apply representable_of_witness (a := 0) (b := 5) (c := 9) <;> decide

lemma representable_555 : Representable 555 := by
  apply representable_of_witness (a := 0) (b := 2) (c := 11) <;> decide

lemma representable_595 : Representable 595 := by
  apply representable_of_witness (a := 1) (b := 7) (c := 9) <;> decide

lemma representable_715 : Representable 715 := by
  apply representable_of_witness (a := 1) (b := 4) (c := 12) <;> decide

lemma representable_795 : Representable 795 := by
  apply representable_of_witness (a := 0) (b := 6) (c := 12) <;> decide

lemma representable_1155 : Representable 1155 := by
  apply representable_of_witness (a := 0) (b := 11) (c := 12) <;> decide

lemma representable_1435 : Representable 1435 := by
  apply representable_of_witness (a := 4) (b := 12) (c := 13) <;> decide

lemma representable_1995 : Representable 1995 := by
  apply representable_of_witness (a := 0) (b := 12) (c := 18) <;> decide

lemma representable_2907 : Representable 2907 := by
  apply representable_of_witness (a := 0) (b := 17) (c := 20) <;> decide

lemma representable_3003 : Representable 3003 := by
  apply representable_of_witness (a := 2) (b := 6) (c := 26) <;> decide

lemma representable_3315 : Representable 3315 := by
  apply representable_of_witness (a := 0) (b := 8) (c := 27) <;> decide

lemma representable_4075 : Representable 4075 := by
  apply representable_of_witness (a := 2) (b := 4) (c := 31) <;> decide

/-- After coverage, every squarefree bad survivor is one of the eleven cores.
The cases 27 and 99 are excluded by squarefreeness; the other 26 cases have
explicit representations. -/
lemma mem_cores_of_mem_sieve39n {n : ℕ} (hn : n ∈ sieve39n)
    (hsq : Squarefree n) (hbad : Bad n) : n ∈ cores := by
  rw [sieve39n_eq] at hn
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hn
  rcases hn with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl |
    rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl |
    rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · decide
  · decide
  · decide
  · exact ((not_squarefree_of_prime_sq_dvd (p := 3) (n := 27) (by decide) (by decide)) hsq).elim
  · exact (hbad.2 representable_35).elim
  · decide
  · decide
  · decide
  · exact (hbad.2 representable_75).elim
  · exact (hbad.2 representable_91).elim
  · exact ((not_squarefree_of_prime_sq_dvd (p := 3) (n := 99) (by decide) (by decide)) hsq).elim
  · exact (hbad.2 representable_115).elim
  · decide
  · exact (hbad.2 representable_147).elim
  · decide
  · decide
  · exact (hbad.2 representable_195).elim
  · exact (hbad.2 representable_235).elim
  · decide
  · exact (hbad.2 representable_315).elim
  · exact (hbad.2 representable_387).elim
  · exact (hbad.2 representable_403).elim
  · exact (hbad.2 representable_427).elim
  · exact (hbad.2 representable_435).elim
  · exact (hbad.2 representable_483).elim
  · exact (hbad.2 representable_555).elim
  · exact (hbad.2 representable_595).elim
  · exact (hbad.2 representable_603).elim
  · decide
  · exact (hbad.2 representable_715).elim
  · exact (hbad.2 representable_795).elim
  · exact (hbad.2 representable_1155).elim
  · exact (hbad.2 representable_1435).elim
  · exact (hbad.2 representable_1467).elim
  · exact (hbad.2 representable_1995).elim
  · exact (hbad.2 representable_2907).elim
  · exact (hbad.2 representable_3003).elim
  · exact (hbad.2 representable_3315).elim
  · exact (hbad.2 representable_4075).elim
/-- A checked coverage certificate eliminates H3 from the analytic reduction. -/
lemma finiteCoreSieve_of_coverage (hsplit : SmallSplitPrimeObstruction)
    (hcover : SieveCoverage) : FiniteCoreSieve := by
  intro d hdsq hbad hd
  by_cases hsurv : d ∈ sieve39n
  · exact mem_cores_of_mem_sieve39n hsurv hdsq hbad
  · exfalso
    have hgood : ¬ ∀ q ∈ sievePrimes,
        ¬ (4 * q ^ 2 < d ∧ BoundedRootNegMod d q) := by
      intro h
      exact hsurv (hcover d hd hbad.1 h)
    push Not at hgood
    obtain ⟨q, hq, hlarge, hroot⟩ := hgood
    have hp := mem_sievePrimes_prime hq
    exact hsplit hbad hp (mem_sievePrimes_odd hq) hlarge
      ((boundedRootNegMod_iff hp.pos).mp hroot)

/-- The precise ordinary-kernel list identity sufficient for coverage. -/
def KernelSieveEquation : Prop :=
  sieveSurvivorIndices 12500000 = sieve39

lemma coverage_of_kernelSieveEquation (hcomp : KernelSieveEquation) : SieveCoverage := by
  intro n hn hnmod hgood
  have hdivision := Nat.mod_add_div n 8
  have heq : 8 * (n / 8) + 3 = n := by omega
  have hk : n / 8 < 12500000 := by omega
  have hkfilter : n / 8 ∈ sieveSurvivorIndices 12500000 := by
    rw [sieveSurvivorIndices, List.mem_filter]
    refine ⟨List.mem_range.mpr hk, ?_⟩
    rw [heq, necessarySieveBool_eq_true]
    exact hgood
  have hk39 : n / 8 ∈ sieve39 := by rwa [← hcomp]
  have hm : 8 * (n / 8) + 3 ∈ sieve39n := by
    exact List.mem_map.mpr ⟨n / 8, hk39, rfl⟩
  rwa [heq] at hm

lemma finiteCoreSieve_of_kernelSieveEquation
    (hsplit : SmallSplitPrimeObstruction) (hcomp : KernelSieveEquation) :
    FiniteCoreSieve :=
  finiteCoreSieve_of_coverage hsplit (coverage_of_kernelSieveEquation hcomp)

end A343099

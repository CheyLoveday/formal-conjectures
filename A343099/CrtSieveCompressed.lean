import A343099.CrtSieve

namespace A343099

/-- Above 37,636, every prime in the table is active. -/
def sieveActivation : ℕ := 37636

/-- High-range residue expansion: no activation exception is needed here. -/
def highWheelStep (q modulus : ℕ) (residues : List ℕ) : List ℕ :=
  residues.flatMap fun r ↦ (List.range q).filterMap fun j ↦
    let n := r + j * modulus
    if (rootResidues q).contains (n % q) then none else some n

lemma highWheelStep_coverage {n q modulus : ℕ} (residues : List ℕ) (hq : 0 < q)
    (hbase : n % modulus ∈ residues) (hroot : ¬ BoundedRootNegMod n q) :
    n % (modulus * q) ∈ highWheelStep q modulus residues := by
  have hmul (a b c : ℕ) : a % (b * c) = a % b + ((a / b) % c) * b := by
    have hdiv := Nat.mod_add_div (a % (b * c)) b
    rw [Nat.mod_mod_of_dvd a (Dvd.intro c rfl), Nat.mod_mul_right_div_self] at hdiv
    simpa [mul_comm] using hdiv.symm
  let j := (n / modulus) % q
  let b := n % (modulus * q)
  have hb : b = n % modulus + j * modulus := hmul n modulus q
  have hbmod : b ≡ n [MOD q] :=
    Nat.ModEq.of_dvd (Dvd.intro modulus (mul_comm modulus q).symm)
      (Nat.mod_modEq n (modulus * q))
  have hnot : ¬ (rootResidues q).contains (b % q) = true := by
    intro hb
    have hrootb := (rootResidues_contains_iff hq).mp hb
    have hnroot : NonzeroRootNegMod n q :=
      nonzeroRootNegMod_of_modEq hbmod ((boundedRootNegMod_iff hq).mp hrootb)
    exact hroot ((boundedRootNegMod_iff hq).mpr hnroot)
  rw [highWheelStep, List.mem_flatMap]
  refine ⟨n % modulus, hbase, ?_⟩
  rw [List.mem_filterMap]
  refine ⟨j, List.mem_range.mpr (Nat.mod_lt _ hq), ?_⟩
  rw [← hb]
  change (if (rootResidues q).contains (b % q) = true then none else some b) = some b
  rw [if_neg hnot]

/-- High-range recursive wheel. -/
def highWheelRun : List ℕ → ℕ → List ℕ → List ℕ
  | [], _, residues => residues
  | q :: qs, modulus, residues => highWheelRun qs (modulus * q) (highWheelStep q modulus residues)

lemma highWheelRun_coverage {n modulus : ℕ} {residues qs : List ℕ}
    (hq : ∀ q ∈ qs, 0 < q) (hstart : n % modulus ∈ residues)
    (hgood : ∀ q ∈ qs, ¬ BoundedRootNegMod n q) :
    n % (modulus * qs.prod) ∈ highWheelRun qs modulus residues := by
  induction qs generalizing modulus residues with
  | nil => simpa [highWheelRun] using hstart
  | cons q qs ih =>
    have hnext := highWheelStep_coverage residues (hq q (by simp)) hstart (hgood q (by simp))
    have htail := ih (modulus := modulus * q) (residues := highWheelStep q modulus residues)
      (fun p hp ↦ hq p (by simp [hp])) hnext (fun p hp ↦ hgood p (by simp [hp]))
    simpa [highWheelRun, List.prod_cons, Nat.mul_assoc] using htail

/-- The unconditional 19-wheel for high candidates. -/
def highWheelResidues : List ℕ := highWheelRun wheelPrimes 8 [3]

lemma highWheelResidues_coverage {n : ℕ} (hn : n % 8 = 3) (hlarge : sieveActivation ≤ n)
    (hgood : ∀ q ∈ sievePrimes, ¬ (4 * q ^ 2 < n ∧ BoundedRootNegMod n q)) :
    n % wheelModulus ∈ highWheelResidues := by
  unfold wheelModulus highWheelResidues
  apply highWheelRun_coverage (qs := wheelPrimes) (modulus := 8) (residues := [3])
    (fun q hq ↦ wheelPrimes_pos hq)
  · simpa [hn]
  · intro q hqroot hroot
    rw [wheelPrimes_eq] at hqroot
    simp at hqroot
    rcases hqroot with rfl | rfl | rfl | rfl | rfl | rfl | rfl
    all_goals
      exact hgood _ (by decide) ⟨(by unfold sieveActivation at hlarge; omega), hroot⟩

/-- The small activation range, checked literally. -/
def lowWheelCandidates : List ℕ :=
  (List.range (sieveActivation / 8 + 1)).map (8 * · + 3)

lemma mem_lowWheelCandidates {n : ℕ} (hn : n % 8 = 3) (hsmall : n < sieveActivation) :
    n ∈ lowWheelCandidates := by
  rw [lowWheelCandidates, List.mem_map]
  refine ⟨n / 8, List.mem_range.mpr ?_, ?_⟩
  · have hle : n / 8 ≤ sieveActivation / 8 := Nat.div_le_div_right hsmall.le
    omega
  · have hdiv := Nat.mod_add_div n 8
    omega

/-- Compressed candidate list: a literal low range and the high wheel. -/
def compressedCandidates (bound : ℕ) : List ℕ :=
  lowWheelCandidates ++ wheelCandidates bound wheelModulus highWheelResidues

/-- Filtered survivors of the compressed certificate. -/
def compressedSieveSurvivors (bound : ℕ) : List ℕ :=
  (compressedCandidates bound).filter fun n ↦ decide (n < bound) && necessarySieveBoolFast n

lemma mem_compressedSieveSurvivors_of_good {n bound : ℕ} (hbound : n < bound)
    (hn : n % 8 = 3)
    (hgood : ∀ q ∈ sievePrimes, ¬ (4 * q ^ 2 < n ∧ BoundedRootNegMod n q)) :
    n ∈ compressedSieveSurvivors bound := by
  rw [compressedSieveSurvivors, List.mem_filter]
  refine ⟨?_, by simp [hbound, necessarySieveBoolFast_eq_true.mpr hgood]⟩
  rw [compressedCandidates, List.mem_append]
  by_cases hlarge : sieveActivation ≤ n
  · exact Or.inr (mem_wheelCandidates_of_mod hbound (highWheelResidues_coverage hn hlarge hgood))
  · exact Or.inl (mem_lowWheelCandidates hn (by omega))

/-- The compressed ordinary-kernel equation.  Deduplication removes the
overlap between the low range and base wheel residues. -/
def KernelCompressedSieveEquation : Prop :=
  (compressedSieveSurvivors 100000000).dedup.mergeSort (· ≤ ·) = sieve39n

lemma coverage_of_kernelCompressedSieveEquation (hcomp : KernelCompressedSieveEquation) :
    SieveCoverage := by
  intro n hn hnmod hgood
  rw [← hcomp, List.mem_mergeSort, List.mem_dedup]
  exact mem_compressedSieveSurvivors_of_good hn hnmod hgood

lemma finiteCoreSieve_of_kernelCompressedSieveEquation
    (hsplit : SmallSplitPrimeObstruction) (hcomp : KernelCompressedSieveEquation) :
    FiniteCoreSieve :=
  finiteCoreSieve_of_coverage hsplit (coverage_of_kernelCompressedSieveEquation hcomp)

end A343099

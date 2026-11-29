import A343099.CrtSieveCompressed

namespace A343099

/-- High-range residue expansion: no activation exception is needed here. -/
def smallWheelStep (q modulus : ℕ) (residues : List ℕ) : List ℕ :=
  residues.flatMap fun r ↦ (List.range q).filterMap fun j ↦
    let n := r + j * modulus
    if (rootResidues q).contains (n % q) then none else some n

lemma smallWheelStep_coverage {n q modulus : ℕ} (residues : List ℕ) (hq : 0 < q)
    (hbase : n % modulus ∈ residues) (hroot : ¬ BoundedRootNegMod n q) :
    n % (modulus * q) ∈ smallWheelStep q modulus residues := by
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
  rw [smallWheelStep, List.mem_flatMap]
  refine ⟨n % modulus, hbase, ?_⟩
  rw [List.mem_filterMap]
  refine ⟨j, List.mem_range.mpr (Nat.mod_lt _ hq), ?_⟩
  rw [← hb]
  change (if (rootResidues q).contains (b % q) = true then none else some b) = some b
  rw [if_neg hnot]

/-- High-range recursive wheel. -/
def smallWheelRun : List ℕ → ℕ → List ℕ → List ℕ
  | [], _, residues => residues
  | q :: qs, modulus, residues => smallWheelRun qs (modulus * q) (smallWheelStep q modulus residues)

lemma smallWheelRun_coverage {n modulus : ℕ} {residues qs : List ℕ}
    (hq : ∀ q ∈ qs, 0 < q) (hstart : n % modulus ∈ residues)
    (hgood : ∀ q ∈ qs, ¬ BoundedRootNegMod n q) :
    n % (modulus * qs.prod) ∈ smallWheelRun qs modulus residues := by
  induction qs generalizing modulus residues with
  | nil => simpa [smallWheelRun] using hstart
  | cons q qs ih =>
    have hnext := smallWheelStep_coverage residues (hq q (by simp)) hstart (hgood q (by simp))
    have htail := ih (modulus := modulus * q) (residues := smallWheelStep q modulus residues)
      (fun p hp ↦ hq p (by simp [hp])) hnext (fun p hp ↦ hgood p (by simp [hp]))
    simpa [smallWheelRun, List.prod_cons, Nat.mul_assoc] using htail

def smallWheelPrimes : List ℕ := sievePrimes.take 6

lemma smallWheelPrimes_eq : smallWheelPrimes = [3, 5, 7, 11, 13, 17] := by decide

lemma smallWheelPrimes_pos {q : ℕ} (hq : q ∈ smallWheelPrimes) : 0 < q := by
  rw [smallWheelPrimes_eq] at hq
  simp at hq
  rcases hq with rfl | rfl | rfl | rfl | rfl | rfl <;> decide

lemma mem_smallWheelPrimes_sievePrimes {q : ℕ} (hq : q ∈ smallWheelPrimes) : q ∈ sievePrimes :=
  List.take_subset 6 sievePrimes hq

def smallWheelModulus : ℕ := 8 * smallWheelPrimes.prod

/-- The unconditional 17-wheel for high candidates. -/
def smallWheelResidues : List ℕ := smallWheelRun smallWheelPrimes 8 [3]

lemma smallWheelResidues_coverage {n : ℕ} (hn : n % 8 = 3) (hlarge : sieveActivation ≤ n)
    (hgood : ∀ q ∈ sievePrimes, ¬ (4 * q ^ 2 < n ∧ BoundedRootNegMod n q)) :
    n % smallWheelModulus ∈ smallWheelResidues := by
  unfold smallWheelModulus smallWheelResidues
  apply smallWheelRun_coverage (qs := smallWheelPrimes) (modulus := 8) (residues := [3])
    (fun q hq ↦ smallWheelPrimes_pos hq)
  · simpa [hn]
  · intro q hqroot hroot
    rw [smallWheelPrimes_eq] at hqroot
    simp at hqroot
    rcases hqroot with rfl | rfl | rfl | rfl | rfl | rfl
    all_goals
      exact hgood _ (by decide) ⟨(by unfold sieveActivation at hlarge; omega), hroot⟩

/-- Compressed candidate list: a literal low range and the high wheel. -/
def smallWheelCandidates (bound : ℕ) : List ℕ :=
  lowWheelCandidates ++ wheelCandidates bound smallWheelModulus smallWheelResidues

/-- Filtered survivors of the smallWheel certificate. -/
def smallWheelSieveSurvivors (bound : ℕ) : List ℕ :=
  (smallWheelCandidates bound).filter fun n ↦ decide (n < bound) && necessarySieveBoolFast n

lemma mem_smallWheelSieveSurvivors_of_good {n bound : ℕ} (hbound : n < bound)
    (hn : n % 8 = 3)
    (hgood : ∀ q ∈ sievePrimes, ¬ (4 * q ^ 2 < n ∧ BoundedRootNegMod n q)) :
    n ∈ smallWheelSieveSurvivors bound := by
  rw [smallWheelSieveSurvivors, List.mem_filter]
  refine ⟨?_, by simp [hbound, necessarySieveBoolFast_eq_true.mpr hgood]⟩
  rw [smallWheelCandidates, List.mem_append]
  by_cases hlarge : sieveActivation ≤ n
  · exact Or.inr (mem_wheelCandidates_of_mod hbound (smallWheelResidues_coverage hn hlarge hgood))
  · exact Or.inl (mem_lowWheelCandidates hn (by omega))

/-- The small-wheel ordinary-kernel equation.  A `Finset` equality avoids
irrelevant ordering and duplicate choices. -/
def KernelSmallWheelSieveEquation : Prop :=
  (smallWheelSieveSurvivors 100000000).toFinset = sieve39n.toFinset

lemma coverage_of_kernelSmallWheelSieveEquation (hcomp : KernelSmallWheelSieveEquation) :
    SieveCoverage := by
  intro n hn hnmod hgood
  have hm : n ∈ (smallWheelSieveSurvivors 100000000).toFinset :=
    List.mem_toFinset.mpr (mem_smallWheelSieveSurvivors_of_good hn hnmod hgood)
  exact List.mem_toFinset.mp (hcomp ▸ hm)

lemma finiteCoreSieve_of_kernelSmallWheelSieveEquation
    (hsplit : SmallSplitPrimeObstruction) (hcomp : KernelSmallWheelSieveEquation) :
    FiniteCoreSieve :=
  finiteCoreSieve_of_coverage hsplit (coverage_of_kernelSmallWheelSieveEquation hcomp)

end A343099

import A343099.SieveCompletion

/-!
# A compressed, ordinary-kernel sieve certificate

The wheel enumerates residue classes, not all 12.5 million integers.  The
coverage lemmas show that no necessary-condition survivor can be omitted.
The final filtering is redundant for coverage, but makes the result robust to
additional candidates.
-/

namespace A343099

lemma nonzeroRootNegMod_of_modEq {a b q : ℕ} (hab : a ≡ b [MOD q])
    (h : NonzeroRootNegMod a q) : NonzeroRootNegMod b q := by
  obtain ⟨r, hr, hqr, hroot⟩ := h
  refine ⟨r, hr, hqr, ?_⟩
  exact Nat.modEq_zero_iff_dvd.mp
    ((hab.add_left (r ^ 2)).symm.trans (Nat.modEq_zero_iff_dvd.mpr hroot))

lemma boundedRootNegMod_mod {n q : ℕ} (hq : 0 < q) :
    BoundedRootNegMod (n % q) q ↔ BoundedRootNegMod n q := by
  rw [boundedRootNegMod_iff hq, boundedRootNegMod_iff hq]
  constructor
  · exact nonzeroRootNegMod_of_modEq (Nat.mod_modEq n q)
  · exact nonzeroRootNegMod_of_modEq (Nat.mod_modEq n q).symm

/-- The residues with a nonzero root of `-r` modulo `q`. -/
def rootResidues (q : ℕ) : List ℕ :=
  (List.range q).filter fun r ↦ boundedRootNegModBool r q

lemma mem_rootResidues_iff {q n : ℕ} (hq : 0 < q) :
    n % q ∈ rootResidues q ↔ BoundedRootNegMod n q := by
  constructor
  · intro hm
    rw [rootResidues, List.mem_filter] at hm
    exact (boundedRootNegMod_mod hq).mp (boundedRootNegModBool_eq_true.mp hm.2)
  · intro hb
    rw [rootResidues, List.mem_filter]
    exact ⟨List.mem_range.mpr (Nat.mod_lt _ hq),
      boundedRootNegModBool_eq_true.mpr ((boundedRootNegMod_mod hq).mpr hb)⟩

lemma rootResidues_contains_iff {q n : ℕ} (hq : 0 < q) :
    (rootResidues q).contains (n % q) = true ↔ BoundedRootNegMod n q := by
  rw [List.contains_iff_mem, mem_rootResidues_iff hq]

/-- A version with a shared residue table for each prime. -/
def necessarySieveBoolFast (n : ℕ) : Bool :=
  sievePrimes.all fun q ↦
    !(decide (4 * q ^ 2 < n) && (rootResidues q).contains (n % q))

lemma necessarySieveBoolFast_eq_true {n : ℕ} : necessarySieveBoolFast n = true ↔
    ∀ q ∈ sievePrimes, ¬ (4 * q ^ 2 < n ∧ BoundedRootNegMod n q) := by
  constructor
  · intro h q hq ⟨hlarge, hroot⟩
    have hall := List.all_eq_true.mp h q hq
    simp [hlarge] at hall
    exact hall ((mem_rootResidues_iff (mem_sievePrimes_prime hq).pos).mpr hroot)
  · intro h
    apply List.all_eq_true.mpr
    intro q hq
    have hpos := (mem_sievePrimes_prime hq).pos
    by_cases hl : 4 * q ^ 2 < n
    · have hnr : ¬ BoundedRootNegMod n q := fun hr ↦ h q hq ⟨hl, hr⟩
      have hb : n % q ∉ rootResidues q := fun hm ↦ hnr ((mem_rootResidues_iff hpos).mp hm)
      simp [hl, hb]
    · simp [hl]

/-- Expand each residue into `q` lifts, dropping candidates whose base
representative already has an active split-prime witness. -/
def wheelStep (q modulus : ℕ) (residues : List ℕ) : List ℕ :=
  residues.flatMap fun r ↦ (List.range q).filterMap fun j ↦
    let n := r + j * modulus
    if 4 * q ^ 2 < n ∧ (rootResidues q).contains (n % q) then none else some n

lemma wheelStep_coverage {n q modulus : ℕ} (residues : List ℕ) (hq : 0 < q)
    (hbase : n % modulus ∈ residues)
    (hgood : ¬ (4 * q ^ 2 < n ∧ BoundedRootNegMod n q)) :
    n % (modulus * q) ∈ wheelStep q modulus residues := by
  have hmul (a b c : ℕ) : a % (b * c) = a % b + ((a / b) % c) * b := by
    have hdiv := Nat.mod_add_div (a % (b * c)) b
    rw [Nat.mod_mod_of_dvd a (Dvd.intro c rfl), Nat.mod_mul_right_div_self] at hdiv
    simpa [mul_comm] using hdiv.symm
  let j := (n / modulus) % q
  let b := n % (modulus * q)
  have hb : b = n % modulus + j * modulus := hmul n modulus q
  have hbmod : b ≡ n [MOD q] := by
    exact Nat.ModEq.of_dvd (Dvd.intro modulus (mul_comm modulus q).symm)
      (Nat.mod_modEq n (modulus * q))
  have hnot : ¬ (4 * q ^ 2 < b ∧ (rootResidues q).contains (b % q) = true) := by
    rintro ⟨hlarge, hroot⟩
    have hroot' : BoundedRootNegMod b q := (rootResidues_contains_iff hq).mp hroot
    have hnroot : NonzeroRootNegMod n q :=
      nonzeroRootNegMod_of_modEq hbmod ((boundedRootNegMod_iff hq).mp hroot')
    exact hgood ⟨lt_of_lt_of_le hlarge (Nat.mod_le n _), (boundedRootNegMod_iff hq).mpr hnroot⟩
  rw [wheelStep, List.mem_flatMap]
  refine ⟨n % modulus, hbase, ?_⟩
  rw [List.mem_filterMap]
  refine ⟨j, List.mem_range.mpr (Nat.mod_lt _ hq), ?_⟩
  rw [← hb]
  change (if 4 * q ^ 2 < b ∧ (rootResidues q).contains (b % q) = true then none else some b) = some b
  split_ifs <;> rfl

/-- The complete recursive CRT wheel. -/
def wheelRun : List ℕ → ℕ → List ℕ → List ℕ
  | [], _, residues => residues
  | q :: qs, modulus, residues => wheelRun qs (modulus * q) (wheelStep q modulus residues)

lemma wheelRun_coverage {n modulus : ℕ} {residues qs : List ℕ}
    (hq : ∀ q ∈ qs, 0 < q) (hstart : n % modulus ∈ residues)
    (hgood : ∀ q ∈ qs, ¬ (4 * q ^ 2 < n ∧ BoundedRootNegMod n q)) :
    n % (modulus * qs.prod) ∈ wheelRun qs modulus residues := by
  induction qs generalizing modulus residues with
  | nil => simpa [wheelRun] using hstart
  | cons q qs ih =>
    have hprev : n % modulus ∈ residues := hstart
    have hnext : n % (modulus * q) ∈ wheelStep q modulus residues :=
      wheelStep_coverage residues (hq q (by simp)) hprev (hgood q (by simp))
    have htail := ih (modulus := modulus * q) (residues := wheelStep q modulus residues)
      (fun p hp ↦ hq p (by simp [hp])) hnext
      (fun p hp ↦ hgood p (by simp [hp]))
    simpa [wheelRun, List.prod_cons, Nat.mul_assoc] using htail

/-- The seven wheel primes, through 19. -/
def wheelPrimes : List ℕ := sievePrimes.take 7

lemma wheelPrimes_eq : wheelPrimes = [3, 5, 7, 11, 13, 17, 19] := by decide

lemma wheelPrimes_pos {q : ℕ} (hq : q ∈ wheelPrimes) : 0 < q := by
  rw [wheelPrimes_eq] at hq
  simp at hq
  rcases hq with rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> decide

lemma mem_wheelPrimes_sievePrimes {q : ℕ} (hq : q ∈ wheelPrimes) : q ∈ sievePrimes := by
  exact List.take_subset 7 sievePrimes hq

/-- The multiplicative wheel modulus, 38,798,760. -/
def wheelModulus : ℕ := 8 * wheelPrimes.prod

/-- Its complete list of surviving base residues. -/
def wheelResidues : List ℕ := wheelRun wheelPrimes 8 [3]

lemma wheelResidues_coverage {n : ℕ} (hn : n % 8 = 3)
    (hgood : ∀ q ∈ sievePrimes, ¬ (4 * q ^ 2 < n ∧ BoundedRootNegMod n q)) :
    n % wheelModulus ∈ wheelResidues := by
  unfold wheelModulus wheelResidues
  apply wheelRun_coverage (qs := wheelPrimes) (modulus := 8) (residues := [3])
    (fun q hq => wheelPrimes_pos hq)
  · simpa [hn]
  · exact fun q hq ↦ hgood q (mem_wheelPrimes_sievePrimes hq)

/-- Enumerate at most `bound / modulus + 1` translates of each residue. -/
def wheelCandidates (bound modulus : ℕ) (residues : List ℕ) : List ℕ :=
  residues.flatMap fun r ↦ (List.range (bound / modulus + 1)).map fun k ↦ r + k * modulus

lemma mem_wheelCandidates_of_mod {n bound modulus : ℕ} {residues : List ℕ}
    (hbound : n < bound) (hm : n % modulus ∈ residues) :
    n ∈ wheelCandidates bound modulus residues := by
  rw [wheelCandidates, List.mem_flatMap]
  refine ⟨n % modulus, hm, ?_⟩
  rw [List.mem_map]
  refine ⟨n / modulus, List.mem_range.mpr ?_, ?_⟩
  · have hle : n / modulus ≤ bound / modulus := Nat.div_le_div_right hbound.le
    omega
  · have hdiv := Nat.mod_add_div n modulus
    simpa [mul_comm] using hdiv

/-- Final strict-threshold filter with exact boundedness. -/
def crtSieveSurvivors (bound : ℕ) : List ℕ :=
  (wheelCandidates bound wheelModulus wheelResidues).filter fun n ↦
    decide (n < bound) && necessarySieveBoolFast n

lemma mem_crtSieveSurvivors_of_good {n bound : ℕ} (hbound : n < bound) (hn : n % 8 = 3)
    (hgood : ∀ q ∈ sievePrimes, ¬ (4 * q ^ 2 < n ∧ BoundedRootNegMod n q)) :
    n ∈ crtSieveSurvivors bound := by
  rw [crtSieveSurvivors, List.mem_filter]
  exact ⟨mem_wheelCandidates_of_mod hbound (wheelResidues_coverage hn hgood),
    by simp [hbound, necessarySieveBoolFast_eq_true.mpr hgood]⟩

/-- This equation is the finite computational input, but now over the CRT
wheel rather than a flat scan. -/
def KernelCrtSieveEquation : Prop :=
  crtSieveSurvivors 100000000 = sieve39n

lemma coverage_of_kernelCrtSieveEquation (hcomp : KernelCrtSieveEquation) :
    SieveCoverage := by
  intro n hn hnmod hgood
  rw [← hcomp]
  exact mem_crtSieveSurvivors_of_good hn hnmod hgood

lemma finiteCoreSieve_of_kernelCrtSieveEquation
    (hsplit : SmallSplitPrimeObstruction) (hcomp : KernelCrtSieveEquation) :
    FiniteCoreSieve :=
  finiteCoreSieve_of_coverage hsplit (coverage_of_kernelCrtSieveEquation hcomp)

end A343099

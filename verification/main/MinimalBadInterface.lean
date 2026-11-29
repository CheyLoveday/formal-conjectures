import A343099.Interior
import A343099.RootCardinality
import A343099.GaussPrimitiveExistence
import A343099.ClassicalLowerBound
import A343099.Oma
import A343099.InteriorReduction
import A343099.RepeatedReflection
import A343099.ExceptionCounts

/-!
# A343099: the structural side needs only a bad-case boundary count

The assembled development (`A343099/Structural.lean`,
`A343099/ClassicalLowerBound.lean`) takes Gauss's one-sided count in its global
form

`OneSidedGauss : ∀ n, n % 8 = 3 → 3 < n → 24 * hPrim n ≤ r3prim n`.

Every consumer in the tree applies it only at `Bad n`, and only through the
equality `hPrim n = 2 ^ (ω n - 1)`.  This file isolates the exact minimal
structural input and proves that it suffices:

* `BadBoundaryUpper` — `hPrim n ≤ 2 ^ (ω n - 1)` for bad `n > 3`: a comparison
  of two explicitly defined finite counts, with no three-square orbit theory in
  it.  By `A343099.Final.hPrim_le_iff_interior_card` it is *equivalent* to the
  absence of strictly interior reduced forms at bad `n`, i.e. to the class group
  of discriminant `-n` being elementary abelian 2 there.
* `BadGaussCount` — `hPrim n ≤ nCount n` for bad `n > 3`: the bad-case half of
  `OneSidedGauss`, using the proved identity `r3prim n = 24 * nCount n`.
* `BadGaussCount` implies `BadBoundaryUpper` (root-pair count bound), and
  `OneSidedGauss` implies `BadGaussCount`.  The new hypothesis set is therefore
  weaker, not a replacement in kind; the converse implications are not claimed.
* The second input is weakened in the same way: prime support only needs
  `BadTwoSquareSolution` (`0 < nCount n` for bad `n`, i.e. a root of `-2` mod
  `n`), which is implied by primitive three-square existence but says nothing
  about reduced forms.
* The small split-prime obstruction, which previously needed `OneSidedGauss`
  *together with* `StrictInteriorSplitPrimeForm`, now needs `BadBoundaryUpper`
  alone, because `A343099.Interior.strictInteriorSplitPrimeForm` is proved.
* The analytic comparison is weakened to `ReducedFormLowerBoundBad`: the
  constant-14 lower bound is consulted only at bad `d`, which is the only place
  the comparison uses it.
* `badBoundaryUpper_iff_classification` is the exactness statement: given the
  other two inputs, `BadBoundaryUpper` is *equivalent* to the registered
  classification, so the structural gap admits no further weakening.
* The registered classification follows from `BadBoundaryUpper`, the bad
  two-square solution and the analytic comparison.  Nothing here proves those
  three inputs.
-/

namespace A343099Min

open A343099

/-! ## The minimal structural inputs -/

/-- **Minimal bad-case boundary upper count.**  For a bad `n > 3` there are at
most `2 ^ (ω n - 1)` reduced primitive forms of discriminant `-n`.  Boundary
forms give the reverse inequality, so this is an equality statement. -/
def BadBoundaryUpper : Prop :=
  ∀ n : ℕ, Bad n → 3 < n → hPrim n ≤ 2 ^ (n.primeFactors.card - 1)

/-- **Bad-case Gauss count.**  `hPrim n ≤ nCount n` for bad `n > 3`: the number
of reduced primitive forms of discriminant `-n` is at most the number of
positive coprime solutions of `2a² + b² = n`. -/
def BadGaussCount : Prop :=
  ∀ n : ℕ, Bad n → 3 < n → hPrim n ≤ nCount n

/-! ## `OneSidedGauss` implies the minimal inputs -/

/-- Bad restricted one-sided Gauss, from the global statement and the proved
repeated-coordinate identity. -/
theorem badGaussCount_of_oneSidedGauss (hG : OneSidedGauss) : BadGaussCount := by
  intro n hb hn3
  have h1 : 24 * hPrim n ≤ r3prim n := hG n hb.1 hn3
  have h2 : r3prim n = 24 * nCount n := repeatedCoordinateCount n hb hn3
  rw [h2] at h1
  exact Nat.le_of_mul_le_mul_left h1 (by norm_num)

/-- The root-pair count bound converts the bad-case Gauss count into the minimal
boundary upper count. -/
theorem badBoundaryUpper_of_badGaussCount (h : BadGaussCount) : BadBoundaryUpper := by
  intro n hb hn3
  have h1 : hPrim n ≤ nCount n := h n hb hn3
  have h2 : nCount n ≤ 2 ^ (n.primeFactors.card - 1) := rootPairCountBound n hb.1
  omega

/-- `OneSidedGauss` supplies the minimal input. -/
theorem badBoundaryUpper_of_oneSidedGauss (hG : OneSidedGauss) : BadBoundaryUpper :=
  badBoundaryUpper_of_badGaussCount (badGaussCount_of_oneSidedGauss hG)

/-- The minimal input as the absence of strictly interior reduced forms; this is
the form-theoretic content of the remaining gap. -/
theorem noInterior_of_badBoundaryUpper (hB : BadBoundaryUpper) {n : ℕ} (hb : Bad n)
    (hn3 : 3 < n) :
    ((reducedPrimFormTriples n).filter A343099.Ambig.StrictInt).card = 0 :=
  (A343099.Final.hPrim_le_iff_interior_card hb.1).mp (hB n hb hn3)

/-! ## Equality form and the small split-prime obstruction -/

/-- Boundary forms give `2 ^ (ω n - 1) ≤ hPrim n`, so a boundary upper count is
an equality. -/
theorem hPrim_eq_pow_of_badBoundaryUpper (hB : BadBoundaryUpper) {n : ℕ}
    (hb : Bad n) (hn3 : 3 < n) :
    hPrim n = 2 ^ (n.primeFactors.card - 1) :=
  le_antisymm (hB n hb hn3) (boundaryFormLowerBound n hb.1 (by omega))

/-- **Small split primes.**  A small odd prime with a nonzero root of `-n` cannot
divide a bad `n` to a critical power.  The contradicting strictly interior form
is now produced unconditionally (`A343099.Interior.strictInteriorSplitPrimeForm`);
only the count is assumed. -/
theorem smallSplitPrime_of_badBoundaryUpper (hB : BadBoundaryUpper) :
    SmallSplitPrimeObstruction := by
  intro n q hb hq hqodd hlarge hroot
  have hn3 : 3 < n := by nlinarith [hq.two_le]
  have heq := hPrim_eq_pow_of_badBoundaryUpper hB hb hn3
  have hlt := Interior.strictInteriorSplitPrimeForm n q hb hq hqodd hlarge hroot
  omega

/-! ## Prime support from primitive three-square existence -/

/-- Primitive existence for `n ≡ 3 (mod 8)` in the unbounded form used by
`A343099Track`; `n = 3` is the single case below the `3 < n` threshold. -/
theorem threeSquarePrimitive_of_primitiveExistence
    (hL : GaussPrimary.PrimitiveThreeSquareExistence) :
    ∀ n : ℕ, n % 8 = 3 → ∃ p : ℤ × ℤ × ℤ,
      p.1 ^ 2 + p.2.1 ^ 2 + p.2.2 ^ 2 = (n : ℤ) ∧
        Int.gcd p.1 (Int.gcd p.2.1 p.2.2) = 1 := by
  intro m hm8
  rcases Nat.lt_or_ge 3 m with hm | hm
  · obtain ⟨t, ht⟩ := hL m hm8 hm
    obtain ⟨-, hsum, hgcd⟩ := Finset.mem_filter.mp ht
    exact ⟨t, hsum, hgcd⟩
  · have hm3 : m = 3 := by omega
    subst hm3
    exact ⟨(1, 1, 1), by norm_num, by decide⟩

/-- **The second gap in its weakest form.**  For a bad `n > 0` there is a
positive coprime solution of `2a² + b² = n`, equivalently a root of `-2` modulo
`n`.  This is what prime support actually needs; it is implied by Legendre's
three-square theorem and says nothing about reduced forms. -/
def BadTwoSquareSolution : Prop := ∀ n : ℕ, Bad n → 0 < nCount n

/-- Primitive three-square existence gives the bad two-square solution. -/
theorem badTwoSquareSolution_of_primitiveExistence
    (hL : GaussPrimary.PrimitiveThreeSquareExistence) : BadTwoSquareSolution := by
  intro n hb
  have h := A343099Track.badHasSolution_of_three_squares
    (threeSquarePrimitive_of_primitiveExistence hL) n hb
  simpa [A343099.Orbit.nCount, A343099.nCount, A343099.Orbit.repeatedCoordSolutions,
    A343099.repeatedCoordSolutions] using h

/-- **Prime support from the bad two-square solution.**  A root of `-2` modulo a
bad `n` forces every prime divisor into the classes `1, 3 (mod 8)`
(`A343099Track.primeSupport_of_badHasSolution`, re-exported for this bundled
input). -/
theorem primeSupport_of_badTwoSquareSolution (hS : BadTwoSquareSolution) :
    PrimeSupportObstruction := by
  refine A343099Track.primeSupport_of_badHasSolution ?_
  intro n hb
  have h := hS n hb
  simpa [A343099.Orbit.nCount, A343099.nCount, A343099.Orbit.repeatedCoordSolutions,
    A343099.repeatedCoordSolutions] using h

/-- Legendre-strength primitive existence gives prime support, with no Gauss
input: this is `A343099Track.primeSupport_of_three_squares` in the bundled form
used below. -/
theorem primeSupport_of_primitiveExistence
    (hL : GaussPrimary.PrimitiveThreeSquareExistence) : PrimeSupportObstruction :=
  primeSupport_of_badTwoSquareSolution (badTwoSquareSolution_of_primitiveExistence hL)

/-! ## The analytic comparison with the minimal upper count -/

/-- **Registered comparison from the minimal upper count.**  This is
`A343099.comparison_of_reducedFormLowerBound` with `OneSidedGauss` replaced by
`BadBoundaryUpper` and `PrimeSupportObstruction` passed explicitly, so no
statement about non-bad `n` is used. -/
theorem comparison_of_badBoundaryUpper (hB : BadBoundaryUpper)
    (hsupport : PrimeSupportObstruction) (hsieve : FiniteCoreSieve)
    (hLB : ReducedFormLowerBound) : BadSquarefreeClassNumberComparison := by
  intro d hdsq hbad
  have hd8 : d % 8 = 3 := hbad.1
  have hd4 : d % 4 = 3 := by omega
  rcases lt_or_ge d 100000000 with hsmall | hlarge
  · have hcores := hsieve hdsq hbad hsmall
    have hlt := sqrt_div_log_lt_one_of_mem_cores hcores
    have hone : (1 : ℝ) ≤ (2 : ℝ) ^ (d.primeFactors.card - 1) :=
      one_le_pow₀ (by norm_num)
    linarith
  · have hd3 : 3 < d := by omega
    have hupper : hPrim d ≤ 2 ^ (d.primeFactors.card - 1) := hB d hbad hd3
    have hupperR : (hPrim d : ℝ) ≤ (2 : ℝ) ^ (d.primeFactors.card - 1) := by
      exact_mod_cast hupper
    have hle : Real.sqrt (d : ℝ) / (14 * Real.log (d : ℝ)) ≤
        (2 : ℝ) ^ (d.primeFactors.card - 1) :=
      le_trans (hLB hdsq hd4 hlarge) hupperR
    have hlt : (2 : ℝ) ^ (d.primeFactors.card - 1) <
        Real.sqrt (d : ℝ) / (14 * Real.log (d : ℝ)) := by
      by_cases hk : d.primeFactors.card ≤ 6
      · exact cutoff_small d (by exact_mod_cast hlarge) (by omega) hk
      · have hk7 : 7 ≤ d.primeFactors.card := by omega
        have hprod := oneBillion_mul_59_pow_lt_primeFactors_prod_of_bad hsupport hbad hk7
        rw [Nat.prod_primeFactors_of_squarefree hdsq] at hprod
        exact cutoff_large hprod.le hk7
    exact absurd hlt (not_lt.mpr hle)

/-! ## The registered classification from the minimal inputs -/

/-- **Classification from the minimal structural inputs.**  Only the bad-case
boundary upper count, the bad two-square solution and the analytic comparison
remain. -/
theorem bad_iff_mem_exceptions_of_badTwoSquareSolution
    (hB : BadBoundaryUpper)
    (hS : BadTwoSquareSolution)
    (hcomp : BadSquarefreeClassNumberComparison) {n : ℕ} :
    Bad n ↔ n ∈ exceptions := by
  have hsupport : PrimeSupportObstruction := primeSupport_of_badTwoSquareSolution hS
  have hsplit : SmallSplitPrimeObstruction := smallSplitPrime_of_badBoundaryUpper hB
  have hcores : SquarefreeCoreClassification :=
    coreClassification_of_cutoff_and_sieve
      (squarefreeCoreCutoff_of_classNumberComparison hsupport hcomp)
      (finite_core_sieve_chunked hsplit)
  exact bad_iff_mem_exceptions_of_obstructions hsupport hsplit hcores

/-- **Classification from the minimal structural inputs.**  Only the bad-case
boundary upper count, primitive three-square existence and the analytic
comparison remain. -/
theorem bad_iff_mem_exceptions_of_minimal
    (hB : BadBoundaryUpper)
    (hL : GaussPrimary.PrimitiveThreeSquareExistence)
    (hcomp : BadSquarefreeClassNumberComparison) {n : ℕ} :
    Bad n ↔ n ∈ exceptions :=
  bad_iff_mem_exceptions_of_badTwoSquareSolution hB
    (badTwoSquareSolution_of_primitiveExistence hL) hcomp

/-- The same, with the analytic comparison supplied through the `Bad`-free
one-sided reduced-form lower bound. -/
theorem bad_iff_mem_exceptions_of_minimal_of_lowerBound
    (hB : BadBoundaryUpper)
    (hL : GaussPrimary.PrimitiveThreeSquareExistence)
    (hLB : ReducedFormLowerBound) {n : ℕ} :
    Bad n ↔ n ∈ exceptions := by
  have hsupport : PrimeSupportObstruction := primeSupport_of_primitiveExistence hL
  have hsplit : SmallSplitPrimeObstruction := smallSplitPrime_of_badBoundaryUpper hB
  have hcomp : BadSquarefreeClassNumberComparison :=
    comparison_of_badBoundaryUpper hB hsupport (finite_core_sieve_chunked hsplit) hLB
  exact bad_iff_mem_exceptions_of_minimal hB hL hcomp

/-- The registered OMA-shaped conclusion from the minimal inputs, with the second
gap in its weakest form. -/
theorem main_of_badTwoSquareSolution (hB : BadBoundaryUpper)
    (hS : BadTwoSquareSolution)
    (hcomp : BadSquarefreeClassNumberComparison) :
    ∀ n : ℕ, n % 8 = 3 →
      (OMA.S_oeis_a343099.IsSumThreeDistinctOddSquares n ↔
        n ∉ OMA.S_oeis_a343099.exceptions) := by
  intro n hn
  have hbad : Bad n ↔ n ∈ exceptions :=
    bad_iff_mem_exceptions_of_badTwoSquareSolution hB hS hcomp
  have hneg : (¬ OMA.S_oeis_a343099.IsSumThreeDistinctOddSquares n) ↔
      n ∈ OMA.S_oeis_a343099.exceptions := by
    rw [OMA.S_oeis_a343099.isSum_iff_representable,
      OMA.S_oeis_a343099.mem_exceptions_iff_mem_list]
    constructor
    · intro hnr
      exact hbad.mp ⟨hn, hnr⟩
    · intro hne
      exact (hbad.mpr hne).2
  constructor
  · intro hrep hne
    exact hneg.mpr hne hrep
  · intro hne
    by_contra hnr
    exact hne (hneg.mp hnr)

/-! ## The minimal input is exactly the absence of interior forms -/

/-- The bad-case boundary upper count is equivalent to the purely form-theoretic
statement that no reduced primitive form of discriminant `-n` is strictly
interior at bad `n`. -/
theorem badBoundaryUpper_iff_noInterior :
    BadBoundaryUpper ↔
      (∀ n : ℕ, Bad n → 3 < n →
        ((reducedPrimFormTriples n).filter A343099.Ambig.StrictInt).card = 0) :=
  ⟨fun hB n hb hn3 => noInterior_of_badBoundaryUpper hB hb hn3,
   fun h n hb hn3 => (A343099.Final.hPrim_le_iff_interior_card hb.1).mpr (h n hb hn3)⟩

/-! ## The old interface still feeds the new one (no loss) -/

/-- `OneSidedGauss` also supplies the bad two-square solution: at bad `n > 3` the
sandwich forces `nCount n = 2 ^ (ω n - 1) > 0`; `n = 3` is checked directly. -/
theorem badTwoSquareSolution_of_oneSidedGauss (hG : OneSidedGauss) :
    BadTwoSquareSolution := by
  intro n hb
  rcases Nat.lt_or_ge 3 n with hn | hn
  · have h1 : 24 * hPrim n ≤ r3prim n := hG n hb.1 hn
    have h2 : r3prim n = 24 * nCount n := repeatedCoordinateCount n hb hn
    have h3 : 0 < hPrim n := hPrim_pos_of_three_mod_eight hb.1
    rw [h2] at h1
    have hpos : 0 < 24 * nCount n := lt_of_lt_of_le (by nlinarith) h1
    have hne : nCount n ≠ 0 := by
      intro h0
      rw [h0, Nat.mul_zero] at hpos
      exact Nat.lt_irrefl 0 hpos
    exact Nat.pos_of_ne_zero hne
  · have hle : 3 ≤ n := by
      calc 3 = n % 8 := hb.1.symm
        _ ≤ n := Nat.mod_le n 8
    have hn3 : n = 3 := by omega
    subst hn3
    decide

/-- The registered classification from the *previous* interface: one-sided Gauss
and the analytic comparison, with `StrictInteriorSplitPrimeForm` no longer
needed.  This is the no-loss check for the minimal interface. -/
theorem bad_iff_mem_exceptions_of_oneSidedGauss (hG : OneSidedGauss)
    (hcomp : BadSquarefreeClassNumberComparison) {n : ℕ} :
    Bad n ↔ n ∈ exceptions :=
  bad_iff_mem_exceptions_of_badTwoSquareSolution
    (badBoundaryUpper_of_oneSidedGauss hG) (badTwoSquareSolution_of_oneSidedGauss hG) hcomp

/-- Same, in the registered OMA shape. -/
theorem main_of_oneSidedGauss (hG : OneSidedGauss)
    (hcomp : BadSquarefreeClassNumberComparison) :
    ∀ n : ℕ, n % 8 = 3 →
      (OMA.S_oeis_a343099.IsSumThreeDistinctOddSquares n ↔
        n ∉ OMA.S_oeis_a343099.exceptions) :=
  main_of_badTwoSquareSolution (badBoundaryUpper_of_oneSidedGauss hG)
    (badTwoSquareSolution_of_oneSidedGauss hG) hcomp

/-! ## Exactness: the minimal input is equivalent to the classification -/

/-- The thirteen exceptions have `hPrim d = nCount d ≤ 2 ^ (ω d - 1)`, and every
other `n` is not bad, so the classification implies the boundary upper count.
This is the converse of `bad_iff_mem_exceptions_of_minimal`. -/
theorem badBoundaryUpper_of_classification
    (hC : ∀ n : ℕ, Bad n ↔ n ∈ exceptions) : BadBoundaryUpper := by
  intro n hb hn3
  have hmem : n ∈ exceptions := (hC n).mp hb
  have h1 : hPrim n = nCount n := ExceptionCounts.hPrim_eq_nCount_of_mem_exceptions hmem
  have h2 : nCount n ≤ 2 ^ (n.primeFactors.card - 1) := rootPairCountBound n hb.1
  omega

/-- **No further weakening of the structural input is possible.**  Given
primitive three-square existence and the analytic comparison, the bad-case
boundary upper count is *equivalent* to the registered classification: any
weaker sufficient structural hypothesis would already prove the classification.
-/
theorem badBoundaryUpper_iff_classification
    (hS : BadTwoSquareSolution)
    (hcomp : BadSquarefreeClassNumberComparison) :
    BadBoundaryUpper ↔ (∀ n : ℕ, Bad n ↔ n ∈ exceptions) :=
  ⟨fun hB n => bad_iff_mem_exceptions_of_badTwoSquareSolution (n := n) hB hS hcomp,
   fun hC => badBoundaryUpper_of_classification hC⟩

/-- Exactness with the Legendre-strength form of the second gap. -/
theorem badBoundaryUpper_iff_classification'
    (hL : GaussPrimary.PrimitiveThreeSquareExistence)
    (hcomp : BadSquarefreeClassNumberComparison) :
    BadBoundaryUpper ↔ (∀ n : ℕ, Bad n ↔ n ∈ exceptions) :=
  badBoundaryUpper_iff_classification (badTwoSquareSolution_of_primitiveExistence hL) hcomp

/-! ## The analytic comparison restricted to bad integers

`ReducedFormLowerBoundWith C` quantifies over **all** squarefree `d ≡ 3 (mod 4)`
at or above `10^8`.  The registered comparison only ever applies it at bad `d`,
so the bad-restricted form below is a strictly weaker analytic input, and it
already suffices. -/

/-- The `Bad`-restricted registered lower bound: `√d / (14 log d) ≤ hPrim d` for
squarefree bad `d ≡ 3 (mod 4)` above the cutoff, and nothing else. -/
def ReducedFormLowerBoundBad : Prop :=
  ∀ {d : ℕ}, Squarefree d → d % 4 = 3 → 100000000 ≤ d → Bad d →
    Real.sqrt (d : ℝ) / (14 * Real.log (d : ℝ)) ≤ (hPrim d : ℝ)

/-- The `Bad`-free bound implies the `Bad`-restricted one. -/
theorem reducedFormLowerBoundBad_of_reducedFormLowerBound
    (h : ReducedFormLowerBound) : ReducedFormLowerBoundBad :=
  fun hdsq hd4 hge _ => h hdsq hd4 hge

/-- **Registered comparison from the `Bad`-restricted lower bound.**  Same
argument as `comparison_of_badBoundaryUpper`; the analytic input is only
consulted at bad `d`. -/
theorem comparison_of_badBoundaryUpper_badLowerBound (hB : BadBoundaryUpper)
    (hsupport : PrimeSupportObstruction) (hsieve : FiniteCoreSieve)
    (hLB : ReducedFormLowerBoundBad) : BadSquarefreeClassNumberComparison := by
  intro d hdsq hbad
  have hd8 : d % 8 = 3 := hbad.1
  have hd4 : d % 4 = 3 := by omega
  rcases lt_or_ge d 100000000 with hsmall | hlarge
  · have hcores := hsieve hdsq hbad hsmall
    have hlt := sqrt_div_log_lt_one_of_mem_cores hcores
    have hone : (1 : ℝ) ≤ (2 : ℝ) ^ (d.primeFactors.card - 1) :=
      one_le_pow₀ (by norm_num)
    linarith
  · have hd3 : 3 < d := by omega
    have hupper : hPrim d ≤ 2 ^ (d.primeFactors.card - 1) := hB d hbad hd3
    have hupperR : (hPrim d : ℝ) ≤ (2 : ℝ) ^ (d.primeFactors.card - 1) := by
      exact_mod_cast hupper
    have hle : Real.sqrt (d : ℝ) / (14 * Real.log (d : ℝ)) ≤
        (2 : ℝ) ^ (d.primeFactors.card - 1) :=
      le_trans (hLB hdsq hd4 hlarge hbad) hupperR
    have hlt : (2 : ℝ) ^ (d.primeFactors.card - 1) <
        Real.sqrt (d : ℝ) / (14 * Real.log (d : ℝ)) := by
      by_cases hk : d.primeFactors.card ≤ 6
      · exact cutoff_small d (by exact_mod_cast hlarge) (by omega) hk
      · have hk7 : 7 ≤ d.primeFactors.card := by omega
        have hprod := oneBillion_mul_59_pow_lt_primeFactors_prod_of_bad hsupport hbad hk7
        rw [Nat.prod_primeFactors_of_squarefree hdsq] at hprod
        exact cutoff_large hprod.le hk7
    exact absurd hlt (not_lt.mpr hle)

/-- The registered classification from the minimal boundary count, the bad
two-square solution and the `Bad`-restricted analytic lower bound. -/
theorem bad_iff_mem_exceptions_of_badTwoSquareSolution_badLowerBound
    (hB : BadBoundaryUpper)
    (hS : BadTwoSquareSolution)
    (hLB : ReducedFormLowerBoundBad) {n : ℕ} :
    Bad n ↔ n ∈ exceptions := by
  have hsupport : PrimeSupportObstruction := primeSupport_of_badTwoSquareSolution hS
  have hsplit : SmallSplitPrimeObstruction := smallSplitPrime_of_badBoundaryUpper hB
  have hcomp : BadSquarefreeClassNumberComparison :=
    comparison_of_badBoundaryUpper_badLowerBound hB hsupport
      (finite_core_sieve_chunked hsplit) hLB
  exact bad_iff_mem_exceptions_of_badTwoSquareSolution hB hS hcomp

/-- The registered classification from the minimal boundary count, primitive
three-square existence and the `Bad`-restricted analytic lower bound. -/
theorem bad_iff_mem_exceptions_of_minimal_badLowerBound
    (hB : BadBoundaryUpper)
    (hL : GaussPrimary.PrimitiveThreeSquareExistence)
    (hLB : ReducedFormLowerBoundBad) {n : ℕ} :
    Bad n ↔ n ∈ exceptions :=
  bad_iff_mem_exceptions_of_badTwoSquareSolution_badLowerBound hB
    (badTwoSquareSolution_of_primitiveExistence hL) hLB

/-- The registered OMA-shaped conclusion from the minimal structural inputs. -/
theorem main_of_minimal (hB : BadBoundaryUpper)
    (hL : GaussPrimary.PrimitiveThreeSquareExistence)
    (hcomp : BadSquarefreeClassNumberComparison) :
    ∀ n : ℕ, n % 8 = 3 →
      (OMA.S_oeis_a343099.IsSumThreeDistinctOddSquares n ↔
        n ∉ OMA.S_oeis_a343099.exceptions) :=
  main_of_badTwoSquareSolution hB (badTwoSquareSolution_of_primitiveExistence hL) hcomp

end A343099Min

#print axioms A343099Min.badBoundaryUpper_iff_noInterior
#print axioms A343099Min.badTwoSquareSolution_of_oneSidedGauss
#print axioms A343099Min.bad_iff_mem_exceptions_of_oneSidedGauss
#print axioms A343099Min.main_of_oneSidedGauss
#print axioms A343099Min.badGaussCount_of_oneSidedGauss
#print axioms A343099Min.badBoundaryUpper_of_badGaussCount
#print axioms A343099Min.badBoundaryUpper_of_oneSidedGauss
#print axioms A343099Min.noInterior_of_badBoundaryUpper
#print axioms A343099Min.hPrim_eq_pow_of_badBoundaryUpper
#print axioms A343099Min.smallSplitPrime_of_badBoundaryUpper
#print axioms A343099Min.threeSquarePrimitive_of_primitiveExistence
#print axioms A343099Min.badTwoSquareSolution_of_primitiveExistence
#print axioms A343099Min.primeSupport_of_badTwoSquareSolution
#print axioms A343099Min.primeSupport_of_primitiveExistence
#print axioms A343099Min.comparison_of_badBoundaryUpper
#print axioms A343099Min.bad_iff_mem_exceptions_of_badTwoSquareSolution
#print axioms A343099Min.bad_iff_mem_exceptions_of_minimal
#print axioms A343099Min.bad_iff_mem_exceptions_of_minimal_of_lowerBound
#print axioms A343099Min.main_of_badTwoSquareSolution
#print axioms A343099Min.main_of_minimal
#print axioms A343099Min.badBoundaryUpper_of_classification
#print axioms A343099Min.badBoundaryUpper_iff_classification
#print axioms A343099Min.badBoundaryUpper_iff_classification'
#print axioms A343099Min.reducedFormLowerBoundBad_of_reducedFormLowerBound
#print axioms A343099Min.comparison_of_badBoundaryUpper_badLowerBound
#print axioms A343099Min.bad_iff_mem_exceptions_of_badTwoSquareSolution_badLowerBound
#print axioms A343099Min.bad_iff_mem_exceptions_of_minimal_badLowerBound

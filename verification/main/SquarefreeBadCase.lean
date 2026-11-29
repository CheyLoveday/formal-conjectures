import A343099.ComparisonLE
import A343099.ClassicalLowerBound
import A343099.InteriorWitnessReduction
import A343099.ChunkAll
import A343099.RootCardinality
import A343099.Interior
import A343099.GaussThreeSquare

/-!
# A343099: the bad-case structural upper count, and what the squarefree restriction buys

Audit and assembly of the structural upper-count obligation
`hPrim n ≤ 2^(ω n - 1)` on bad `n`, separated into

* `BadCaseUpper` — the bad-case inequality consumed by the classification;
* `SquarefreeBadUpper` / `SquarefreeBadUpperN` — its *squarefree* forms: the
  "squarefree structural upper count", in the `2^(ω-1)` form and in the
  root-pair (`nCount`) form;
* `SquarefreeGaussBad` — Gauss's inequality `24 hPrim d ≤ r3prim d` on the
  squarefree bad discriminants (the bad branch of the archived `SquarefreeGauss`).

What is proved here:

1. `SquarefreeGaussBad ↔ SquarefreeBadUpperN`: on squarefree bad `d` the Gauss
   inequality and the root-pair form of the structural upper count are the *same
   statement* — the proved repeated-coordinate count leaves no slack, so the
   "squarefree structural upper count" is not weaker than Gauss's formula there;
2. `SquarefreeBadUpperN → SquarefreeBadUpper` (root-pair count bound), and
   conversely `SquarefreeBadUpper → SquarefreeBadUpperN` once `nCount d` is known
   to equal `2^(ω d - 1)` — the input supplied under squarefree + prime support by
   the previously verified `RootPairLower.nCount_eq_two_pow`
   (`.ultramath/smx1yknwj/m8/lean/RootPairLower.lean`), which is *not* reproved
   here;
3. the squeeze: at bad `n > 3`, `BadCaseUpper` forces `hPrim n = 2^(ω n - 1)`
   (boundary forms give the other side), so `BadCaseUpper ↔ InteriorRepWitness`;
4. everything the earlier interface took from the full `OneSidedGauss`
   (`SmallSplitPrimeObstruction`, the analytic comparison, the finite sieve) is
   derived from `BadCaseUpper` alone; only `PrimeSupportObstruction` needs the
   separate, much weaker `BadHasSolution` (a Legendre three-square statement);
5. hence the exact registered conclusion follows from
   `{BadCaseUpper, BadHasSolution, EffectiveReducedFormLowerBound}`, and the old
   hypothesis `OneSidedGauss` implies both structural inputs — so this interface
   is implied by the old one and never uses Gauss at a non-bad `n`;
6. `BadCaseUpper` splits *exactly* into `SquarefreeBadUpper` plus its
   square-multiple case `NonSquarefreeBadUpper`; that square-multiple case is the
   only distance between the squarefree structural upper count and the interface,
   because `hPrim` does not descend along `n = d * f ^ 2` while badness does.

No `sorry`, no new axioms.
-/

namespace A343099.SqAudit

open A343099

/-! ## §1. The forms of the structural upper count -/

/-- **The bad-case structural upper count.**  The structural inequality the
classification consumes: at every bad `n > 3`, the number of reduced primitive
forms of discriminant `-n` is at most the genus-theoretic maximum. -/
def BadCaseUpper : Prop :=
  ∀ n : ℕ, A343099.Bad n → 3 < n → A343099.hPrim n ≤ 2 ^ (n.primeFactors.card - 1)

/-- **The squarefree structural upper count** (`2^(ω-1)` form): the same
inequality restricted to squarefree `d`. -/
def SquarefreeBadUpper : Prop :=
  ∀ d : ℕ, Squarefree d → A343099.Bad d → 3 < d →
    A343099.hPrim d ≤ 2 ^ (d.primeFactors.card - 1)

/-- **The squarefree structural upper count, root-pair form**: at squarefree bad
`d`, the reduced-form count is bounded by the number of coprime solutions of
`2a² + b² = d`. -/
def SquarefreeBadUpperN : Prop :=
  ∀ d : ℕ, Squarefree d → A343099.Bad d → 3 < d →
    A343099.hPrim d ≤ A343099.Orbit.nCount d

/-- Gauss's three-square inequality on the squarefree bad discriminants: the bad
branch of the archived `SquarefreeGauss`. -/
def SquarefreeGaussBad : Prop :=
  ∀ d : ℕ, Squarefree d → A343099.Bad d → 3 < d →
    24 * A343099.hPrim d ≤ A343099.r3prim d

theorem badCaseUpper_of_oneSidedGauss (h : A343099.OneSidedGauss) : BadCaseUpper :=
  fun n hb hn => A343099.hPrim_upper_of_bad h hb hn

theorem squarefreeBadUpper_of_badCaseUpper (h : BadCaseUpper) : SquarefreeBadUpper :=
  fun d _ hb hd => h d hb hd

theorem squarefreeBadUpperN_of_squarefreeBadUpper
    (h : SquarefreeBadUpper) (hbot : ∀ d : ℕ, Squarefree d → A343099.Bad d → 3 < d →
      A343099.Orbit.nCount d = 2 ^ (d.primeFactors.card - 1)) : SquarefreeBadUpperN := by
  intro d hsq hb hd
  have h1 := h d hsq hb hd
  have h2 := hbot d hsq hb hd
  rw [h2]
  exact h1

/-! ## §2. The squeeze: the upper bound *is* the equality at bad `n` -/

/-- The boundary-form lower bound, bridged to the project's own `hPrim`. -/
theorem two_pow_le_hPrim {n : ℕ} (hn8 : n % 8 = 3) (hn1 : 1 < n) :
    2 ^ (n.primeFactors.card - 1) ≤ A343099.hPrim n := by
  have h := A343099.Boundary.boundaryFormLowerBound n hn8 hn1
  have hEq : A343099.Boundary.hPrim n = A343099.hPrim n := by
    simp [A343099.hPrim, A343099.Boundary.hPrim, A343099.reducedPrimFormTriples,
      A343099.Boundary.reducedPrimFormTriples]
  rwa [hEq] at h

/-- At a bad `n > 3` the bad-case upper bound forces equality with the
genus-theoretic maximum. -/
theorem hPrim_eq_pow_of_badCaseUpper (h : BadCaseUpper) {n : ℕ}
    (hb : A343099.Bad n) (hn : 3 < n) :
    A343099.hPrim n = 2 ^ (n.primeFactors.card - 1) := by
  have hup := h n hb hn
  have hlow := two_pow_le_hPrim hb.1 (by omega)
  omega

theorem badCaseUpper_of_interiorRepWitness (hW : A343099.BadUpper.InteriorRepWitness) :
    BadCaseUpper := by
  have hmax := A343099.InteriorWitness.interiorRepWitness_iff_badClassNumberMaximal.mp hW
  intro n hb hn
  rw [hmax n hb hn]

theorem interiorRepWitness_of_badCaseUpper (h : BadCaseUpper) :
    A343099.BadUpper.InteriorRepWitness :=
  A343099.InteriorWitness.interiorRepWitness_iff_badClassNumberMaximal.mpr
    (fun n hb hn => hPrim_eq_pow_of_badCaseUpper h hb hn)

/-- The bad-case structural upper count *is* the `InteriorRepWitness` form of the
open goal: no strictly interior reduced form at any bad `n`. -/
theorem badCaseUpper_iff_interiorRepWitness :
    BadCaseUpper ↔ A343099.BadUpper.InteriorRepWitness :=
  ⟨interiorRepWitness_of_badCaseUpper, badCaseUpper_of_interiorRepWitness⟩

/-! ## §3. The squarefree form versus Gauss, with no slack

The proved repeated-coordinate count (`A343099.Orbit.r3prim_eq_24_mul_nCount`)
identifies `r3prim d` with `24 * nCount d` on bad `d`, so on the squarefree bad
discriminants Gauss's inequality and the root-pair form of the structural upper
count are literally the same statement. -/

theorem squarefreeGaussBad_iff_squarefreeBadUpperN :
    SquarefreeGaussBad ↔ SquarefreeBadUpperN := by
  constructor
  · intro h d hsq hb hd
    have h1 := h d hsq hb hd
    have hr := A343099.repeatedCoordinateCount d hb hd
    rw [hr] at h1
    exact Nat.le_of_mul_le_mul_left h1 (by norm_num)
  · intro h d hsq hb hd
    have h1 := h d hsq hb hd
    have hr := A343099.repeatedCoordinateCount d hb hd
    rw [hr]
    exact Nat.mul_le_mul_left 24 h1

/-- The root-pair form implies the `2^(ω-1)` form (uncoupled root-pair bound). -/
theorem squarefreeBadUpper_of_squarefreeBadUpperN (h : SquarefreeBadUpperN) :
    SquarefreeBadUpper := by
  intro d hsq hb hd
  exact (h d hsq hb hd).trans (A343099.rootPairCountBound d hb.1)

theorem squarefreeGaussBad_of_oneSidedGauss (h : A343099.OneSidedGauss) :
    SquarefreeGaussBad :=
  squarefreeGaussBad_iff_squarefreeBadUpperN.mpr
    (squarefreeBadUpperN_of_squarefreeBadUpper (squarefreeBadUpper_of_badCaseUpper
      (badCaseUpper_of_oneSidedGauss h)) (fun d _ hb hd =>
        (A343099.hPrim_eq_pow_of_oneSidedGauss_bad
          (fun n hb' hn => h n hb'.1 hn) hb hd).2))

/-! ## §4. Prime support and the small split-prime obstruction -/

/-- A bad `n` that is not above `3` is exactly `3`. -/
theorem eq_three_of_bad_of_le {n : ℕ} (hb : A343099.Bad n) (hn : ¬ 3 < n) : n = 3 := by
  have h8 : n % 8 = 3 := hb.1
  rcases Nat.lt_or_ge n 3 with hlt | hge
  · rw [Nat.mod_eq_of_lt (by omega : n < 8)] at h8
    omega
  · omega

/-- `n.primeFactors` is nonempty for `n % 8 = 3`. -/
theorem primeFactors_card_pos {n : ℕ} (hn8 : n % 8 = 3) : 0 < n.primeFactors.card := by
  have hn1 : 1 < n := by omega
  obtain ⟨p, hp, hpdvd⟩ := Nat.exists_prime_and_dvd (by omega : n ≠ 1)
  exact Finset.card_pos.mpr ⟨p, Nat.mem_primeFactors.mpr ⟨hp, hpdvd, by omega⟩⟩

/-- Prime support from the much weaker `BadHasSolution` (Legendre three squares
plus `Bad`); this replaces the earlier derivation from `OneSidedGauss`. -/
theorem primeSupport_of_badHasSolution (h : A343099Track.BadHasSolution) :
    A343099.PrimeSupportObstruction :=
  A343099Track.primeSupport_of_badHasSolution h

/-- **`SmallSplitPrimeObstruction` from the bad-case upper bound alone.**  The
strictly interior split-prime form (proved unconditionally in
`A343099/Interior.lean`) exceeds `2^(ω n - 1)`, which the squeeze pins down. -/
theorem smallSplitPrime_of_badCaseUpper (h : BadCaseUpper) :
    A343099.SmallSplitPrimeObstruction := by
  intro n q hb hq hqodd hlarge hroot
  have hq2 : 2 ≤ q := hq.two_le
  have hn3 : 3 < n := by nlinarith
  have heq := hPrim_eq_pow_of_badCaseUpper h hb hn3
  have hlt := A343099.Interior.strictInteriorSplitPrimeForm n q hb hq hqodd hlarge hroot
  omega

/-! ## §5. The analytic comparison and the classification -/

theorem comparisonLE_of_badCaseUpper_and_effectiveLowerBound
    (h : BadCaseUpper) (heff : A343099.EffectiveReducedFormLowerBound) :
    A343099.BadSquarefreeClassNumberComparisonLE := by
  intro n hnsq hbad
  by_cases hn : 3 < n
  · have hu : (A343099.hPrim n : ℝ) ≤ (2 : ℝ) ^ (n.primeFactors.card - 1) := by
      exact_mod_cast h n hbad hn
    exact (heff hnsq hbad hn).trans hu
  · have hn3 : n = 3 := eq_three_of_bad_of_le hbad hn
    subst hn3
    have hcard : (3 : ℕ).primeFactors.card = 1 := by
      rw [Nat.Prime.primeFactors Nat.prime_three, Finset.card_singleton]
    rw [hcard]
    norm_num
    have hlog : 1 < Real.log (3 : ℝ) := lt_trans (by norm_num) Real.log_three_gt_d9
    have hsqrt : Real.sqrt (3 : ℝ) < 2 := by
      nlinarith [Real.sq_sqrt (by norm_num : (0 : ℝ) ≤ 3), Real.sqrt_nonneg 3]
    apply le_of_lt
    rw [div_lt_one (by nlinarith : (0 : ℝ) < 14 * Real.log 3)]
    nlinarith

/-- **The exact registered conclusion from the bad-case structural upper count,
`BadHasSolution`, and the analytic effective lower bound.**  No `OneSidedGauss`,
no split-prime hypothesis, and no prime-support hypothesis is taken: the last two
are derived above. -/
theorem bad_iff_mem_exceptions_of_badCaseUpper
    (h : BadCaseUpper) (hS : A343099Track.BadHasSolution)
    (heff : A343099.EffectiveReducedFormLowerBound) {n : ℕ} :
    (n % 8 = 3 ∧ ¬ ∃ a b c : ℕ, a < b ∧ b < c ∧
      n = (2 * a + 1) ^ 2 + (2 * b + 1) ^ 2 + (2 * c + 1) ^ 2) ↔
      n ∈ [3, 11, 19, 27, 43, 51, 67, 99, 123, 163, 187, 267, 627] :=
  A343099.bad_iff_mem_exceptions_of_le_comparison
    (primeSupport_of_badHasSolution hS) (smallSplitPrime_of_badCaseUpper h)
    (comparisonLE_of_badCaseUpper_and_effectiveLowerBound h heff)
    (A343099.finite_core_sieve_chunked (smallSplitPrime_of_badCaseUpper h))

/-- The `InteriorRepWitness` form of the same classification. -/
theorem bad_iff_mem_exceptions_of_interiorRepWitness
    (hW : A343099.BadUpper.InteriorRepWitness) (hS : A343099Track.BadHasSolution)
    (heff : A343099.EffectiveReducedFormLowerBound) {n : ℕ} :
    (n % 8 = 3 ∧ ¬ ∃ a b c : ℕ, a < b ∧ b < c ∧
      n = (2 * a + 1) ^ 2 + (2 * b + 1) ^ 2 + (2 * c + 1) ^ 2) ↔
      n ∈ [3, 11, 19, 27, 43, 51, 67, 99, 123, 163, 187, 267, 627] :=
  bad_iff_mem_exceptions_of_badCaseUpper (badCaseUpper_of_interiorRepWitness hW) hS heff

/-! ## §5b. The `Bad`-free analytic form of the interface

`A343099.a343099_of_reducedFormLowerBound` is the repository's version with a
classical-shaped analytic input (`ReducedFormLowerBound`, quantifying over all
squarefree `d % 4 = 3` above `10^8`).  The same conclusion is obtained below from
the bad-case structural upper count and `BadHasSolution`, replacing its uses of
`OneSidedGauss`. -/

theorem comparison_of_badCaseUpper_and_reducedFormLowerBound
    (h : BadCaseUpper) (hS : A343099Track.BadHasSolution)
    (hLB : A343099.ReducedFormLowerBound) :
    A343099.BadSquarefreeClassNumberComparison := by
  intro d hdsq hbad
  have hd8 : d % 8 = 3 := hbad.1
  have hd4 : d % 4 = 3 := by omega
  rcases lt_or_ge d 100000000 with hsmall | hlarge
  · have hcores := A343099.finite_core_sieve_chunked (smallSplitPrime_of_badCaseUpper h)
      hdsq hbad hsmall
    have hlt := A343099.sqrt_div_log_lt_one_of_mem_cores hcores
    have hone : (1 : ℝ) ≤ (2 : ℝ) ^ (d.primeFactors.card - 1) :=
      one_le_pow₀ (by norm_num)
    linarith
  · have hd3 : 3 < d := by omega
    have hupper : A343099.hPrim d ≤ 2 ^ (d.primeFactors.card - 1) := h d hbad hd3
    have hupperR : (A343099.hPrim d : ℝ) ≤ (2 : ℝ) ^ (d.primeFactors.card - 1) := by
      exact_mod_cast hupper
    have hle : Real.sqrt (d : ℝ) / (14 * Real.log (d : ℝ)) ≤
        (2 : ℝ) ^ (d.primeFactors.card - 1) :=
      le_trans (hLB hdsq hd4 hlarge) hupperR
    have hlt : (2 : ℝ) ^ (d.primeFactors.card - 1) <
        Real.sqrt (d : ℝ) / (14 * Real.log (d : ℝ)) := by
      by_cases hk : d.primeFactors.card ≤ 6
      · exact A343099.cutoff_small d (by exact_mod_cast hlarge) (by omega) hk
      · have hk7 : 7 ≤ d.primeFactors.card := by omega
        have hprod := A343099.oneBillion_mul_59_pow_lt_primeFactors_prod_of_bad
          (primeSupport_of_badHasSolution hS) hbad hk7
        rw [Nat.prod_primeFactors_of_squarefree hdsq] at hprod
        exact A343099.cutoff_large hprod.le hk7
    exact absurd hlt (not_lt.mpr hle)

/-- **The exact registered conclusion from the bad-case structural upper count,
`BadHasSolution`, and the `Bad`-free reduced-form lower bound.** -/
theorem a343099_of_badCaseUpper_and_reducedFormLowerBound
    (h : BadCaseUpper) (hS : A343099Track.BadHasSolution)
    (hLB : A343099.ReducedFormLowerBound) {n : ℕ} :
    (n % 8 = 3 ∧ ¬ ∃ a b c : ℕ, a < b ∧ b < c ∧
      n = (2 * a + 1) ^ 2 + (2 * b + 1) ^ 2 + (2 * c + 1) ^ 2) ↔
      n ∈ [3, 11, 19, 27, 43, 51, 67, 99, 123, 163, 187, 267, 627] :=
  A343099.bad_iff_mem_exceptions_of_le_comparison
    (primeSupport_of_badHasSolution hS) (smallSplitPrime_of_badCaseUpper h)
    (A343099.comparisonLE_of_comparison
      (comparison_of_badCaseUpper_and_reducedFormLowerBound h hS hLB))
    (A343099.finite_core_sieve_chunked (smallSplitPrime_of_badCaseUpper h))

/-! ## §6. The new interface is implied by the old one -/

/-- `OneSidedGauss` gives `BadHasSolution`: Gauss at a bad `n` bounds `hPrim n` by
`nCount n`, and `hPrim n > 0`.  (This is the argument of
`A343099.primeSupport_of_interface`, isolated.) -/
theorem badHasSolution_of_oneSidedGauss (h : A343099.OneSidedGauss) :
    A343099Track.BadHasSolution := by
  intro n hb
  have hpos : 0 < A343099.hPrim n := A343099.hPrim_pos_of_three_mod_eight hb.1
  rcases Nat.lt_or_ge 3 n with hn | hn
  · have hg := h n hb.1 hn
    have hd := A343099.repeatedCoordinateCount n hb hn
    rw [hd] at hg
    have hle : A343099.hPrim n ≤ A343099.Orbit.nCount n :=
      Nat.le_of_mul_le_mul_left hg (by norm_num)
    omega
  · have hn3 : n = 3 := eq_three_of_bad_of_le hb (by omega)
    subst hn3
    decide

/-- The old interface tuple `(OneSidedGauss, EffectiveReducedFormLowerBound)`
implies the new one. -/
theorem badCaseUpper_and_badHasSolution_of_oneSidedGauss (h : A343099.OneSidedGauss) :
    BadCaseUpper ∧ A343099Track.BadHasSolution :=
  ⟨badCaseUpper_of_oneSidedGauss h, badHasSolution_of_oneSidedGauss h⟩

/-! ## §7. The exact distance to the squarefree structural upper count

`SquarefreeBadUpper` only constrains squarefree `d`.  Every `n` is `d * f ^ 2`
with `d` squarefree (`exists_sq_mul_squarefree`) and badness descends
(`bad_squarefree_descent`), but `hPrim` does not descend: `hPrim (d * f ^ 2)` is
the reduced-form count of the non-fundamental discriminant `-d f ^ 2`, and no
compiled relation between it and `hPrim d` exists in the repository or in the
files of the previous runs.  The square-multiple case is therefore the whole
distance, and it is stated exactly below. -/

/-- **The squarefree part of the split-prime obstruction is free from the
squarefree structural upper count.**  For squarefree bad `n`, a strictly interior
split-prime form contradicts `SquarefreeBadUpper`, so that obstruction is
available on the squarefree population without `BadCaseUpper`. -/
theorem smallSplitPrime_of_squarefreeBadUpper (h : SquarefreeBadUpper)
    {n q : ℕ} (hsq : Squarefree n) (hb : A343099.Bad n)
    (hq : q.Prime) (hqodd : q % 2 = 1) (hlarge : 4 * q ^ 2 < n)
    (hroot : A343099.NonzeroRootNegMod n q) : False := by
  have hq2 : 2 ≤ q := hq.two_le
  have hn3 : 3 < n := by nlinarith
  have hup := h n hsq hb hn3
  have hlow := two_pow_le_hPrim hb.1 (by omega)
  have hlt := A343099.Interior.strictInteriorSplitPrimeForm n q hb hq hqodd hlarge hroot
  omega

/-- The square-multiple part of the bad-case structural upper count: the only
part not covered by `SquarefreeBadUpper`. -/
def NonSquarefreeBadUpper : Prop :=
  ∀ {d f : ℕ}, Squarefree d → 2 ≤ f → A343099.Bad (d * f ^ 2) → 3 < d * f ^ 2 →
    A343099.hPrim (d * f ^ 2) ≤ 2 ^ ((d * f ^ 2).primeFactors.card - 1)

/-- **Exact splitting.**  The bad-case structural upper count is the squarefree
structural upper count together with its square-multiple case, and nothing
else. -/
theorem badCaseUpper_of_squarefree_and_nonsquarefree
    (h : SquarefreeBadUpper) (hn : NonSquarefreeBadUpper) : BadCaseUpper := by
  intro n hb hn3
  obtain ⟨f, d, hfactor, hdsq⟩ := exists_sq_mul_squarefree n
  have hnodd : Odd (d * f ^ 2) := by
    rw [mul_comm, hfactor]
    exact bad_odd hb
  have hf : Odd f := odd_of_mul_odd_sq hnodd
  have hbad' : A343099.Bad (d * f ^ 2) := by rwa [mul_comm, hfactor]
  have hn3' : 3 < d * f ^ 2 := by rw [mul_comm, hfactor]; exact hn3
  by_cases hf1 : f = 1
  · subst hf1
    have hdn : d = n := by rw [← hfactor]; ring
    rw [← hdn]
    exact h d hdsq (by simpa using hbad') (by simpa using hn3')
  · have hf2 : 2 ≤ f := by
      obtain ⟨k, hk⟩ := hf
      omega
    have hle := hn hdsq hf2 hbad' hn3'
    rw [← hfactor]
    simpa [mul_comm] using hle

theorem squarefree_and_nonsquarefree_of_badCaseUpper (h : BadCaseUpper) :
    SquarefreeBadUpper ∧ NonSquarefreeBadUpper := by
  refine ⟨squarefreeBadUpper_of_badCaseUpper h, ?_⟩
  intro d f _ _ hb hn
  exact h (d * f ^ 2) hb hn

/-- `BadCaseUpper` is *exactly* its squarefree part plus its square-multiple
part. -/
theorem badCaseUpper_iff_squarefree_and_nonsquarefree :
    BadCaseUpper ↔ SquarefreeBadUpper ∧ NonSquarefreeBadUpper :=
  ⟨squarefree_and_nonsquarefree_of_badCaseUpper, fun h =>
    badCaseUpper_of_squarefree_and_nonsquarefree h.1 h.2⟩

end A343099.SqAudit

#print axioms A343099.SqAudit.badCaseUpper_of_oneSidedGauss
#print axioms A343099.SqAudit.squarefreeBadUpper_of_badCaseUpper
#print axioms A343099.SqAudit.squarefreeBadUpperN_of_squarefreeBadUpper
#print axioms A343099.SqAudit.two_pow_le_hPrim
#print axioms A343099.SqAudit.hPrim_eq_pow_of_badCaseUpper
#print axioms A343099.SqAudit.badCaseUpper_of_interiorRepWitness
#print axioms A343099.SqAudit.interiorRepWitness_of_badCaseUpper
#print axioms A343099.SqAudit.badCaseUpper_iff_interiorRepWitness
#print axioms A343099.SqAudit.squarefreeGaussBad_iff_squarefreeBadUpperN
#print axioms A343099.SqAudit.squarefreeBadUpper_of_squarefreeBadUpperN
#print axioms A343099.SqAudit.squarefreeGaussBad_of_oneSidedGauss
#print axioms A343099.SqAudit.primeFactors_card_pos
#print axioms A343099.SqAudit.primeSupport_of_badHasSolution
#print axioms A343099.SqAudit.smallSplitPrime_of_badCaseUpper
#print axioms A343099.SqAudit.comparisonLE_of_badCaseUpper_and_effectiveLowerBound
#print axioms A343099.SqAudit.bad_iff_mem_exceptions_of_badCaseUpper
#print axioms A343099.SqAudit.bad_iff_mem_exceptions_of_interiorRepWitness
#print axioms A343099.SqAudit.comparison_of_badCaseUpper_and_reducedFormLowerBound
#print axioms A343099.SqAudit.a343099_of_badCaseUpper_and_reducedFormLowerBound
#print axioms A343099.SqAudit.badHasSolution_of_oneSidedGauss
#print axioms A343099.SqAudit.badCaseUpper_and_badHasSolution_of_oneSidedGauss
#print axioms A343099.SqAudit.smallSplitPrime_of_squarefreeBadUpper
#print axioms A343099.SqAudit.badCaseUpper_of_squarefree_and_nonsquarefree
#print axioms A343099.SqAudit.squarefree_and_nonsquarefree_of_badCaseUpper
#print axioms A343099.SqAudit.badCaseUpper_iff_squarefree_and_nonsquarefree

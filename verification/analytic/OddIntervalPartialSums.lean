/-
# A343099 / smx2ew3i8 / member m6 — arithmetic reformulation and bypass audit

Direction (d2): arithmetic-bypass audit of the exposed `PintzCutoff.OddIntervalSign`.

Kernel-checked contents (no `sorry`, no new axioms, no `native_decide`):

1. `largeBad_*`: the exact arithmetic content of `Consolidated.Cutoff.LargeBad`
   (`Squarefree`, `d % 8 = 3`, `¬ IsSumThreeDistinctOddSquares`, prime support,
   `10^8 ≤ d`), so that every later step is visibly independent of any
   re-encoding of the bad set.

2. `oddIntervalSign_of_broader`: the exposed primitive follows from the same
   real-value nonnegativity for the *larger* class that keeps only the local
   congruence data `Squarefree`, `d % 8 = 3`, prime support, `10^8 ≤ d` and
   DROPS `¬ IsSumThreeDistinctOddSquares`.  Consequently no arithmetic content
   of the bad-representation condition can be what makes the sign obligation
   true; a proof must work from the congruence data alone.  This is the formal
   statement of the "no arithmetic bypass" audit of direction (6).

3. `oddIntervalSign_iff_partialSums`: the exposed primitive is equivalent to a
   statement about FINITE character sums only:
   for every admissible `d`, every `19/20 ≤ s < 1` and every `N ≥ 1`,
   `-d * N^(-s) ≤ ∑_{n ≤ N} χ_d(n) n^(-s)`.
   No analytic continuation, no L-function, no limit occurs in the equivalent
   form; the `L`-function enters only through the explicit Abel error
   `JacobiAbel.ordered_error`.  This is the exact arithmetic residue of the
   obligation: uniform cancellation of the ordered quadratic-character sums.

4. `oddOrderedValue_eq`: the witness `v` demanded by the primitive is unique and
   equals `(1 + 2^(-s)) * Lreal d s`, so the primitive carries no slack.

Nothing here proves `OddIntervalSign`; the equivalent finite-sum form is a
calibration of where the difficulty sits.
-/
import RealAbelSign
import SubOneContinuation

set_option linter.unusedVariables false

open Filter Set
open scoped Topology BigOperators

namespace A343099.M6

open A343099.JacobiCharacter (chi)
open A343099.JacobiAbel (Lreal)
open A343099.JacobiOddSeries (oddCoefficient)
open A343099.Consolidated.Cutoff (LargeBad)

/-! ## 1. The arithmetic content of `LargeBad`. -/

theorem largeBad_squarefree {d : ℕ} (h : LargeBad d) : Squarefree d := h.1

theorem largeBad_mod_eight {d : ℕ} (h : LargeBad d) : d % 8 = 3 := h.2.1.1

theorem largeBad_not_representable {d : ℕ} (h : LargeBad d) :
    ¬ OMA.S_oeis_a343099.IsSumThreeDistinctOddSquares d := h.2.1.2

theorem largeBad_primeSupport {d : ℕ} (h : LargeBad d) : A343099.PrimeSupport d := h.2.2.1

theorem largeBad_ge {d : ℕ} (h : LargeBad d) : 100000000 ≤ d := h.2.2.2

theorem largeBad_gt_one {d : ℕ} (h : LargeBad d) : 1 < d := by
  have := largeBad_ge h
  omega

theorem largeBad_neZero {d : ℕ} (h : LargeBad d) : NeZero d :=
  ⟨by have := largeBad_gt_one h; omega⟩

/-! ## 2. The bad-representation condition is not used by the obligation. -/

/-- The exposed primitive follows from nonnegativity of the native real value on
the same interval for the strictly larger class obtained by dropping
`¬ IsSumThreeDistinctOddSquares d`.  Hence the sign obligation is a statement
about the local congruence data `d % 8 = 3` (plus squarefree/support/size) and
not about the arithmetic of the exceptional bad set. -/
theorem oddIntervalSign_of_broader
    (h : ∀ d : ℕ, Squarefree d → d % 8 = 3 → A343099.PrimeSupport d → 100000000 ≤ d →
      ∀ s : ℝ, 19 / 20 ≤ s → s < 1 → 0 ≤ Lreal d s) :
    A343099.PintzCutoff.OddIntervalSign := by
  refine A343099.RealAbelSign.oddIntervalSign_iff_nonneg.mpr ?_
  rintro d ⟨hsf, ⟨hm, _hnr⟩, hsup, hbig⟩ s hs0 hs1
  exact h d hsf hm hsup hbig s hs0 hs1

/-- Same statement in the `NoRealZeroAbove` shape: a fixed-width zero-free strip
for the larger class settles the primitive. -/
theorem oddIntervalSign_of_broader_strip
    (H : ∀ d : ℕ, Squarefree d → d % 8 = 3 → A343099.PrimeSupport d →
      100000000 ≤ d → ∀ β : ℝ, 19 / 20 ≤ β → Lreal d β = 0 → False) :
    A343099.PintzCutoff.OddIntervalSign :=
  oddIntervalSign_of_broader fun d hsf hm hsup hbig s hs0 hs1 =>
    (A343099.RealAbelSign.pos_of_no_real_zero hm
      (fun t ht0 ht1 => H d hsf hm hsup hbig t ht0) s hs0 hs1).le

/-! ## 3. The obligation is exactly a finite-sum inequality. -/

/-- **Per-point form.**  At a character with `d % 8 = 3` and any `s > 0`, the
native real value is nonnegative exactly when every finite ordered sum is at
least the explicit Abel term `-d * N^(-s)`. -/
theorem nonneg_iff_partialSums {d : ℕ} (hd : d % 8 = 3) {s : ℝ} (hs : 0 < s) :
    0 ≤ Lreal d s ↔ ∀ N : ℕ, 1 ≤ N →
      -((d : ℝ) * (N : ℝ) ^ (-s)) ≤
        ∑ n ∈ Finset.Icc 1 N, (chi d n : ℝ) * (n : ℝ) ^ (-s) := by
  constructor
  · intro hnn N hN
    have herr := A343099.JacobiAbel.ordered_error d hd hs
      (show (1 : ℝ) ≤ (N : ℝ) by exact_mod_cast hN)
    simp only [Nat.floor_natCast] at herr
    have h1 := (abs_le.mp herr).1
    linarith
  · intro h
    have hlim := A343099.JacobiAbel.ordered_limit d hd hs
    have hzero : Tendsto (fun N : ℕ => -((d : ℝ) * (N : ℝ) ^ (-s))) atTop (𝓝 0) := by
      have hpow : Tendsto (fun N : ℕ => (N : ℝ) ^ (-s)) atTop (𝓝 0) :=
        (tendsto_rpow_neg_atTop hs).comp tendsto_natCast_atTop_atTop
      have hmul : Tendsto (fun N : ℕ => (d : ℝ) * (N : ℝ) ^ (-s)) atTop (𝓝 0) := by
        simpa using hpow.const_mul (d : ℝ)
      simpa using hmul.neg
    refine le_of_tendsto_of_tendsto hzero hlim ?_
    filter_upwards [eventually_ge_atTop (1 : ℕ)] with N hN
    exact h N hN

/-- **The exposed primitive in purely arithmetic form.**  For every admissible
`d`, every `s ∈ [19/20,1)` and every `N ≥ 1`, the ordered quadratic-character
sum is bounded below by the explicit Abel term `-d * N^(-s)`.

Forward direction: a nonnegative limit plus the explicit Abel error
`|∑_{n≤N} χ(n)n^{-s} - Lreal d s| ≤ d * N^{-s}`.

Backward direction: let `N → ∞`; the Abel term tends to `0`. -/
theorem oddIntervalSign_iff_partialSums :
    A343099.PintzCutoff.OddIntervalSign ↔
      ∀ d : ℕ, LargeBad d → ∀ s : ℝ, 19 / 20 ≤ s → s < 1 → ∀ N : ℕ, 1 ≤ N →
        -((d : ℝ) * (N : ℝ) ^ (-s)) ≤
          ∑ n ∈ Finset.Icc 1 N, (chi d n : ℝ) * (n : ℝ) ^ (-s) := by
  constructor
  · intro h d hd s hs0 hs1 N hN
    exact (nonneg_iff_partialSums hd.2.1.1 (by linarith : (0 : ℝ) < s)).mp
      (A343099.RealAbelSign.oddIntervalSign_iff_nonneg.mp h d hd s hs0 hs1) N hN
  · intro h
    refine A343099.RealAbelSign.oddIntervalSign_iff_nonneg.mpr ?_
    intro d hd s hs0 hs1
    exact (nonneg_iff_partialSums hd.2.1.1 (by linarith : (0 : ℝ) < s)).mpr
      (fun N hN => h d hd s hs0 hs1 N hN)

/-- A negative value at some admissible point forces a finite ordered sum below
zero: the finite-sum criterion cannot be rescued by the Abel slack. -/
theorem exists_partialSum_lt_of_neg {d : ℕ} (hd : d % 8 = 3) {s : ℝ} (hs : 0 < s)
    (hneg : Lreal d s < 0) :
    ∃ N : ℕ, 1 ≤ N ∧ (∑ n ∈ Finset.Icc 1 N, (chi d n : ℝ) * (n : ℝ) ^ (-s)) < 0 := by
  have hcont := A343099.JacobiAbel.ordered_limit d hd hs
  have hev : ∀ᶠ N : ℕ in atTop,
      (∑ n ∈ Finset.Icc 1 N, (chi d n : ℝ) * (n : ℝ) ^ (-s)) < 0 :=
    hcont.eventually (Iio_mem_nhds hneg)
  obtain ⟨N, hN⟩ := Eventually.exists (hev.and (eventually_ge_atTop (1 : ℕ)))
  exact ⟨N, hN.2, hN.1⟩

/-! ## 4. The witness demanded by the primitive is unique. -/

theorem oddOrderedValue_eq {d : ℕ} (hd : d % 8 = 3) {s : ℝ} (hs : 0 < s) {v : ℝ}
    (hv : Tendsto (fun N : ℕ => ∑ n ∈ Finset.Icc 1 N,
        (oddCoefficient d n : ℝ) * (n : ℝ) ^ (-s)) atTop (𝓝 v)) :
    v = (1 + (2 : ℝ) ^ (-s)) * Lreal d s :=
  tendsto_nhds_unique hv (A343099.RealAbelSign.odd_ordered_limit d hd hs)

/-- Consequently the primitive is equivalent to its "value" form, with the
witness pinned to the explicit expression. -/
theorem oddIntervalSign_iff_value :
    A343099.PintzCutoff.OddIntervalSign ↔
      ∀ d : ℕ, LargeBad d → ∀ s : ℝ, 19 / 20 ≤ s → s < 1 →
        0 ≤ (1 + (2 : ℝ) ^ (-s)) * Lreal d s := by
  rw [A343099.RealAbelSign.oddIntervalSign_iff_nonneg]
  constructor
  · intro h d hd s hs0 hs1
    exact mul_nonneg (by positivity) (h d hd s hs0 hs1)
  · intro h d hd s hs0 hs1
    have hpos : (0 : ℝ) < 1 + (2 : ℝ) ^ (-s) := by positivity
    exact (mul_nonneg_iff_of_pos_left hpos).mp (h d hd s hs0 hs1)

/-! ## 5. Logical landscape: emptiness of `LargeBad` settles the primitive. -/

/-- If the bad class is empty (which is precisely the classification content the
`H2` assembly aims at), the exposed primitive holds vacuously.  So the primitive
carries no information beyond `¬ ∃ d, LargeBad d`: it is a sufficient analytic
device for that emptiness, not an independent consequence of the structural
suppliers. -/
theorem oddIntervalSign_of_no_largeBad (h : ∀ d : ℕ, ¬ LargeBad d) :
    A343099.PintzCutoff.OddIntervalSign := by
  intro d hd
  exact absurd hd (h d)

/-- The consumer's single-point sign obligation `CandidateSign Lreal` at
`s = 31/32`, in the finite-sum form of Section 3. -/
theorem candidateSign_of_partialSums
    (h : ∀ d : ℕ, LargeBad d → ∀ N : ℕ, 1 ≤ N →
      -((d : ℝ) * (N : ℝ) ^ (-(31 / 32 : ℝ))) ≤
        ∑ n ∈ Finset.Icc 1 N, (chi d n : ℝ) * (n : ℝ) ^ (-(31 / 32 : ℝ))) :
    A343099.Consolidated.Cutoff.CandidateSign Lreal := by
  intro d hd
  exact (nonneg_iff_partialSums hd.2.1.1 (by norm_num : (0 : ℝ) < 31 / 32)).mpr
    (h d hd)


#print axioms largeBad_squarefree
#print axioms largeBad_mod_eight
#print axioms largeBad_not_representable
#print axioms largeBad_primeSupport
#print axioms largeBad_ge
#print axioms largeBad_neZero
#print axioms oddIntervalSign_of_broader
#print axioms oddIntervalSign_of_broader_strip
#print axioms oddIntervalSign_iff_partialSums
#print axioms nonneg_iff_partialSums
#print axioms exists_partialSum_lt_of_neg
#print axioms oddOrderedValue_eq
#print axioms oddIntervalSign_iff_value
#print axioms oddIntervalSign_of_no_largeBad
#print axioms candidateSign_of_partialSums

end A343099.M6

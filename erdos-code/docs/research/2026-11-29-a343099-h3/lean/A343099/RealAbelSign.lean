import Mathlib

/-!
# Real-only H2 sign assembly (source-only candidate)
The H3 theorem is independent of this secondary module. These declarations
use concrete character, divisor and ordered partial sums. The ordered product,
real Abel integral identity and numerical lower estimate are explicit open
formal interfaces, not asserted theorems. No complex zeta or OAI import.
The real mathematical derivation is in REAL_ABEL_LAMPORT_PLUS.md.
UNCOMPILED; use the actual pinned Modal environment for checking.
-/
namespace A343099RealAbel
open Filter MeasureTheory
open scoped BigOperators Topology

def chi (d n : ℕ) : ℤ := jacobiSym (n : ℤ) d

def coeff (d n : ℕ) : ℤ := ∑ m ∈ n.divisors, chi d m

def partialChi (d N : ℕ) : ℤ := ∑ m ∈ Finset.Icc 1 N, chi d m

def partialCoeff (d N : ℕ) : ℤ := ∑ n ∈ Finset.Icc 1 N, coeff d n

-- Exactly the pre-existing H2 Abel definition, without changing its meaning.
noncomputable def Lreal (d : ℕ) (s : ℝ) : ℝ :=
  s * ∫ t in Set.Ioi (1 : ℝ),
    (partialChi d ⌊t⌋₊ : ℝ) * Real.rpow t (-s-1)

def etaCoeff (n : ℕ) : ℤ :=
  if n = 0 then 0 else if n % 2 = 0 then -1 else 1

def etaPartial (N : ℕ) : ℤ :=
  ∑ k ∈ Finset.range N, etaCoeff (k+1)

-- RA1: the actual alternating partial sum is 0 or 1, not an absolute sum.
theorem etaPartial_eq (N : ℕ) : etaPartial N = if N % 2 = 1 then 1 else 0 := by
  induction N with
  | zero => simp [etaPartial]
  | succ N ih =>
    unfold etaPartial at ih ⊢
    rw [Finset.sum_range_succ, ih]
    have hp : N % 2 = 0 ∨ N % 2 = 1 := by omega
    rcases hp with he | ho
    · have hnext : (N+1) % 2 = 1 := by omega
      simp [etaCoeff, he, hnext, Nat.succ_eq_add_one]
    · have hnext : (N+1) % 2 = 0 := by omega
      simp [etaCoeff, ho, hnext, Nat.succ_eq_add_one]

noncomputable def etaReal (s : ℝ) : ℝ :=
  s * ∫ t in Set.Ioi (1 : ℝ),
    (etaPartial ⌊t⌋₊ : ℝ) * Real.rpow t (-s-1)

-- RA1.2: enough for sign assembly; strict positivity is not required.
theorem etaReal_nonneg (s : ℝ) (hs : 0 ≤ s) : 0 ≤ etaReal s := by
  unfold etaReal
  apply mul_nonneg hs
  refine setIntegral_nonneg measurableSet_Ioi (fun t ht => ?_)
  have ht0 : 0 ≤ t := le_trans (by norm_num : (0 : ℝ) ≤ 1) ht.le
  apply mul_nonneg ?_ (Real.rpow_nonneg ht0 _)
  rw [etaPartial_eq]
  split <;> norm_num

noncomputable def regularizedProduct (d : ℕ) (s : ℝ) : ℝ :=
  etaReal s * Lreal d s / (1 - Real.rpow 2 (1-s))

theorem factor_negative (s : ℝ) (hs : s < 1) :
    1 - Real.rpow 2 (1-s) < 0 := by
  apply sub_neg.mpr
  exact Real.one_lt_rpow (by norm_num) (by linarith)

-- RA5: this replaces the ZetaSign input; no analytic-continuation claim.
theorem regularized_nonpos (d : ℕ) (s : ℝ) (hs0 : 0 ≤ s) (hs1 : s < 1)
    (hL : 0 ≤ Lreal d s) : regularizedProduct d s ≤ 0 := by
  unfold regularizedProduct
  exact div_nonpos_of_nonneg_of_nonpos
    (mul_nonneg (etaReal_nonneg s hs0) hL) (factor_negative s hs1).le

def altCoeff (d n : ℕ) : ℤ :=
  ∑ m ∈ n.divisors, chi d m * etaCoeff (n/m)

def partialAlt (d N : ℕ) : ℤ := ∑ n ∈ Finset.Icc 1 N, altCoeff d n

-- RA2: precise finite convolution/cancellation leaf, paper-proved; Lean OPEN.
def ConvolutionPartial : Prop :=
  ∀ d N : ℕ, partialAlt d N = partialCoeff d N - 2*partialCoeff d (N/2)

noncomputable def err (d : ℕ) (ell x : ℝ) : ℝ :=
  (partialCoeff d ⌊x⌋₊ : ℝ) - ell*x

-- RA2.2: exact cancellation on real arguments once floor transport is proved.
theorem linear_cancel (d : ℕ) (ell x : ℝ) :
    (partialCoeff d ⌊x⌋₊ : ℝ) - 2*(partialCoeff d ⌊x/2⌋₊ : ℝ) =
      err d ell x - 2*err d ell (x/2) := by
  unfold err
  ring

-- RA3: real conditional Dirichlet series, with the original order retained.
-- Paper proof uses bounded partial sums and the weighted hyperbola identity.
-- This is NOT a `tsum` of a conditionally convergent series.
def OrderedProduct : Prop :=
  ∀ d : ℕ, Squarefree d → d % 8 = 3 → 100000000 ≤ d →
    Tendsto (fun N : ℕ => ∑ n ∈ Finset.Icc 1 N,
      (altCoeff d n : ℝ) * Real.rpow (n : ℝ) (-(31/32 : ℝ))) atTop
      (𝓝 (etaReal (31/32) * Lreal d (31/32)))

-- RA4: concrete real Abel transform; derive from RA2/RA3, not assumed globally.
def RealAbelIdentity : Prop :=
  ∀ d : ℕ, Squarefree d → d % 8 = 3 → 100000000 ≤ d →
    regularizedProduct d (31/32) =
      -(31 : ℝ) * Lreal d 1 + (31/32 : ℝ) *
        ∫ t in Set.Ioi (1 : ℝ), err d (Lreal d 1) t * Real.rpow t (-(31/32 : ℝ)-1)

-- RA5: exact revised consumer of H2.power_bound_of_sign. The already verified
-- H2 integer-power argument is unchanged; only the real F input is replaced.
def RealAbelLower : Prop :=
  ∀ d : ℕ, Squarefree d → d % 8 = 3 → 100000000 ≤ d →
    ∀ u : ℝ, 0 < u → u^64 = (d : ℝ) →
      1 - 1/u^93 - (9/4 : ℝ)*(31/15)/u^13 -
          31*Lreal d 1*u^3 ≤ regularizedProduct d (31/32)

-- Pure sign discharge for the revised comparison, with no imported theorem.
theorem comparison_nonpos (d : ℕ) (u : ℝ) (hsf : Squarefree d)
    (hmod : d % 8 = 3) (hd : 100000000 ≤ d) (hu : 0 < u)
    (hud : u^64 = (d : ℝ)) (habel : RealAbelLower)
    (hL : 0 ≤ Lreal d (31/32)) :
    1 - 1/u^93 - (9/4 : ℝ)*(31/15)/u^13 - 31*Lreal d 1*u^3 ≤ 0 := by
  exact (habel d hsf hmod hd u hu hud).trans
    (regularized_nonpos d (31/32) (by norm_num) (by norm_num) hL)

end A343099RealAbel

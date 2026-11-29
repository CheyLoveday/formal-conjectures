import Mathlib

/-!
# Coverage audit for the real-Abel interval sign obligations

The classical zero-free region (Gronwall 1913, Landau 1918, Titchmarsh 1930) for a Dirichlet
character chi mod q has the real-axis shape

  sigma > 1 - A / (log q + 2)   (the t = 0 slice of sigma > 1 - A/(log q + log(|t|+2))),

and for **real** chi there is at most one zero in that region, which must be real and simple
(a "Siegel zero").  This file records only two things:

* the arithmetic of *coverage*: when does the region reach down to sigma_0, i.e. contain the
  whole of [sigma_0,1)?  (`edgeAt_le_iff`, and the instantiations `coverage_31_32`,
  `coverage_19_20`, `coverage_7_8`);
* the logic of *transfer*: given at most one exceptional real zero, nonvanishing on [sigma_0,1)
  is **equivalent** to that exceptional zero lying below sigma_0 (`interval_nonvanishing_iff`),
  and no region of this shape covers a fixed [sigma_0,1) for unbounded conductor
  (`exists_conductor_edge_gt`).

Everything analytic is an explicit hypothesis.  The point of the file is that the interval
obligations [31/32,1), [19/20,1), (7/8,1) are *not* consequences of a zero-free region of
classical shape for unbounded conductor: they are exactly statements that no real zero (no
Siegel zero, no other real zero) occurs above the threshold, i.e. absolute-gap statements.
-/

namespace ZeroFreeAudit

open Set

noncomputable section

/-- The real-axis slice of a classical zero-free region, carrying only its constant `A`. -/
structure Region where
  /-- The constant `A` in `sigma > 1 - A / x`. -/
  A : ℝ
  /-- Positivity, as in the classical statement. -/
  hA : 0 < A

/-- Left edge of the region `sigma > 1 - A / x`. -/
def Region.edgeAt (r : Region) (x : ℝ) : ℝ := 1 - r.A / x

/-- **Coverage criterion.**  For `x > 0`, the half-line `sigma > edgeAt x` contains the whole
interval `[sigma_0,1)` exactly when `A >= (1 - sigma_0) x`. -/
theorem edgeAt_le_iff (r : Region) {x σ₀ : ℝ} (hx : 0 < x) :
    r.edgeAt x ≤ σ₀ ↔ (1 - σ₀) * x ≤ r.A := by
  have h1 : r.edgeAt x ≤ σ₀ ↔ 1 - σ₀ ≤ r.A / x := by
    unfold Region.edgeAt
    constructor <;> intro h <;> linarith
  rw [h1, le_div_iff₀ hx]

/-- Strict form of `edgeAt_le_iff`. -/
theorem lt_edgeAt_iff (r : Region) {x σ₀ : ℝ} (hx : 0 < x) :
    σ₀ < r.edgeAt x ↔ r.A < (1 - σ₀) * x := by
  have h1 : σ₀ < r.edgeAt x ↔ r.A / x < 1 - σ₀ := by
    unfold Region.edgeAt
    constructor <;> intro h <;> linarith
  rw [h1, div_lt_iff₀ hx]

/-- **No region of this shape reaches a fixed `sigma_0 < 1` for all `x`:**  whatever the constant
`A > 0`, there are larger `x` for which the region misses `sigma_0`. -/
theorem exists_edgeAt_gt (r : Region) {σ₀ : ℝ} (hσ : σ₀ < 1) :
    ∃ x : ℝ, 0 < x ∧ σ₀ < r.edgeAt x := by
  have hpos : 0 < 1 - σ₀ := by linarith
  have hxpos : 0 < r.A / (1 - σ₀) + 1 := by
    have := div_pos r.hA hpos
    linarith
  refine ⟨r.A / (1 - σ₀) + 1, hxpos, ?_⟩
  rw [lt_edgeAt_iff r hxpos]
  have hcancel : (1 - σ₀) * (r.A / (1 - σ₀)) = r.A := mul_div_cancel₀ r.A hpos.ne'
  nlinarith

/-- `log q + 2` is unbounded above, so the same failure happens along conductors. -/
theorem exists_conductor_edge_gt (r : Region) {σ₀ : ℝ} (hσ : σ₀ < 1) :
    ∃ q : ℕ, 1 ≤ q ∧ σ₀ < r.edgeAt (Real.log q + 2) := by
  obtain ⟨x, hx, hlt⟩ := exists_edgeAt_gt r hσ
  have hpos : 0 < 1 - σ₀ := by linarith
  set q : ℕ := Nat.ceil (Real.exp x) + 1 with hq
  have hq1 : 1 ≤ q := Nat.succ_le_succ (Nat.zero_le _)
  have hqpos : (0 : ℝ) < q := by exact_mod_cast hq1
  have hlog : x < Real.log q := by
    rw [Real.lt_log_iff_exp_lt hqpos]
    have h1 : Real.exp x ≤ (Nat.ceil (Real.exp x) : ℝ) := Nat.le_ceil _
    have h2 : (Nat.ceil (Real.exp x) : ℝ) < (q : ℝ) := by
      simp only [hq]
      push_cast
      linarith
    linarith
  have hx2 : (0 : ℝ) < Real.log q + 2 := by
    have : 0 < Real.log q := lt_trans hx hlog
    linarith
  refine ⟨q, hq1, ?_⟩
  rw [lt_edgeAt_iff r hx2]
  have hxA : r.A < (1 - σ₀) * x := (lt_edgeAt_iff r hx).1 hlt
  nlinarith

/-! ## Transfer: the interval obligation is an exceptional-zero exclusion -/

/-- If the region above `edge` can contain only the single real point `beta`, and the region
reaches below `sigma_0`, then `beta < sigma_0` forces nonvanishing on `[sigma_0,1)`. -/
theorem no_zero_on_Ico_of_permissible {Z : Set ℝ} {β σ₀ edge : ℝ}
    (hZ : Z ∩ Set.Ioi edge ⊆ {β}) (hedge : edge < σ₀) (hβ : β < σ₀) :
    Z ∩ Set.Ico σ₀ 1 = ∅ := by
  by_contra hne
  obtain ⟨z, hzZ, hzI⟩ := Set.nonempty_iff_ne_empty.2 hne
  have hz : z ∈ Z ∩ Set.Ioi edge := ⟨hzZ, lt_of_lt_of_le hedge hzI.1⟩
  have hzβ : z = β := by simpa using hZ hz
  rw [hzβ] at hzI
  exact absurd hzI.1 (not_le.mpr hβ)

/-- Conversely, a zero at `beta` in `[sigma_0,1)` defeats nonvanishing there. -/
theorem nonempty_of_exceptional_mem {Z : Set ℝ} {β σ₀ : ℝ}
    (hβZ : β ∈ Z) (hβI : β ∈ Set.Ico σ₀ 1) : (Z ∩ Set.Ico σ₀ 1).Nonempty :=
  ⟨β, hβZ, hβI⟩

/-- **Main transfer.**  Suppose `L` vanishes inside `[sigma_0,1)` exactly on the set `Z`, that
inside the classical region above `edge` the only possible zero is the exceptional real zero
`beta`, that `beta < 1`, and that the region reaches below `sigma_0`.  Then `L` is nonvanishing
on `[sigma_0,1)` **iff** the exceptional zero is not in `[sigma_0,1)`.  So the interval
obligation is exactly an exclusion of real zeros above `sigma_0`; no zero-free region of
classical shape can supply it beyond the point where the region stops covering the interval. -/
theorem interval_nonvanishing_iff {L : ℝ → ℂ} {Z : Set ℝ} {β σ₀ edge : ℝ}
    (hZeros : ∀ σ ∈ Set.Ico σ₀ 1, (L σ = 0 ↔ σ ∈ Z))
    (hZ : Z ∩ Set.Ioi edge ⊆ {β}) (hβZ : β ∈ Z) (hβ1 : β < 1) (hedge : edge < σ₀) :
    (∀ σ ∈ Set.Ico σ₀ 1, L σ ≠ 0) ↔ β ∉ Set.Ico σ₀ 1 := by
  constructor
  · intro hL hβI
    have h0 : L β = 0 := (hZeros β hβI).2 hβZ
    exact hL β hβI h0
  · intro hβ σ hσ hzero
    have hσZ : σ ∈ Z := (hZeros σ hσ).1 hzero
    have hlt : β < σ₀ := by
      by_contra hcon
      exact hβ ⟨not_lt.mp hcon, hβ1⟩
    have hempty := no_zero_on_Ico_of_permissible (Z := Z) (β := β) (σ₀ := σ₀)
      (edge := edge) hZ hedge hlt
    have hmem : σ ∈ Z ∩ Set.Ico σ₀ 1 := ⟨hσZ, hσ⟩
    rw [hempty] at hmem
    simp at hmem

/-! ## The three thresholds, and nesting -/

/-- Distances from `1`. -/
theorem distances_to_one :
    (1 : ℝ) - 31 / 32 = 1 / 32 ∧ (1 : ℝ) - 19 / 20 = 1 / 20 ∧ (1 : ℝ) - 7 / 8 = 1 / 8 := by
  norm_num

/-- The required region constant `A >= (1 - sigma_0)(log q + 2)` grows as the interval is
lowered, so covering `(7/8,1)` is strictly harder than covering `[19/20,1)`, which is strictly
harder than covering `[31/32,1)`. -/
theorem distance_order : (1 : ℝ) / 32 < 1 / 20 ∧ (1 : ℝ) / 20 < 1 / 8 := by
  norm_num

/-- The donor's half-plane `re s > 7/8` contains the archive's interval `[31/32,1)`. -/
theorem Ico_subset_Ioi_seven_eighths : Set.Ico (31 / 32 : ℝ) 1 ⊆ Set.Ioi (7 / 8 : ℝ) := by
  rintro x ⟨h1, -⟩
  exact lt_of_lt_of_le (by norm_num) h1

/-- Hence nonvanishing on `re s > 7/8` implies the archive's interval statement. -/
theorem nonvanishing_Ico_of_Ioi {L : ℝ → ℂ} {σ₀ σ₁ : ℝ}
    (hsub : Set.Ico σ₀ (1 : ℝ) ⊆ Set.Ioi σ₁) (h : ∀ σ ∈ Set.Ioi σ₁, L σ ≠ 0) :
    ∀ σ ∈ Set.Ico σ₀ (1 : ℝ), L σ ≠ 0 :=
  fun σ hσ => h σ (hsub hσ)

/-! ## Explicit required constants, in the archived `log d + 16` normalisation -/

/-- Covering `[31/32,1)` requires `A >= (log d + 16)/32`. -/
theorem coverage_31_32 (r : Region) {d : ℝ} (hd : 1 ≤ d) :
    r.edgeAt (Real.log d + 16) ≤ 31 / 32 ↔ (Real.log d + 16) / 32 ≤ r.A := by
  have hx : (0 : ℝ) < Real.log d + 16 := by
    have := Real.log_nonneg hd
    linarith
  rw [edgeAt_le_iff r hx]
  constructor <;> intro h <;> nlinarith

/-- Covering `[19/20,1)` requires `A >= (log d + 16)/20`. -/
theorem coverage_19_20 (r : Region) {d : ℝ} (hd : 1 ≤ d) :
    r.edgeAt (Real.log d + 16) ≤ 19 / 20 ↔ (Real.log d + 16) / 20 ≤ r.A := by
  have hx : (0 : ℝ) < Real.log d + 16 := by
    have := Real.log_nonneg hd
    linarith
  rw [edgeAt_le_iff r hx]
  constructor <;> intro h <;> nlinarith

/-- Covering `(7/8,1)` requires `A >= (log d + 16)/8`. -/
theorem coverage_7_8 (r : Region) {d : ℝ} (hd : 1 ≤ d) :
    r.edgeAt (Real.log d + 16) ≤ 7 / 8 ↔ (Real.log d + 16) / 8 ≤ r.A := by
  have hx : (0 : ℝ) < Real.log d + 16 := by
    have := Real.log_nonneg hd
    linarith
  rw [edgeAt_le_iff r hx]
  constructor <;> intro h <;> nlinarith

/-- At the archived scale `d = 10^8` (so `log d = 8 log 10`) the requirement is
`A >= log 10 / 4 + 1/2`. -/
theorem required_at_eight : (8 * Real.log 10 + 16) / 32 = Real.log 10 / 4 + 1 / 2 := by
  ring

/-- Since `log 10 > 2`, that requirement exceeds `1`. -/
theorem required_at_eight_gt_one (h : 2 < Real.log 10) :
    (1 : ℝ) < (8 * Real.log 10 + 16) / 32 := by
  rw [required_at_eight]
  linarith

/-- `log 10 > 2`, discharged from `e < 3`. -/
theorem two_lt_log_ten : (2 : ℝ) < Real.log 10 := by
  have h2 : Real.exp 2 = Real.exp 1 * Real.exp 1 := by
    rw [show (2 : ℝ) = 1 + 1 by norm_num, Real.exp_add]
  have h : Real.exp 2 < 10 := by
    rw [h2]
    have h1 : Real.exp 1 < 3 := Real.exp_one_lt_three
    nlinarith [Real.exp_pos 1]
  rw [Real.lt_log_iff_exp_lt (by norm_num : (0 : ℝ) < 10)]
  exact h

/-- At the archived scale `d = 10^8` the classical region would need `A > 1`, i.e. a region
deeper than `1/(log d + 16)` — not a region of classical shape at that conductor. -/
theorem required_at_eight_gt_one' : (1 : ℝ) < (8 * Real.log 10 + 16) / 32 :=
  required_at_eight_gt_one two_lt_log_ten

/-! ## The premise lattice, and a separation witness

`[31/32,1) ⊆ [19/20,1) ⊆ (7/8,1)`, so the obligations are increasingly strong in that order.
The archive's `[31/32,1)` premise does **not** discharge obligation (2)'s `[19/20,1)` premise:
nonvanishing on the smaller interval is strictly weaker, as an explicit affine witness shows.
-/

/-- The archive's interval is contained in obligation (2)'s interval. -/
theorem Ico_31_32_subset_Ico_19_20 : Set.Ico (31 / 32 : ℝ) 1 ⊆ Set.Ico (19 / 20 : ℝ) 1 := by
  rintro x ⟨h1, h2⟩
  exact ⟨le_trans (by norm_num) h1, h2⟩

/-- Obligation (2)'s interval is contained in the donor's half-plane. -/
theorem Ico_19_20_subset_Ioi_seven_eighths : Set.Ico (19 / 20 : ℝ) 1 ⊆ Set.Ioi (7 / 8 : ℝ) := by
  rintro x ⟨h1, -⟩
  exact lt_of_lt_of_le (by norm_num) h1

/-- **Separation.**  Nonvanishing on the archive's `[31/32,1)` does not give nonvanishing on
obligation (2)'s `[19/20,1)`: the affine witness vanishes at `24/25`, inside the latter and
outside the former.  So the two interval obligations cannot be substituted for one another. -/
theorem separating_witness :
    ∃ L : ℝ → ℂ,
      (∀ σ ∈ Set.Ico (31 / 32 : ℝ) 1, L σ ≠ 0) ∧
        ¬ (∀ σ ∈ Set.Ico (19 / 20 : ℝ) 1, L σ ≠ 0) := by
  refine ⟨fun σ => ((σ - 24 / 25 : ℝ) : ℂ), ?_, ?_⟩
  · intro σ hσ hzero
    have h : σ = 24 / 25 := by
      have h' : (σ - 24 / 25 : ℝ) = 0 := by
        have h2 : ((σ - 24 / 25 : ℝ) : ℂ) = 0 := hzero
        exact (Complex.ofReal_eq_zero).mp h2
      linarith
    have h1 : (31 / 32 : ℝ) ≤ σ := hσ.1
    rw [h] at h1
    norm_num at h1
  · intro hall
    have hmem : (24 / 25 : ℝ) ∈ Set.Ico (19 / 20 : ℝ) 1 := by
      constructor <;> norm_num
    exact hall (24 / 25) hmem (by simp)

/-! ## Sign transport: nonvanishing plus one positive value gives positivity

On a connected interval a continuous function with no zeros has constant sign, so on the interval
`CandidateNonvanishing` and "sign `≥ 0`" are the *same* premise once one positive value is known
(for `L(·,χ)` the value for `σ > 1` is available from the Euler product).  This is recorded here so
that the equivalence is not asserted without proof. -/

/-- **Constant sign.**  A continuous real function with no zeros on a preconnected set has the
sign of any one of its values there. -/
theorem pos_of_pos_of_ne_zero {f : ℝ → ℝ} {s : Set ℝ} (hs : IsPreconnected s)
    (hf : ContinuousOn f s) (hne : ∀ x ∈ s, f x ≠ 0) {σ₀ σ₁ : ℝ}
    (h₀ : σ₀ ∈ s) (h₁ : σ₁ ∈ s) (hpos : 0 < f σ₁) : 0 < f σ₀ := by
  rcases lt_trichotomy (f σ₀) 0 with h | h | h
  · have hmem : (0 : ℝ) ∈ Set.Icc (f σ₀) (f σ₁) := ⟨le_of_lt h, le_of_lt hpos⟩
    obtain ⟨y, hy, hy0⟩ := hs.intermediate_value h₀ h₁ hf hmem
    exact absurd hy0 (hne y hy)
  · exact absurd h (hne σ₀ h₀)
  · exact h

/-- **The interval sign is the interval nonvanishing.**  If `L` is continuous and nonvanishing on
`[σ₀, 1 + δ]` and positive at `1 + δ/2`, then `L > 0` on all of `[σ₀,1)`. -/
theorem pos_on_Ico_of_ne_zero {L : ℝ → ℝ} {σ₀ δ : ℝ} (hσ₀ : σ₀ ≤ 1) (hδ : 0 < δ)
    (hcont : ContinuousOn L (Set.Icc σ₀ (1 + δ)))
    (hne : ∀ x ∈ Set.Icc σ₀ (1 + δ), L x ≠ 0)
    (hpos : 0 < L (1 + δ / 2)) :
    ∀ σ ∈ Set.Ico σ₀ 1, 0 < L σ := by
  have hs : IsPreconnected (Set.Icc σ₀ (1 + δ)) := isPreconnected_Icc
  intro σ hσ
  exact pos_of_pos_of_ne_zero (s := Set.Icc σ₀ (1 + δ)) (σ₀ := σ) (σ₁ := 1 + δ / 2)
    hs hcont hne ⟨hσ.1, by linarith [hσ.2]⟩
    ⟨by linarith, by linarith⟩ hpos

/-! ## The weakest sufficient input, and its relation to the donor -/

/-- The **weakest zero-free input** that discharges the interval premise at `σ₀`: no zero of the
relevant set lies in `[σ₀,1)`.  Nothing about complex zeros, nothing uniform in the conductor. -/
def NoZeroAbove (Z : Set ℝ) (σ₀ : ℝ) : Prop := ∀ β ∈ Z, β < 1 → β < σ₀

/-- A half-plane statement to the left of `σ₀` gives `NoZeroAbove Z σ₀`. -/
theorem noZeroAbove_of_halfplane {Z : Set ℝ} {σ₀ σ₁ : ℝ} (hle : σ₁ < σ₀)
    (h : ∀ z ∈ Z, σ₁ < z → False) : NoZeroAbove Z σ₀ := by
  intro β hβ hβ1
  by_contra hcon
  exact h β hβ (lt_of_lt_of_le hle (not_lt.mp hcon))

/-- The donor's `7/8` half-plane, restricted to the real axis, gives the archive's `31/32` input. -/
theorem noZeroAbove_31_32_of_seven_eighths {Z : Set ℝ}
    (h : ∀ z ∈ Z, (7 / 8 : ℝ) < z → False) : NoZeroAbove Z (31 / 32) :=
  noZeroAbove_of_halfplane (by norm_num) h

/-- `NoZeroAbove` is exactly the hypothesis that `interval_nonvanishing_iff` consumes, so it is
sufficient as well as necessary: it is the weakest input of this shape. -/
theorem nonvanishing_of_noZeroAbove {L : ℝ → ℂ} {Z : Set ℝ} {σ₀ : ℝ}
    (hZeros : ∀ σ ∈ Set.Ico σ₀ 1, (L σ = 0 ↔ σ ∈ Z)) (hN : NoZeroAbove Z σ₀) :
    ∀ σ ∈ Set.Ico σ₀ 1, L σ ≠ 0 := by
  intro σ hσ hzero
  have hσZ : σ ∈ Z := (hZeros σ hσ).1 hzero
  exact absurd hσ.1 (not_le.mpr (hN σ hσZ hσ.2))

/-! ## The archive's own hypothesis shapes, transcribed

`candidate/CutoffJoin.lean:143` defines the consumed premise as the **point** sign at `31/32`,
while `candidate/PintzInputs.lean` consumes an **interval** sign at `19/20`.  These are different
in strength, and the archived route from the interval to the point runs through
`Consolidated.Sign.positive_left_of_nonzero`, i.e. through continuity plus a value at `1`. -/

/-- `CandidateSign`, as consumed by the archived assembly. -/
def CandidateSignShape (L : ℕ → ℝ → ℝ) (LargeBad : ℕ → Prop) : Prop :=
  ∀ d, LargeBad d → 0 ≤ L d (31 / 32)

/-- The interval sign hypothesis consumed by `GeneralPintzLower`. -/
def PintzIntervalSignShape (L : ℝ → ℝ) : Prop :=
  ∀ s : ℝ, 19 / 20 ≤ s → s < 1 → 0 ≤ L s

/-- The archive's point sign is strictly weaker than pointwise nonvanishing on `[31/32,1)`. -/
theorem point_sign_not_imp_interval_nonvanishing :
    ∃ L : ℝ → ℝ, 0 ≤ L (31 / 32) ∧ ¬ (∀ σ ∈ Set.Ico (31 / 32 : ℝ) 1, L σ ≠ 0) := by
  refine ⟨fun σ => σ - 31 / 32, by norm_num, ?_⟩
  intro hall
  have hmem : (31 / 32 : ℝ) ∈ Set.Ico (31 / 32 : ℝ) 1 := by
    constructor <;> norm_num
  exact hall (31 / 32) hmem (by norm_num)

/-- Nonnegativity on `[31/32,1)` does **not** give the interval sign that `GeneralPintzLower`
consumes on `[19/20,1)`: the affine witness is negative at `24/25`. -/
theorem nonneg_31_32_not_imp_nonneg_19_20 :
    ∃ L : ℝ → ℝ,
      (∀ σ ∈ Set.Ico (31 / 32 : ℝ) 1, 0 ≤ L σ) ∧
        ¬ (∀ σ ∈ Set.Ico (19 / 20 : ℝ) 1, 0 ≤ L σ) := by
  refine ⟨fun σ => σ - 31 / 32, ?_, ?_⟩
  · rintro σ ⟨h1, -⟩
    linarith
  · intro hall
    have hmem : (24 / 25 : ℝ) ∈ Set.Ico (19 / 20 : ℝ) 1 := by
      constructor <;> norm_num
    have h := hall (24 / 25) hmem
    norm_num at h

/-- Conversely the `19/20` interval hypothesis does give the `31/32` one. -/
theorem nonneg_19_20_imp_nonneg_31_32 {L : ℝ → ℝ} (h : PintzIntervalSignShape L) :
    ∀ σ ∈ Set.Ico (31 / 32 : ℝ) 1, 0 ≤ L σ := by
  rintro σ ⟨h1, h2⟩
  exact h σ (by linarith) h2

/-- **Capstone: the archive's consumed point sign from a zero-free input.**  If the only zeros of
`L` in `[31/32,1)` are none (`NoZeroAbove`), `L` is continuous on `[31/32,1]`, and `L 1 > 0`, then
`0 ≤ L (31/32)` — the shape of `CandidateSign`.  Conversely the point sign is strictly weaker
(`point_sign_not_imp_interval_nonvanishing`), so this is the exact analytic content of the
archive's premise. -/
theorem candidateSign_of_noZeroAbove {L : ℝ → ℝ} {Z : Set ℝ}
    (hZeros : ∀ σ ∈ Set.Ico (31 / 32 : ℝ) 1, (L σ = 0 ↔ σ ∈ Z))
    (hN : NoZeroAbove Z (31 / 32)) (hcont : ContinuousOn L (Set.Icc (31 / 32 : ℝ) 1))
    (hpos1 : 0 < L 1) : 0 ≤ L (31 / 32) := by
  have hne : ∀ σ ∈ Set.Ico (31 / 32 : ℝ) 1, L σ ≠ 0 := by
    intro σ hσ h0
    have hσZ : σ ∈ Z := (hZeros σ hσ).1 h0
    exact absurd hσ.1 (not_le.mpr (hN σ hσZ hσ.2))
  have hle : (31 / 32 : ℝ) ≤ 1 := by norm_num
  rcases lt_trichotomy (L (31 / 32)) 0 with h | h | h
  · obtain ⟨x, hx, hx0⟩ :=
      intermediate_value_Icc hle hcont (Set.mem_Icc.mpr ⟨h.le, hpos1.le⟩)
    have hx1 : x < 1 := lt_of_le_of_ne hx.2 (by rintro rfl; exact hpos1.ne' hx0)
    exact absurd hx0 (hne x ⟨hx.1, hx1⟩)
  · exact absurd h (hne (31 / 32) ⟨le_rfl, by norm_num⟩)
  · exact h.le

end

end ZeroFreeAudit

#print axioms ZeroFreeAudit.edgeAt_le_iff
#print axioms ZeroFreeAudit.exists_conductor_edge_gt
#print axioms ZeroFreeAudit.no_zero_on_Ico_of_permissible
#print axioms ZeroFreeAudit.interval_nonvanishing_iff
#print axioms ZeroFreeAudit.coverage_31_32
#print axioms ZeroFreeAudit.coverage_19_20
#print axioms ZeroFreeAudit.coverage_7_8
#print axioms ZeroFreeAudit.Ico_subset_Ioi_seven_eighths
#print axioms ZeroFreeAudit.nonvanishing_Ico_of_Ioi
#print axioms ZeroFreeAudit.Ico_31_32_subset_Ico_19_20
#print axioms ZeroFreeAudit.Ico_19_20_subset_Ioi_seven_eighths
#print axioms ZeroFreeAudit.separating_witness
#print axioms ZeroFreeAudit.pos_of_pos_of_ne_zero
#print axioms ZeroFreeAudit.pos_on_Ico_of_ne_zero
#print axioms ZeroFreeAudit.two_lt_log_ten
#print axioms ZeroFreeAudit.required_at_eight_gt_one'
#print axioms ZeroFreeAudit.noZeroAbove_of_halfplane
#print axioms ZeroFreeAudit.noZeroAbove_31_32_of_seven_eighths
#print axioms ZeroFreeAudit.nonvanishing_of_noZeroAbove
#print axioms ZeroFreeAudit.point_sign_not_imp_interval_nonvanishing
#print axioms ZeroFreeAudit.nonneg_31_32_not_imp_nonneg_19_20
#print axioms ZeroFreeAudit.nonneg_19_20_imp_nonneg_31_32
#print axioms ZeroFreeAudit.candidateSign_of_noZeroAbove

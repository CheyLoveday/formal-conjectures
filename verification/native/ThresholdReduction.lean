/-
  A343099 — donor-free, threshold-generic version of the donor's 7/8 reduction.

  `donor/src/OAI/NumberTheory/DirichletL/Supremum.lean` reduces
  `beta ≤ 7 / 8` to a uniform margin below the supremum of a set of real parts,
  and elaborates unchanged at Lean 4.35.0 / Mathlib 56a0058.  This file is an
  independent re-proof that does not depend on the donor at all, and it
  generalises the threshold from `7 / 8` to an arbitrary `θ`, so the same
  mechanism serves the `31 / 32` alternative the work package asks about.

  Imports only two small Mathlib modules.  No `sorry`, no `native_decide`.
-/
import Mathlib.Algebra.Order.Archimedean.Real.Basic
import Mathlib.Tactic.Linarith

namespace A343099Pin

/-! ## The margin -/

/-- `margin β θ ω σ = min (β - θ - ω) σ`.  For `θ = 7/8` this is exactly the
donor's `continuationMargin`. -/
def margin (β θ ω σ : ℝ) : ℝ := min (β - θ - ω) σ

lemma margin_pos {β θ ω σ : ℝ} (hω : ω < β - θ) (hσ : 0 < σ) : 0 < margin β θ ω σ :=
  lt_min (sub_pos.mpr hω) hσ

lemma margin_le_gap (β θ ω σ : ℝ) : margin β θ ω σ ≤ β - θ - ω := min_le_left _ _
lemma margin_le_sigma (β θ ω σ : ℝ) : margin β θ ω σ ≤ σ := min_le_right _ _

/-- The margin is small enough that the boundary stays strictly above `θ`. -/
theorem theta_lt_boundary {β θ ω σ : ℝ} (hω : 0 < ω) : θ < β - margin β θ ω σ := by
  have h := margin_le_gap β θ ω σ
  linarith

/-! ## Supremum facts -/

lemma exists_gt_sSup_sub {S : Set ℝ} (hne : S.Nonempty) (_hb : BddAbove S) {ε : ℝ}
    (hε : 0 < ε) : ∃ x ∈ S, sSup S - ε < x := by
  by_contra h
  push Not at h
  have : sSup S ≤ sSup S - ε := csSup_le hne h
  linarith

lemma not_uniformly_below {S : Set ℝ} (hne : S.Nonempty) (hb : BddAbove S) {ε : ℝ}
    (hε : 0 < ε) (h : ∀ x ∈ S, x ≤ sSup S - ε) : False := by
  obtain ⟨x, hx, hlt⟩ := exists_gt_sSup_sub hne hb hε
  exact (not_lt_of_ge (h x hx)) hlt

lemma exists_gt_sSup_sub_of_insert {S : Set ℝ} {a ε : ℝ} (hb : BddAbove (insert a S))
    (hε : 0 < ε) (ha : a ≤ sSup (insert a S) - ε) :
    ∃ x ∈ S, sSup (insert a S) - ε < x := by
  obtain ⟨x, hx, hlt⟩ := exists_gt_sSup_sub (Set.insert_nonempty a S) hb hε
  rcases Set.mem_insert_iff.mp hx with hxa | hxS
  · subst hxa
    exact absurd hlt (not_lt_of_ge ha)
  · exact ⟨x, hxS, hlt⟩

/-! ## The generic reduction -/

/-- **Threshold-generic 7/8 step.**  If every element of `S` is uniformly
bounded below `sSup S` by at least `margin (sSup S) θ ω σ`, then `sSup S ≤ θ`.
`θ` is arbitrary, so this serves `7/8` and `31/32` alike. -/
theorem sSup_le_of_uniform_margin {S : Set ℝ} (hne : S.Nonempty) (hb : BddAbove S) {θ : ℝ}
    (h : θ < sSup S → ∃ ω σ : ℝ, 0 < ω ∧ ω < sSup S - θ ∧ 0 < σ ∧
      ∀ x ∈ S, x ≤ sSup S - margin (sSup S) θ ω σ) :
    sSup S ≤ θ := by
  by_contra hcon
  push Not at hcon
  obtain ⟨ω, σ, _hω0, hω, hσ, hb'⟩ := h hcon
  exact not_uniformly_below hne hb (margin_pos hω hσ) hb'

/-- Sentinel version: the set is `insert a S` with a sentinel `a ≤ θ`, so the
sentinel can never be the element that violates the margin. -/
theorem sSup_insert_le_of_uniform_margin {S : Set ℝ} {a θ : ℝ} (ha : a ≤ θ)
    (hb : BddAbove (insert a S))
    (h : θ < sSup (insert a S) → ∃ ω σ : ℝ, 0 < ω ∧ ω < sSup (insert a S) - θ ∧ 0 < σ ∧
      ∀ x ∈ S, x ≤ sSup (insert a S) - margin (sSup (insert a S)) θ ω σ) :
    sSup (insert a S) ≤ θ := by
  by_contra hcon
  push Not at hcon
  obtain ⟨ω, σ, hω0, hω, hσ, hb'⟩ := h hcon
  have hε : 0 < margin (sSup (insert a S)) θ ω σ := margin_pos hω hσ
  have hboundary : θ < sSup (insert a S) - margin (sSup (insert a S)) θ ω σ :=
    theta_lt_boundary hω0
  have hsentinel : a ≤ sSup (insert a S) - margin (sSup (insert a S)) θ ω σ := by
    linarith
  obtain ⟨x, hx, hlt⟩ := exists_gt_sSup_sub_of_insert hb hε hsentinel
  exact (not_lt_of_ge (hb' x hx)) hlt

/-! ## The two thresholds this work package cares about -/

theorem sevenEighths_of_uniform_margin {S : Set ℝ} (hne : S.Nonempty) (hb : BddAbove S)
    (h : 7 / 8 < sSup S → ∃ ω σ : ℝ, 0 < ω ∧ ω < sSup S - 7 / 8 ∧ 0 < σ ∧
      ∀ x ∈ S, x ≤ sSup S - margin (sSup S) (7 / 8) ω σ) :
    sSup S ≤ 7 / 8 :=
  sSup_le_of_uniform_margin hne hb h

theorem sevenEighths_of_uniform_margin_with_sentinel {S : Set ℝ}
    (hb : BddAbove (insert (1 / 2 : ℝ) S))
    (h : 7 / 8 < sSup (insert (1 / 2 : ℝ) S) → ∃ ω σ : ℝ, 0 < ω ∧
      ω < sSup (insert (1 / 2 : ℝ) S) - 7 / 8 ∧ 0 < σ ∧
      ∀ x ∈ S, x ≤ sSup (insert (1 / 2 : ℝ) S) - margin (sSup (insert (1 / 2 : ℝ) S)) (7 / 8) ω σ) :
    sSup (insert (1 / 2 : ℝ) S) ≤ 7 / 8 :=
  sSup_insert_le_of_uniform_margin (by norm_num) hb h

/-- The `31/32` alternative: the weaker threshold needs the weaker margin. -/
theorem thirtyOneThirtySecondths_of_uniform_margin {S : Set ℝ} (hne : S.Nonempty)
    (hb : BddAbove S)
    (h : 31 / 32 < sSup S → ∃ ω σ : ℝ, 0 < ω ∧ ω < sSup S - 31 / 32 ∧ 0 < σ ∧
      ∀ x ∈ S, x ≤ sSup S - margin (sSup S) (31 / 32) ω σ) :
    sSup S ≤ 31 / 32 :=
  sSup_le_of_uniform_margin hne hb h

/-- `7/8 < 31/32`, so `sSup S ≤ 7/8` implies `sSup S ≤ 31/32`; the `31/32`
disjunction is strictly the weaker conclusion, never the stronger one. -/
theorem sevenEighths_le_thirtyOneThirtySecondths {S : Set ℝ}
    (h : sSup S ≤ 7 / 8) : sSup S ≤ 31 / 32 := by
  have : (7 / 8 : ℝ) ≤ 31 / 32 := by norm_num
  linarith

/-! ## Axiom footprints -/

#print axioms sSup_le_of_uniform_margin
#print axioms sSup_insert_le_of_uniform_margin
#print axioms sevenEighths_of_uniform_margin
#print axioms sevenEighths_of_uniform_margin_with_sentinel
#print axioms thirtyOneThirtySecondths_of_uniform_margin

end A343099Pin

/-
# A343099 / swarm smx1ilxn4 / m2 — direction (B): the exact-completion criterion

Companion note: `CoverageObstruction.md` in this directory states the full
finding, including the parts that are verified numerically rather than in Lean
(the failure of the *proper-class* coverage at `n = 35`).

This file contains the machine-checked half:

* `completion_of_two_sq`: for `b² - 4c = -n`, a representation `n = X² + 2Y²`
  produces an explicit normalised complementary pair with halved form exactly
  `(1,b,c)`: `u = (1,1,0)`, `w = (m, b-m, Y)`, `2m = X + b`; the cross product
  has squared norm `n`.  No parity hypothesis is needed (`X + b` is
  automatically even because `X² + b² = 2(2c - Y²)` and `t² ≡ t (mod 2)`).
* `no_two_sq_35`: `35 ≠ X² + 2Y²`.
* `exact_completion_3`: the criterion is not vacuous (`3 = 1² + 2·1²`).

No `sorry`, no custom axiom, no `native_decide`.
-/
import Mathlib
import A343099.GaussComplementBasis

namespace A343099.GaussBasis

/-- **Converse half of the exact-completion criterion.** If `n = X² + 2Y²` and
`b² - 4c = -n`, there are `u, w ∈ ℤ³` with `|u|² = 2`, `u·w = b`, `|w|² = 2c`,
and `|u×w|² = n`; i.e. the halved form of the pair is exactly `(1,b,c)`. -/
theorem completion_of_two_sq {n b c : ℤ} (hdisc : b ^ 2 - 4 * c = -n)
    {X Y : ℤ} (hXY : X ^ 2 + 2 * Y ^ 2 = n) :
    ∃ u w : ℤ × ℤ × ℤ,
      nrm u = 2 ∧ dot u w = b ∧ nrm w = 2 * c ∧ nrm (cross u w) = n := by
  have hsq : X ^ 2 + b ^ 2 = 2 * (2 * c - Y ^ 2) := by nlinarith
  have h2a : (2 : ℤ) ∣ X ^ 2 + b ^ 2 := ⟨2 * c - Y ^ 2, hsq⟩
  obtain ⟨k, hk⟩ := h2a
  obtain ⟨s1, hs1⟩ := two_dvd_sq_sub_self X
  obtain ⟨s2, hs2⟩ := two_dvd_sq_sub_self b
  have h2 : (2 : ℤ) ∣ X + b := by
    refine ⟨k - s1 - s2, ?_⟩
    have hkey : X + b = (X ^ 2 + b ^ 2) - ((X ^ 2 - X) + (b ^ 2 - b)) := by ring
    rw [hkey, hk, hs1, hs2]; ring
  obtain ⟨m, hm⟩ := h2
  have h1 : nrm ((1, 1, 0) : ℤ × ℤ × ℤ) = 2 := by simp [nrm, dot]
  have h2 : dot ((1, 1, 0) : ℤ × ℤ × ℤ) (m, b - m, Y) = b := by
    simp only [dot]; ring
  have h3 : nrm (m, b - m, Y) = 2 * c := by
    have hnorm : 2 * nrm (m, b - m, Y) = 4 * c := by
      calc
        2 * nrm (m, b - m, Y) = 2 * (m ^ 2 + (b - m) ^ 2) + 2 * Y ^ 2 := by
          simp only [nrm, dot]; ring
        _ = (2 * m - b) ^ 2 + b ^ 2 + 2 * Y ^ 2 := by ring
        _ = X ^ 2 + 2 * Y ^ 2 + b ^ 2 := by rw [show 2 * m - b = X by linarith [hm]]; ring
        _ = n + b ^ 2 := by rw [hXY]
        _ = 4 * c := by linarith [hdisc]
    linarith
  have h4 : nrm (cross ((1, 1, 0) : ℤ × ℤ × ℤ) (m, b - m, Y)) = n := by
    have hlag := lagrange ((1, 1, 0) : ℤ × ℤ × ℤ) (m, b - m, Y)
    rw [h1, h2, h3] at hlag
    calc
      nrm (cross ((1, 1, 0) : ℤ × ℤ × ℤ) (m, b - m, Y)) = 2 * (2 * c) - b ^ 2 := hlag.symm
      _ = n := by linarith [hdisc]
  exact ⟨_, _, h1, h2, h3, h4⟩

/-- `35` is not of the form `X² + 2Y²`. -/
theorem no_two_sq_35 : ¬ ∃ X Y : ℤ, X ^ 2 + 2 * Y ^ 2 = 35 := by
  rintro ⟨X, Y, h⟩
  have hY2 : Y ^ 2 ≤ 17 := by nlinarith [sq_nonneg X]
  have hX1 : -5 ≤ X := by nlinarith [sq_nonneg (X + 6)]
  have hX2 : X ≤ 5 := by nlinarith [sq_nonneg (X - 6)]
  have hY1 : -4 ≤ Y := by nlinarith [sq_nonneg (Y + 5)]
  have hY2' : Y ≤ 4 := by nlinarith [sq_nonneg (Y - 5)]
  interval_cases X <;> interval_cases Y <;> norm_num at h

/-- `n = 3`, `F = (1,1,1)`: exact completion exists (`3 = 1² + 2·1²`). -/
theorem exact_completion_3 :
    ∃ u w : ℤ × ℤ × ℤ,
      nrm u = 2 ∧ dot u w = 1 ∧ nrm w = 2 ∧ nrm (cross u w) = 3 := by
  have hdisc : (1 : ℤ) ^ 2 - 4 * 1 = -(3 : ℤ) := by norm_num
  have hXY : (1 : ℤ) ^ 2 + 2 * (1 : ℤ) ^ 2 = (3 : ℤ) := by norm_num
  exact completion_of_two_sq hdisc hXY

end A343099.GaussBasis

import Mathlib

/-!
Algebra certificate for the cube/Pell primitive-Pythagorean transfer.
This file proves identities only; it does not assert an r=4 witness.
-/

namespace CubePellTransfer

/-- Squaring the primitive parameters gives a Pythagorean identity. -/
theorem pythagorean_square_params (R S : ℤ) :
    (R ^ 4 - S ^ 4) ^ 2 + (2 * R ^ 2 * S ^ 2) ^ 2 =
      (R ^ 4 + S ^ 4) ^ 2 := by
  ring

/-- The same identity with the even leg already squared. -/
theorem pythagorean_squared_even_leg (R S : ℤ) :
    (R ^ 4 - S ^ 4) ^ 2 + 4 * R ^ 4 * S ^ 4 =
      (R ^ 4 + S ^ 4) ^ 2 := by
  ring

/-- The odd leg has coprime factors A and W once the primitive guards hold. -/
theorem odd_leg_factorization (R S : ℤ) :
    R ^ 4 - S ^ 4 = (R ^ 2 + S ^ 2) * (R ^ 2 - S ^ 2) := by
  ring

/-- The hypotenuse is a norm in the real quadratic ring Z[sqrt 2]. -/
theorem real_quadratic_norm_identity (R S : ℤ) :
    R ^ 4 + S ^ 4 = (R ^ 2 + S ^ 2) ^ 2 - 2 * (R * S) ^ 2 := by
  ring

/-- Consequences of 2R=n^3+m^3 and 2S=n^3-m^3. -/
theorem cube_parameter_identities (m n R S : ℤ)
    (hR : 2 * R = n ^ 3 + m ^ 3) (hS : 2 * S = n ^ 3 - m ^ 3) :
    R ^ 2 - S ^ 2 = (m * n) ^ 3 ∧
      2 * (R ^ 2 + S ^ 2) = m ^ 6 + n ^ 6 ∧
      8 * (R ^ 4 + S ^ 4) = m ^ 12 + 6 * m ^ 6 * n ^ 6 + n ^ 12 ∧
      4 * R * S = n ^ 6 - m ^ 6 := by
  have hn : n ^ 3 = R + S := by linarith
  have hm : m ^ 3 = R - S := by linarith
  refine ⟨?_, ?_, ?_, ?_⟩
  · calc
      R ^ 2 - S ^ 2 = (R + S) * (R - S) := by ring
      _ = n ^ 3 * m ^ 3 := by rw [← hn, ← hm]
      _ = (m * n) ^ 3 := by ring
  · calc
      2 * (R ^ 2 + S ^ 2) = (R - S) ^ 2 + (R + S) ^ 2 := by ring
      _ = m ^ 6 + n ^ 6 := by rw [← hm, ← hn]; ring
  · calc
      8 * (R ^ 4 + S ^ 4) =
          (R + S) ^ 4 + 6 * (R - S) ^ 2 * (R + S) ^ 2 + (R - S) ^ 4 := by ring
      _ = m ^ 12 + 6 * m ^ 6 * n ^ 6 + n ^ 12 := by
        rw [← hm, ← hn]
        ring
  · calc
      4 * R * S = (R + S) ^ 2 - (R - S) ^ 2 := by ring
      _ = n ^ 6 - m ^ 6 := by rw [← hn, ← hm]; ring

/-- The retained exact numerical control for m=1,n=3. -/
theorem control_one_three :
    (14 : ℤ) ^ 4 - 13 ^ 4 = 9855 ∧
      4 * 14 ^ 4 * 13 ^ 4 = 4388797504 ∧
      4388797504 = 2 ^ 6 * 7 ^ 4 * 13 ^ 4 ∧
      14 ^ 4 + 13 ^ 4 = 66977 ∧
      9855 ^ 2 + 4388797504 = 66977 ^ 2 := by
  norm_num

#print axioms pythagorean_squared_even_leg
#print axioms cube_parameter_identities
#print axioms control_one_three

end CubePellTransfer

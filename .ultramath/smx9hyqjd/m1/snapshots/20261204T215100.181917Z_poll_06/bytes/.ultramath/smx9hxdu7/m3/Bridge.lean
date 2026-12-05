import Mathlib

/-!
# Algebraic core of the coupled Jacobian/square-cover bridge

This file proves identities, not the unresolved arithmetic hypotheses (R).
It deliberately contains no `sorry`, `admit`, or new axioms.
-/

/-- Eliminated form of the coupled two-leg identity. -/
theorem coupled_identity_eliminated (f g : ℤ) :
    16 * f * g * (f + g)^2 + (g - f)^4 = (f^2 + 6*f*g + g^2)^2 := by
  ring

/-- Coupled identity with the exact square condition transported. -/
theorem coupled_identity (f g S : ℤ) (h : f + g = S^2) :
    16 * f * g * S^4 + (g - f)^4 = (f^2 + 6*f*g + g^2)^2 := by
  have hS : S^4 = (f + g)^2 := by rw [h]; ring
  rw [hS]
  exact coupled_identity_eliminated f g

/-- The descended point lies on the Jacobian model. -/
theorem jacobian_descent (A S T : ℤ) (h : S^4 - T^2 = 4*A) :
    (S*T)^2 = (S^2)^3 - 4*A*(S^2) := by
  linear_combination -S^2 * h

/-- The original homogeneous quartic, using `H=2*S^4-T^2`. -/
theorem quartic_transport (A S T H : ℤ)
    (hH : H = 2*S^4 - T^2) (hA : S^4 - T^2 = 4*A) :
    H^2 = A*(2*S)^4 + T^4 := by
  rw [hH]
  linear_combination 4*S^4*hA

/-- The H-square cover is precisely a second Pythagorean condition. -/
theorem square_cover_equation (S T F H : ℤ)
    (hH : H = 2*S^4 - T^2) (hF : H = F^2) :
    F^2 + T^2 = 2*S^4 := by
  rw [← hF, hH]
  ring

/-- The Gaussian/Pythagorean coordinate reparametrization. -/
theorem gaussian_coordinates (m n : ℤ) :
    n*(m+n) + m*(m-n) = m^2+n^2 ∧
    m*(m-n) - n*(m+n) = m^2-2*m*n-n^2 ∧
    (n*(m+n))^2 + 6*(n*(m+n))*(m*(m-n)) + (m*(m-n))^2
      = (m^2+2*m*n-n^2)^2 ∧
    (n*(m+n))*(m*(m-n)) = m*n*(m^2-n^2) := by
  refine ⟨by ring, by ring, by ring, by ring⟩

/-- Transported square-cover identity: both the second summand and sum are
fourth powers. -/
theorem square_cover_identity (m n S : ℤ) (h : m^2+n^2=S^2) :
    16*m*n*(m^2-n^2)*S^4 + (m^2-2*m*n-n^2)^4
      = (m^2+2*m*n-n^2)^4 := by
  have hS : S^4 = (m^2+n^2)^2 := by rw [h]; ring
  rw [hS]
  ring

/-- Same identity with the square sum eliminated. -/
theorem square_cover_identity_eliminated (m n : ℤ) :
    16*m*n*(m^2-n^2)*(m^2+n^2)^2 + (m^2-2*m*n-n^2)^4
      = (m^2+2*m*n-n^2)^4 := by
  ring

-- Kernel-checked concrete transport controls (not witnesses).
example : (10368 : ℤ) + 2401 = 12769 := by norm_num
example : (10368 : ℤ) = 2^7*3^4 := by norm_num
example : (2401 : ℤ) = 7^4 := by norm_num
example : (12769 : ℤ) = 113^2 := by norm_num
example : Nat.gcd 10368 2401 = 1 := by norm_num
example : (768 : ℤ) + 16 = 784 := by norm_num
example : Nat.gcd 768 16 = 16 := by norm_num

-- No occurrence of sorry/admit is hidden in a macro.
#print axioms coupled_identity
#print axioms jacobian_descent
#print axioms quartic_transport
#print axioms square_cover_identity

import Mathlib

/-!
Algebraic core of the sixth-Gaussian/Pell reparametrization.
This file deliberately proves the bridge identities, not the unresolved
4-fullness condition and not `Erdos939Sums 4`.  All variables are integers,
so no sign or absolute-value identity is silently assumed.
-/

namespace SixthGaussianPell

/-- The fully factored real and imaginary coordinates of `(u + iv)^6`
satisfy the sixth-power norm identity. -/
theorem gaussian_six_factored (u v : ℤ) :
    ((u^2 - v^2) * (u^2 - 4*u*v + v^2) * (u^2 + 4*u*v + v^2))^2 +
      (2*u*v * (3*u^2 - v^2) * (u^2 - 3*v^2))^2 =
        (u^2 + v^2)^6 := by
  ring

/-- Expanded form, independently identifying the real coordinate with the
three displayed factors. -/
theorem gaussian_six_expanded (u v : ℤ) :
    (u^6 - 15*u^4*v^2 + 15*u^2*v^4 - v^6)^2 +
      (6*u^5*v - 20*u^3*v^3 + 6*u*v^5)^2 =
        (u^2 + v^2)^6 := by
  ring

/-- On the locus `K=1`, the quartic factor `K` disappears from the real
coordinate without dropping the norm identity. -/
theorem pell_six (u v : ℤ)
    (hK : u^2 - 4*u*v + v^2 = 1) :
    ((u^2 - v^2) * (u^2 + 4*u*v + v^2))^2 +
      (2*u*v * (3*u^2 - v^2) * (u^2 - 3*v^2))^2 =
        (u^2 + v^2)^6 := by
  simpa [hK] using gaussian_six_factored u v

/-- Eliminating `K` is exact: `K+L=2Z`. -/
theorem L_eq_two_Z_sub_one (u v : ℤ)
    (hK : u^2 - 4*u*v + v^2 = 1) :
    u^2 + 4*u*v + v^2 = 2*(u^2 + v^2) - 1 := by
  nlinarith [hK]

/-- The substitution `u=r+2v` turns `K=1` into the Pell equation. -/
theorem K_eq_one_of_pell (r v : ℤ)
    (h : r^2 - 3*v^2 = 1) :
    (r + 2*v)^2 - 4*(r + 2*v)*v + v^2 = 1 := by
  nlinarith [h]

/-- Conversely, with `r=u-2v`, `K=1` is the Pell equation. -/
theorem pell_of_K_eq_one (u v : ℤ)
    (h : u^2 - 4*u*v + v^2 = 1) :
    (u - 2*v)^2 - 3*v^2 = 1 := by
  nlinarith [h]

/-- The forward recurrence for multiplication by `2+sqrt(3)`. -/
theorem pell_step (r v : ℤ)
    (h : r^2 - 3*v^2 = 1) :
    (2*r + 3*v)^2 - 3*(r + 2*v)^2 = 1 := by
  nlinarith [h]

/-- The original two-summand quartic identity used for transport. -/
theorem original_quartic (X Y : ℤ) :
    (X + Y)^4 = (X - Y)^4 + 8*X*Y*(X^2 + Y^2) := by
  ring

/-- Exact middle coefficient on the Pell branch.  The factor `Z^6` is
explicitly retained; dropping it breaks the quartic transport. -/
theorem transported_middle_pell (u v : ℤ) :
    8 * ((u^2 - v^2) * (u^2 + 4*u*v + v^2)) *
      (2*u*v * (3*u^2 - v^2) * (u^2 - 3*v^2)) * (u^2 + v^2)^6 =
    16*u*v * (u^2 - v^2) * (u^2 + 4*u*v + v^2) *
      (3*u^2 - v^2) * (u^2 - 3*v^2) * (u^2 + v^2)^6 := by
  ring

/-- The n=1 Pell control `(r,v,u)=(2,1,4)` has the displayed coordinates,
and its norm is `17^6`. -/
theorem control_n_one :
    (495:ℤ)^2 + 4888^2 = 17^6 := by
  norm_num

#print axioms gaussian_six_factored
#print axioms gaussian_six_expanded
#print axioms pell_six
#print axioms L_eq_two_Z_sub_one
#print axioms K_eq_one_of_pell
#print axioms pell_of_K_eq_one
#print axioms pell_step
#print axioms original_quartic
#print axioms transported_middle_pell
#print axioms control_n_one

end SixthGaussianPell

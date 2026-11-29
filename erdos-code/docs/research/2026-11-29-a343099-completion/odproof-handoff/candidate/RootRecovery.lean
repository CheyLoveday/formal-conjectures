import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

namespace A343099.H2RootRecovery

abbrev Vector := ℤ × ℤ
abbrev Form := ℤ × ℤ × ℤ

def determinant (v w : Vector) : ℤ := v.1 * w.2 - v.2 * w.1

def value (Q : Form) (v : Vector) : ℤ :=
  Q.1 * v.1^2 + Q.2.1 * v.1 * v.2 + Q.2.2 * v.2^2

def middle (Q : Form) (v w : Vector) : ℤ :=
  2 * Q.1 * v.1 * w.1 + Q.2.1 * (v.1 * w.2 + v.2 * w.1) +
    2 * Q.2.2 * v.2 * w.2

/-- Two second columns of oriented bases with the same first column differ by a shear. -/
theorem oriented_mates (v w z : Vector) (hw : determinant v w = 1)
    (hz : determinant v z = 1) :
    ∃ k : ℤ, z = (w.1 + k * v.1, w.2 + k * v.2) := by
  refine ⟨determinant z w, ?_⟩
  apply Prod.ext
  · change z.1 = w.1 + determinant z w * v.1
    unfold determinant at hw hz ⊢
    linear_combination w.1 * hz - z.1 * hw
  · change z.2 = w.2 + determinant z w * v.2
    unfold determinant at hw hz ⊢
    linear_combination w.2 * hz - z.2 * hw

/-- The root class is independent of the oriented second column. -/
theorem root_class_unique (Q : Form) (v w z : Vector) (n x y : ℤ)
    (hvalue : value Q v = n) (hw : determinant v w = 1) (hz : determinant v z = 1)
    (hx : middle Q v w = 2 * x + 1) (hy : middle Q v z = 2 * y + 1) : n ∣ y - x := by
  obtain ⟨k, hk⟩ := oriented_mates v w z hw hz
  have hmiddle : middle Q v z = middle Q v w + 2 * k * value Q v := by
    rw [hk]
    unfold middle value
    ring
  rw [hvalue, hx, hy] at hmiddle
  refine ⟨k, ?_⟩
  have doubled : 2 * (y - x - n * k) = 0 := by linear_combination hmiddle
  omega

theorem scaled_value (Q : Form) (v : Vector) (g : ℤ) :
    value Q (g * v.1, g * v.2) = g^2 * value Q v := by
  unfold value
  ring

theorem simultaneous_sign (Q : Form) (v w : Vector) :
    middle Q (-v.1, -v.2) (-w.1, -w.2) = middle Q v w := by
  unfold middle
  ring

#print axioms root_class_unique
#print axioms scaled_value
#print axioms simultaneous_sign

end A343099.H2RootRecovery

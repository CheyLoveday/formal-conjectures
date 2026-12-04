import Mathlib.Algebra.Field.ZMod
import Mathlib.Data.Nat.Squarefree
import Mathlib.Tactic.Polyrith

/-! A positive search probe and a control for retired tactic syntax. -/

example (p d : ℕ) (hd : p ∣ d) : (d : ZMod p) = 0 := by
  rw?
  exact hd

example (d : ℕ) (hsf : Squarefree d) :
    (∏ p ∈ d.primeFactors, p) = d := by exact?

example (p : ℕ) [Fact p.Prime] (u v : ZMod p) (hv : v ≠ 0)
    (hu : u * v = 0) : u = 0 := by
  apply?

example (x y : ℚ) (hxy : x*y+2*x = 1) (heq : x = y) : x*y = 1-2*y := by
  fail_if_success polyrith
  grobner

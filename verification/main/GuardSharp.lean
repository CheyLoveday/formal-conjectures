/-
  GuardSharp.lean -- the `3 < n` guard in `A343099.OneSidedGauss` is not removable.

  `OneSidedGauss : forall n, n % 8 = 3 -> 3 < n -> 24 * hPrim n <= r3prim n`.
  At n = 3 the inequality fails: hPrim 3 = 1 (the form x^2+xy+y^2) and
  r3prim 3 = 8 (+-1,+-1,+-1), so 24 > 8.  Everything below is decided by the kernel.
-/
import A343099.Structural

namespace GuardSharp

theorem hPrim_three : A343099.hPrim 3 = 1 := by decide

theorem r3prim_three : A343099.r3prim 3 = 8 := by decide

/-- The statement of `OneSidedGauss` without the guard `3 < n` is false. -/
theorem guard_is_necessary : ¬ (24 * A343099.hPrim 3 ≤ A343099.r3prim 3) := by decide

/-- Consequently the guarded statement is not implied by its guard-free form. -/
theorem no_guard_free_variant :
    ¬ ∀ n : ℕ, n % 8 = 3 → 24 * A343099.hPrim n ≤ A343099.r3prim n := by
  intro h
  exact guard_is_necessary (h 3 (by decide))

end GuardSharp

#print axioms GuardSharp.hPrim_three
#print axioms GuardSharp.r3prim_three
#print axioms GuardSharp.guard_is_necessary
#print axioms GuardSharp.no_guard_free_variant

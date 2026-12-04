import Mathlib

theorem mul_add_two (n : Nat) : n * (n + 2) = n * n + 2 * n := by
  rw [Nat.mul_add, Nat.mul_comm n 2]

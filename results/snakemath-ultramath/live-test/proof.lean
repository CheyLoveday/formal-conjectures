import Mathlib

theorem add_two_mul (n : Nat) : n + 2 * n = 3 * n := by
  calc
    n + 2 * n = 1 * n + 2 * n := by rw [Nat.one_mul]
    _ = (1 + 2) * n := (Nat.add_mul 1 2 n).symm
    _ = 3 * n := by norm_num

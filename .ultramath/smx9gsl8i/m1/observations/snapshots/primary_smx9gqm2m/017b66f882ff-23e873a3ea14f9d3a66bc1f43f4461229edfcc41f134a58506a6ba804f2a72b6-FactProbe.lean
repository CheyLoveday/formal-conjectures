import Mathlib
example (r : ℕ) : 6 * r.choose 3 = (Nat.factorial 3) * r.choose 3 := by norm_num [Nat.factorial]
example (r : ℕ) : 6 * r.choose 3 = 3 ! * r.choose 3 := by norm_num [Nat.factorial]

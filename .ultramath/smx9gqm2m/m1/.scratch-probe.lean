import Mathlib
#check Nat.descFactorial_eq_factorial_mul_choose
#check Nat.descFactorial
#check Nat.descFactorial_succ
#check Nat.descFactorial_succ_cons
#check Nat.descFactorial_two
#check Nat.choose_mul_succ_eq
#check Nat.succ_mul_choose_eq
#check Nat.choose_succ_right_eq
#check Nat.choose_succ_left
#check Odd
#check Nat.odd_iff_exists_bit1
#check Nat.odd_iff_exists_two_mul_add_one
#check Finset.card_erase_of_mem
#check Finset.sum_erase_add
#check Finset.sum_erase
#check Finset.sum_range_add
#check Finset.sum_range_succ
#check Finset.sum_range_add_sum_Ico
example (r : ℕ) : r.descFactorial 3 = r * (r - 1) * (r - 2) := by
  simp [Nat.descFactorial]
example (r : ℕ) : 6 * r.choose 3 = r * (r - 1) * (r - 2) := by
  rw [← Nat.descFactorial_eq_factorial_mul_choose]
  norm_num [Nat.descFactorial]
  ring

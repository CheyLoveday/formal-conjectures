import Mathlib

namespace Erdos398

/-- Writing an odd witness as `m = 2k + 1` normalizes the original
natural-number factorization to one with consecutive factors. -/
theorem normalized_factorization {n m k : ℕ} (hm : m = 2 * k + 1)
    (h : Nat.factorial n = (m - 1) * (m + 1)) :
    Nat.factorial n = 4 * (k * (k + 1)) := by
  subst m
  simp only [Nat.add_sub_cancel] at h
  calc
    Nat.factorial n = (2 * k) * (2 * k + 1 + 1) := h
    _ = 4 * (k * (k + 1)) := by ring

/-- The two displayed factors of the normalized right-hand side are exactly
`m-1` and `m+1`, respectively, for the same witness `k`. -/
theorem normalized_factor_parts {m k : ℕ} (hm : m = 2 * k + 1) :
    m - 1 = 2 * k ∧ m + 1 = 2 * (k + 1) := by
  subst m
  constructor
  · simp only [Nat.add_sub_cancel]
  · omega

end Erdos398

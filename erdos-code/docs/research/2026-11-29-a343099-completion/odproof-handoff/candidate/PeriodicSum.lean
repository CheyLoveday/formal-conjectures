import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Tactic.NormNum
import Lean.Elab.Tactic.Omega

namespace A343099.Consolidated.Character

open scoped BigOperators

private theorem finite_sum_bound (f : ℕ → ℤ) (n : ℕ) (hbound : ∀ k, |f k| ≤ 1) :
    |∑ k ∈ Finset.range n, f k| ≤ (n : ℤ) := by
  calc
    _ ≤ ∑ k ∈ Finset.range n, |f k| := Finset.abs_sum_le_sum_abs _ _
    _ ≤ ∑ _k ∈ Finset.range n, (1 : ℤ) := Finset.sum_le_sum (fun k _ => hbound k)
    _ = (n : ℤ) := by simp

/-- A bounded periodic coefficient with zero period sum has prefix error at most half a period. -/
theorem half_period_bound (f : ℕ → ℤ) {d : ℕ} (hd : 0 < d)
    (periodic : ∀ n, f (n+d) = f n)
    (zero : (∑ k ∈ Finset.range d, f k) = 0)
    (bounded : ∀ k, |f k| ≤ 1) (N : ℕ) :
    2 * |∑ k ∈ Finset.range N, f k| ≤ (d : ℤ) := by
  let S := fun n : ℕ => ∑ k ∈ Finset.range n, f k
  have hadd (n : ℕ) : S (d+n) = S n := by
    dsimp [S]
    rw [Finset.sum_range_add, zero, zero_add]
    exact Finset.sum_congr rfl (fun k _ => by simpa [Nat.add_comm] using periodic k)
  have extended (q r : ℕ) : S (d*q+r) = S r := by
    induction q with
    | zero => simp
    | succ q ih =>
        rw [show d*q.succ + r = d + (d*q + r) by
          simp only [Nat.mul_succ]
          omega, hadd, ih]
  have reduce : S N = S (N % d) := by
    nth_rw 1 [← Nat.mod_add_div N d]
    rw [Nat.add_comm]
    exact extended _ _
  let r := N % d
  have hr : r ≤ d := (Nat.mod_lt N hd).le
  have first : |S r| ≤ (r : ℤ) := finite_sum_bound f r bounded
  have tail : |∑ k ∈ Finset.range (d-r), f (r+k)| ≤ ((d-r : ℕ) : ℤ) :=
    finite_sum_bound (fun k => f (r+k)) _ (fun k => bounded _)
  have cancelled : S r + (∑ k ∈ Finset.range (d-r), f (r+k)) = 0 := by
    change (∑ k ∈ Finset.range r, f k) + (∑ k ∈ Finset.range (d-r), f (r+k)) = 0
    rw [← Finset.sum_range_add, Nat.add_sub_of_le hr]
    exact zero
  have cancelled' : (∑ k ∈ Finset.range (d-r), f (r+k)) = -S r := by omega
  rw [cancelled', abs_neg, Nat.cast_sub hr] at tail
  change 2 * |S N| ≤ (d : ℤ)
  rw [reduce]
  change 2 * |S r| ≤ (d : ℤ)
  omega

#print axioms half_period_bound

end A343099.Consolidated.Character

import Mathlib

namespace Erdos939Split

/-- Zero-based split weights. Here `C` is the whole `j=3` coefficient. -/
def weight (t C i : ℕ) : ℕ :=
  if i + 1 < t then i + 1 else C - t * (t - 1) / 2

lemma last_lower_bound {t C : ℕ} (ht : 0 < t) (hC : t * t < C) :
    t < C - t * (t - 1) / 2 := by
  apply Nat.lt_sub_of_add_lt
  have hdiv : t * (t - 1) / 2 ≤ t * (t - 1) := Nat.div_le_self _ _
  have hid : t * (t - 1) + t = t * t := by
    cases t with
    | zero => omega
    | succ t => simp [Nat.succ_sub_one, Nat.mul_sub]; ring
  have hh : t * (t - 1) / 2 + t ≤ t * t := by omega
  have he : t * (t - 1) / 2 + t = t + t * (t - 1) / 2 := Nat.add_comm _ _
  omega

lemma weight_pos {t C i : ℕ} (ht : 0 < t) (hC : t * t < C) (hi : i < t) :
    0 < weight t C i := by
  by_cases hie : i + 1 < t
  · simp [weight, hie]
  · have hil : i + 1 = t := by omega
    have hl := last_lower_bound ht hC
    simp [weight, hie]
    omega

lemma weight_injOn {t C : ℕ} (ht : 0 < t) (hC : t * t < C) :
    Set.InjOn (weight t C) (Finset.range t) := by
  intro i hi j hj hij
  simp only [Finset.coe_range, Set.mem_setOf_eq] at hi hj
  by_cases hie : i + 1 < t <;> by_cases hje : j + 1 < t
  · simpa [weight, hie, hje] using hij
  · have hjl : j + 1 = t := by omega
    have hl := last_lower_bound ht hC
    simp [weight, hie, hje] at hij
    omega
  · have hil : i + 1 = t := by omega
    have hl := last_lower_bound ht hC
    simp [weight, hie, hje] at hij
    omega
  · have hil : i + 1 = t := by omega
    have hjl : j + 1 = t := by omega
    omega

lemma sum_early_weights (t : ℕ) :
    (∑ i ∈ Finset.range (t - 1), (i + 1)) = t * (t - 1) / 2 := by
  cases t with
  | zero => simp
  | succ t =>
      rw [Nat.succ_sub_one, show t + 1 = (t - 1) + 1 + 1 by omega,
        Finset.sum_range_succ', Finset.sum_range_id]
      simp

lemma sum_weight {t C : ℕ} (ht : 0 < t) (hC : t * t < C) :
    (∑ i ∈ Finset.range t, weight t C i) = C := by
  have hlast := last_lower_bound ht hC
  rw [show t = (t - 1) + 1 by omega, Finset.sum_range_succ]
  have hfirst : (∑ i ∈ Finset.range (t - 1), weight t C i) =
      ∑ i ∈ Finset.range (t - 1), (i + 1) := by
    apply Finset.sum_congr rfl
    intro i hi
    have hit : i < t - 1 := Finset.mem_range.mp hi
    simp [weight, show i + 1 < t by omega]
  rw [hfirst, sum_early_weights]
  have hnot : ¬ t - 1 + 1 < t := by omega
  simp [weight, hnot]
  omega

lemma weight_le_C {t C i : ℕ} (ht : 0 < t) (hC : t * t < C) (hi : i < t) :
    weight t C i ≤ C := by
  by_cases hie : i + 1 < t
  · simp [weight, hie]
    have htC : t < C := by nlinarith [Nat.mul_pos ht ht]
    omega
  · simp [weight, hie]

lemma weight_dvd_C {t C i : ℕ} (ht : 0 < t) (hC : t * t < C)
    (hdiv : t * (t - 1) / 2 ∣ C) (hi : i < t) : weight t C i ∣ C := by
  by_cases hie : i + 1 < t
  · simp [weight, hie]
    have hiC : i + 1 ≤ C := by
      have := weight_le_C (t := t) (C := C) (i := i) ht hC hi
      simpa [weight, hie] using this
    -- This branch is not mathematically guaranteed merely by the displayed assumptions.
    sorry
  · sorry

end Erdos939Split

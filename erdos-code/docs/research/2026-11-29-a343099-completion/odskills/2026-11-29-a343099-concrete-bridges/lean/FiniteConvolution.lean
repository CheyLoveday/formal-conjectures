import Mathlib.Algebra.Order.Floor.Semiring
import Mathlib.Analysis.Real.Sqrt
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.NumberTheory.Divisors
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Tactic.Ring

namespace A343099.FiniteConvolution

open scoped BigOperators

def coeff (f : ℕ → ℤ) (n : ℕ) : ℤ :=
  ∑ m ∈ n.divisors, f m

def partialCoeff (f : ℕ → ℤ) (N : ℕ) : ℤ :=
  ∑ n ∈ Finset.Icc 1 N, coeff f n

def etaCoeff (n : ℕ) : ℤ := if n = 0 then 0 else if n % 2 = 0 then -1 else 1

def altCoeff (f : ℕ → ℤ) (n : ℕ) : ℤ :=
  ∑ m ∈ n.divisors, f m * etaCoeff (n / m)

def partialAlt (f : ℕ → ℤ) (N : ℕ) : ℤ :=
  ∑ n ∈ Finset.Icc 1 N, altCoeff f n

private theorem etaCoeff_eq (n : ℕ) (hn : n ≠ 0) :
    etaCoeff n = 1 - 2 * (if n % 2 = 0 then 1 else 0) := by
  simp only [etaCoeff, hn, ite_false]
  split_ifs <;> decide

private theorem divisors_half (n : ℕ) (hn : n ≠ 0) :
    n.divisors.filter (fun m => (n / m) % 2 = 0) =
      if n % 2 = 0 then (n / 2).divisors else ∅ := by
  ext m
  have forward (hm : m ∈ n.divisors) (he : (n / m) % 2 = 0) :
      n % 2 = 0 ∧ m ∈ (n / 2).divisors := by
    have heq : n = m * (n / m) := (Nat.mul_div_cancel' (Nat.dvd_of_mem_divisors hm)).symm
    have heq' : n = 2 * (m * ((n / m) / 2)) := by
      calc
        n = m * (n / m) := heq
        _ = m * (2 * ((n / m) / 2)) := by congr 1; omega
        _ = _ := by ring
    have hh : n / 2 = m * ((n / m) / 2) := by omega
    exact ⟨by omega, Nat.mem_divisors.mpr ⟨⟨_, hh⟩, by omega⟩⟩
  by_cases h : n % 2 = 0
  · simp only [h, ite_true, Finset.mem_filter]
    constructor
    · exact fun ⟨hm, he⟩ => (forward hm he).2
    · intro hm
      obtain ⟨⟨k, hk⟩, _⟩ := Nat.mem_divisors.mp hm
      have hn' : n = m * (2 * k) := by
        calc
          n = 2 * (n / 2) := by omega
          _ = _ := by rw [hk]; ring
      have hm0 : 0 < m := by
        by_contra! hm
        have : m = 0 := by omega
        simp [this] at hn'
        exact hn hn'
      exact ⟨Nat.mem_divisors.mpr ⟨⟨_, hn'⟩, hn⟩, by
        rw [hn', Nat.mul_div_cancel_left _ hm0]
        omega⟩
  · simp only [h, ite_false, Finset.mem_filter]
    constructor
    · intro ⟨hm, he⟩
      exact False.elim (h (forward hm he).1)
    · intro hm
      exact False.elim (Finset.notMem_empty m hm)

theorem altCoeff_eq (f : ℕ → ℤ) (n : ℕ) (hn : n ≠ 0) :
    altCoeff f n = coeff f n - 2 * (if n % 2 = 0 then coeff f (n / 2) else 0) := by
  have he :
      (∑ m ∈ n.divisors, if (n / m) % 2 = 0 then f m else 0) =
        if n % 2 = 0 then coeff f (n / 2) else 0 := by
    rw [← Finset.sum_filter, divisors_half n hn]
    split_ifs <;> simp [coeff]
  unfold altCoeff
  calc
    _ = ∑ m ∈ n.divisors,
        (f m - 2 * (if (n / m) % 2 = 0 then f m else 0)) := by
      apply Finset.sum_congr rfl
      intro m hm
      have hquot : n / m ≠ 0 := by
        have hp := Nat.mul_div_cancel' (Nat.dvd_of_mem_divisors hm)
        intro hz
        apply hn
        simpa [hz] using hp.symm
      rw [etaCoeff_eq _ hquot]
      split_ifs <;> ring
    _ = _ := by
      rw [Finset.sum_sub_distrib, ← Finset.mul_sum, he]
      rfl

theorem partialAlt_eq (f : ℕ → ℤ) (N : ℕ) :
    partialAlt f N = partialCoeff f N - 2 * partialCoeff f (N / 2) := by
  have he :
      (∑ n ∈ Finset.Icc 1 N, if n % 2 = 0 then coeff f (n / 2) else 0) =
        ∑ k ∈ Finset.Icc 1 (N / 2), coeff f k := by
    rw [← Finset.sum_filter]
    apply Finset.sum_bij (fun n _ => n / 2)
    · intro n hn
      rw [Finset.mem_filter, Finset.mem_Icc] at hn
      exact Finset.mem_Icc.mpr ⟨by omega, by omega⟩
    · intro n hn m hm heq
      rw [Finset.mem_filter] at hn hm
      omega
    · intro k hk
      rw [Finset.mem_Icc] at hk
      refine ⟨2 * k, Finset.mem_filter.mpr ⟨Finset.mem_Icc.mpr ⟨by omega, by omega⟩,
        by omega⟩, by omega⟩
    · intros
      rfl
  unfold partialAlt partialCoeff
  calc
    _ = ∑ n ∈ Finset.Icc 1 N,
        (coeff f n - 2 * (if n % 2 = 0 then coeff f (n / 2) else 0)) := by
      apply Finset.sum_congr rfl
      intro n hn
      exact altCoeff_eq f n (by have := (Finset.mem_Icc.mp hn).1; omega)
    _ = _ := by rw [Finset.sum_sub_distrib, ← Finset.mul_sum, he]

theorem partialAlt_real_eq (f : ℕ → ℤ) (x : ℝ) :
    partialAlt f ⌊x⌋₊ = partialCoeff f ⌊x⌋₊ - 2 * partialCoeff f ⌊x / 2⌋₊ := by
  rw [partialAlt_eq]
  have h := Nat.mul_cast_floor_div_cancel (n := 2) (by decide) (x / 2)
  have he : (x / 2) * (↑(2 : ℕ) : ℝ) = x := by
    norm_num
  rw [he] at h
  rw [h]

#print axioms partialAlt_real_eq
#print axioms altCoeff_eq
#print axioms partialAlt_eq

end A343099.FiniteConvolution

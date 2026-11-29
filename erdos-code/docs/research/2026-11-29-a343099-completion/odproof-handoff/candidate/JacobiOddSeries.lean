import JacobiAbel
import Mathlib

namespace A343099.JacobiOddSeries

open Filter Finset ZMod
open scoped Topology
open JacobiCharacter (chi chi_mul)

/-- Coefficients of the donor's character, including the omitted prime 2. -/
def oddCoefficient (d n : ℕ) : ℤ :=
  if n % 2 = 1 then jacobiSym (-(d : ℤ)) n else 0

theorem coefficient_eq (d n : ℕ) (hd : d % 8 = 3) :
    oddCoefficient d n = if n % 2 = 1 then chi d n else 0 := by
  by_cases hn : n % 2 = 1
  · have hd4 : d % 4 = 3 := by omega
    have hn' : Odd n := Nat.odd_iff.mpr hn
    rw [oddCoefficient, if_pos hn, if_pos hn, chi, jacobiSym.neg _ hn']
    rcases Nat.odd_mod_four_iff.mp hn with h1 | h3
    · rw [χ₄_nat_one_mod_four h1, one_mul]
      exact jacobiSym.quadratic_reciprocity_one_mod_four' (Nat.odd_iff.mpr (by omega)) h1
    · rw [χ₄_nat_three_mod_four h3, neg_one_mul,
        jacobiSym.quadratic_reciprocity_three_mod_four hd4 h3, neg_neg]
  · simp [oddCoefficient, hn]

theorem chi_two (d : ℕ) (hd : d % 8 = 3) : chi d 2 = -1 := by
  have hodd : Odd d := Nat.odd_iff.mpr (by omega)
  change jacobiSym 2 d = -1
  rw [jacobiSym.at_two hodd, χ₈_nat_mod_eight, hd] <;> decide

private noncomputable def weighted (d : ℕ) (s : ℝ) (n : ℕ) : ℝ :=
  (chi d n : ℝ) * (n : ℝ) ^ (-s)

private theorem even_weighted (d : ℕ) (hd : d % 8 = 3) (s : ℝ) (n : ℕ) :
    weighted d s (2 * n) = -((2 : ℝ) ^ (-s)) * weighted d s n := by
  unfold weighted
  rw [chi_mul, chi_two d hd]
  push_cast
  rw [Real.mul_rpow (by norm_num) (by positivity)]
  ring

theorem odd_sum_at_even (d N : ℕ) (hd : d % 8 = 3) (s : ℝ) :
    (∑ n ∈ Icc 1 (2 * N), (oddCoefficient d n : ℝ) * (n : ℝ) ^ (-s)) =
      (∑ n ∈ Icc 1 (2 * N), weighted d s n) +
        (2 : ℝ) ^ (-s) * (∑ n ∈ Icc 1 N, weighted d s n) := by
  have heven : (∑ n ∈ (Icc 1 (2 * N)).filter (fun n => n % 2 = 0), weighted d s n) =
      ∑ n ∈ Icc 1 N, weighted d s (2 * n) := by
    symm
    apply Finset.sum_bij (fun n _ => 2 * n)
    · intro n hn
      simp only [mem_filter, mem_Icc] at hn ⊢
      omega
    · intro a _ b _ hab
      omega
    · intro n hn
      simp only [mem_filter, mem_Icc] at hn
      exact ⟨n / 2, mem_Icc.mpr ⟨by omega, by omega⟩, by omega⟩
    · intros
      rfl
  have hsplit :
      (∑ n ∈ Icc 1 (2 * N), (oddCoefficient d n : ℝ) * (n : ℝ) ^ (-s)) +
        (∑ n ∈ (Icc 1 (2 * N)).filter (fun n => n % 2 = 0), weighted d s n) =
      ∑ n ∈ Icc 1 (2 * N), weighted d s n := by
    rw [Finset.sum_filter, ← Finset.sum_add_distrib]
    apply Finset.sum_congr rfl
    intro n _
    rw [coefficient_eq d n hd]
    have parity : n % 2 = 0 ∨ n % 2 = 1 := by omega
    rcases parity with h | h <;> simp [weighted, h]
  simp only [even_weighted d hd, ← Finset.mul_sum] at heven
  linarith only [hsplit, heven]

/-- Identifying the donor's ordered value transfers its nonnegativity to the
real value for our character. The factor at 2 is positive for every real s. -/
theorem nonneg_of_odd_ordered_value {d : ℕ} (hd : d % 8 = 3) {s v : ℝ}
    (hs : 0 < s) (hv : 0 ≤ v)
    (hlimit : Tendsto (fun N : ℕ => ∑ n ∈ Icc 1 N,
      (oddCoefficient d n : ℝ) * (n : ℝ) ^ (-s)) atTop (𝓝 v)) :
    0 ≤ JacobiAbel.Lreal d s := by
  have hsubseq : Tendsto (fun N : ℕ => 2 * N) atTop atTop := by
    apply tendsto_atTop.2
    intro b
    filter_upwards [eventually_ge_atTop b] with N hN
    omega
  have hfull := JacobiAbel.ordered_limit d hd hs
  change Tendsto (fun N : ℕ => ∑ n ∈ Icc 1 N, weighted d s n)
    atTop (𝓝 (JacobiAbel.Lreal d s)) at hfull
  have hsum := (hfull.comp hsubseq).add ((tendsto_const_nhds (x := (2 : ℝ) ^ (-s))).mul hfull)
  have htarget : Tendsto (fun N : ℕ => ∑ n ∈ Icc 1 (2 * N),
      (oddCoefficient d n : ℝ) * (n : ℝ) ^ (-s)) atTop
      (𝓝 (JacobiAbel.Lreal d s + (2 : ℝ) ^ (-s) * JacobiAbel.Lreal d s)) := by
    simpa only [Function.comp_def, odd_sum_at_even d _ hd s] using hsum
  have hfactor : v = (1 + (2 : ℝ) ^ (-s)) * JacobiAbel.Lreal d s := by
    rw [add_mul, one_mul]
    exact tendsto_nhds_unique (hlimit.comp hsubseq) htarget
  rw [hfactor] at hv
  exact nonneg_of_mul_nonneg_right hv (by positivity)

end A343099.JacobiOddSeries

import Package

open scoped BigOperators
open Finset
open Nat

namespace Erdos939

def Erdos939Sums (r : ℕ) :=
    {S : Finset ℕ | S.card = r - 2 ∧ S.Coprime ∧ r.Full (∑ s ∈ S, s) ∧
      ∀ s ∈ S, 0 < s ∧ r.Full s}

lemma coeff_le_two_pow_succ (r j : ℕ) : 2 * r.choose j ≤ 2 ^ (r + 1) := by
  calc
    2 * r.choose j ≤ 2 * 2 ^ r := Nat.mul_le_mul_left 2 (Nat.choose_le_two_pow r j)
    _ = 2 ^ (r + 1) := by rw [pow_succ]; ring

lemma split_le_two_pow_succ {r t i : ℕ} (hr : 6 ≤ r) (ht : t = r / 2 - 2) (hi : i < t) :
    splitCoeff r t i ≤ 2 ^ (r + 1) :=
  (splitCoeff_le hr ht hi).trans (coeff_le_two_pow_succ r 3)

theorem main : ∀ r ≥ 6, (Erdos939Sums r).Nonempty := by
  intro r hr
  let t : ℕ := r / 2 - 2
  let N : ℕ := 2 ^ (r + 1)
  let B : ℕ := N.factorial
  have ht : t = r / 2 - 2 := rfl
  have hN2 : 2 ≤ N := by
    dsimp [N]
    rw [pow_succ]
    have hp : 0 < 2 ^ r := pow_pos (by decide) r
    omega
  have hNB : N ≤ B := by
    dsimp [B]
    exact Nat.self_le_factorial N
  have hB : 1 < B := by omega
  have hUB : ∀ j, j ≤ r → 2 * r.choose j ∣ B := by
    intro j hj
    exact Nat.dvd_factorial (choose_coeff_pos hj) (coeff_le_two_pow_succ r j)
  have hVB : ∀ i, i < t → splitCoeff r t i ∣ B := by
    intro i hi
    exact Nat.dvd_factorial (splitCoeff_pos hr ht hi) (split_le_two_pow_succ hr ht hi)
  obtain ⟨q, hBq0, hq⟩ := Nat.exists_infinite_primes (B + 1)
  have hBq : B < q := by omega
  have hUq : ∀ j, j ≤ r → 2 * r.choose j < q := by
    intro j hj
    have hle := Nat.le_of_dvd (by omega : 0 < B) (hUB j hj)
    omega
  have hVq : ∀ i, i < t → splitCoeff r t i < q := by
    intro i hi
    have hle := Nat.le_of_dvd (by omega : 0 < B) (hVB i hi)
    omega
  refine ⟨constructSet r t q B, ?_⟩
  change (constructSet r t q B).card = r - 2 ∧ (constructSet r t q B).Coprime ∧
    r.Full (∑ s ∈ constructSet r t q B, s) ∧
      ∀ s ∈ constructSet r t q B, 0 < s ∧ r.Full s
  exact ⟨constructSet_card hr ht hq hB hBq hUq hVq,
    constructSet_coprime hr ht hq hB hBq hUB,
    constructSet_full_sum hr ht hq hB hBq hUq hVq,
    constructSet_pos_full hr ht hq hB hBq hUq hVq hUB hVB⟩

example : (Erdos939Sums 6).Nonempty := main 6 (by decide)
example : (Erdos939Sums 7).Nonempty := main 7 (by decide)
example : (Erdos939Sums 8).Nonempty := main 8 (by decide)
example : ({16, 16} : Finset ℕ).card = 1 := by decide

#print axioms main
end Erdos939

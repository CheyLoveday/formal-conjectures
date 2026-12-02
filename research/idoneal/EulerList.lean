import Idoneal.ComputeCore
import Idoneal.Converse

/-!
# Euler's 65 idoneal numbers

This file uses the definitions and the proved checker in
`LW56e2/Idoneal-Completeness` at commit `1d34517d`.
-/

namespace EulerList

open Idoneal

/-- Euler's list contains 65 distinct natural numbers and has greatest element 1848. -/
theorem list_card_and_greatest :
    knownIdonealNumbers.card = 65 ∧ IsGreatest (knownIdonealNumbers : Set ℕ) 1848 := by
  have upper : ∀ n ∈ knownIdonealNumbers, n ≤ 1848 := by decide +kernel
  refine ⟨by decide +kernel, ⟨by decide +kernel, ?_⟩⟩
  intro n hn
  exact upper n hn

private theorem check_euler_range : rng 8 0 10001 = true := by decide +kernel

/-- On the interval Euler examined, list membership is equivalent to idoneality. -/
theorem classification_through_10000 (n : ℕ) (hn : n ≤ 10000) :
    IsIdoneal n ↔ n ∈ knownIdonealNumbers := by
  refine ⟨fun hid => ?_, isIdoneal_of_mem_known⟩
  by_contra hmissing
  have verified := rng_sound check_euler_range n (Nat.zero_le n) (by omega)
  exact hid.2 (checkOne_sound verified hid.1 hmissing)

/-- Completeness is equivalent to finding a strictly ordered positive triple above 1848. -/
theorem completeness_iff_triples_above_1848 :
    (∀ n : ℕ, IsIdoneal n → n ∈ knownIdonealNumbers) ↔
      ∀ n : ℕ, 1848 < n → HasTriple n := by
  constructor
  · intro complete n hn
    by_contra hno
    have hmem := complete n ⟨by omega, hno⟩
    exact (Nat.not_lt_of_ge (list_card_and_greatest.2.2 hmem)) hn
  · intro triples n hid
    by_cases hsmall : n ≤ 1848
    · exact (classification_through_10000 n (by omega)).mp hid
    · exact (hid.2 (triples n (by omega))).elim

/-- The catalogue's one-way completeness theorem suffices for the count and the maximum. -/
theorem count_and_greatest_of_completeness
    (complete : ∀ n : ℕ, IsIdoneal n → n ∈ knownIdonealNumbers) :
    {n : ℕ | IsIdoneal n}.ncard = 65 ∧ IsGreatest {n : ℕ | IsIdoneal n} 1848 := by
  have hset : {n : ℕ | IsIdoneal n} = (knownIdonealNumbers : Set ℕ) := by
    ext n
    exact ⟨complete n, isIdoneal_of_mem_known⟩
  rw [hset, Set.ncard_coe_finset]
  exact list_card_and_greatest

end EulerList

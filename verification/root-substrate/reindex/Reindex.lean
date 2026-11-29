import Mathlib.Algebra.BigOperators.Group.Finset.Sigma
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Finset.Prod
import Mathlib.NumberTheory.Divisors
import Mathlib.Tactic

/-!
# Reindexing the native root count as a square-divisor sum

`A343099.RootDensity.roots d X` (odproof-handoff/candidate/RootDensity.lean) is the
set of triples `(g, m, r)` with `1 ≤ g, m ≤ X`, `r < X`, `g^2 * m ≤ X`, `r < m` and
`m ∣ r^2 + r + (d+1)/4`.  Here we show that its cardinality is the square-divisor sum

  `∑ n ∈ Icc 1 X, ∑ g ∈ n.divisors, if g^2 ∣ n then ρ(n/g^2) else 0`,

where `ρ m = #{r < m // m ∣ r^2 + r + (d+1)/4}`.
-/

namespace A343099.Reindex

open scoped BigOperators

/-- Verbatim copy of the private definition in `A343099.RootDensity`. -/
def polynomial (d r : ℕ) : ℕ := r ^ 2 + r + (d + 1) / 4

/-- Verbatim copy of the native `A343099.RootDensity.roots`
(`RootData := ℕ × ℕ × ℕ`, entries are scale, primitive norm, residue). -/
def roots (d X : ℕ) : Finset (ℕ × ℕ × ℕ) :=
  ((Finset.Icc 1 X) ×ˢ (Finset.Icc 1 X ×ˢ Finset.range X)).filter
    (fun t => t.1 ^ 2 * t.2.1 ≤ X ∧ t.2.2 < t.2.1 ∧ t.2.1 ∣ polynomial d t.2.2)

/-- The number of residue classes `r < m` with `m ∣ r^2 + r + (d+1)/4`. -/
def rho (d m : ℕ) : ℕ := ((Finset.range m).filter (fun r => m ∣ polynomial d r)).card

/-- `∑_{g^2 ∣ n} ρ(n / g^2)`, the square-divisor transform of `ρ`. -/
def sqDivSum (ρ : ℕ → ℕ) (n : ℕ) : ℕ :=
  ∑ g ∈ n.divisors, if g ^ 2 ∣ n then ρ (n / g ^ 2) else 0

lemma filter_range_eq_rho (d X m : ℕ) (hm : m ≤ X) :
    ((Finset.range X).filter (fun r => r < m ∧ m ∣ polynomial d r)).card = rho d m := by
  unfold rho
  congr 1
  ext r
  simp only [Finset.mem_filter, Finset.mem_range]
  constructor
  · rintro ⟨-, hr, hd⟩
    exact ⟨hr, hd⟩
  · rintro ⟨hr, hd⟩
    exact ⟨by omega, hr, hd⟩

/-- Step A: expand the cardinality of the filtered product. -/
lemma stepA (d X : ℕ) :
    (roots d X).card
      = ∑ a ∈ Finset.Icc 1 X, ∑ b ∈ (Finset.Icc 1 X ×ˢ Finset.range X),
          (if a ^ 2 * b.1 ≤ X ∧ b.2 < b.1 ∧ b.1 ∣ polynomial d b.2 then (1 : ℕ) else 0) := by
  unfold roots
  rw [Finset.card_filter, Finset.sum_product]

/-- Step B: the inner sum over the residue box is `ρ` of the norm. -/
lemma stepB (d X a : ℕ) (ha : a ∈ Finset.Icc 1 X) :
    (∑ b ∈ (Finset.Icc 1 X ×ˢ Finset.range X),
        (if a ^ 2 * b.1 ≤ X ∧ b.2 < b.1 ∧ b.1 ∣ polynomial d b.2 then (1 : ℕ) else 0))
      = ∑ m ∈ Finset.Icc 1 X, (if a ^ 2 * m ≤ X then rho d m else 0) := by
  rw [Finset.sum_product]
  apply Finset.sum_congr rfl
  intro m hm
  have hmle : m ≤ X := (Finset.mem_Icc.mp hm).2
  by_cases h : a ^ 2 * m ≤ X
  · rw [if_pos h]
    simp only [h, true_and]
    rw [← Finset.card_filter]
    exact filter_range_eq_rho d X m hmle
  · rw [if_neg h]
    exact Finset.sum_eq_zero (fun r _ => by simp [h])

/-- Step C: the constraint `a^2 * m ≤ X` is `m ≤ X / a^2`. -/
lemma stepC (d X : ℕ) :
    (∑ a ∈ Finset.Icc 1 X, ∑ m ∈ Finset.Icc 1 X,
        (if a ^ 2 * m ≤ X then rho d m else 0))
      = ∑ a ∈ Finset.Icc 1 X, ∑ m ∈ Finset.Icc 1 (X / a ^ 2), rho d m := by
  apply Finset.sum_congr rfl
  intro a ha
  have ha1 : 1 ≤ a := (Finset.mem_Icc.mp ha).1
  have ha2 : 0 < a ^ 2 := pow_pos (by omega) 2
  rw [← Finset.sum_filter]
  congr 1
  ext m
  simp only [Finset.mem_filter, Finset.mem_Icc]
  have key : a ^ 2 * m ≤ X ↔ m ≤ X / a ^ 2 := by
    rw [Nat.le_div_iff_mul_le ha2, Nat.mul_comm]
  constructor
  · rintro ⟨⟨h1, _⟩, h2⟩
    exact ⟨h1, key.mp h2⟩
  · rintro ⟨h1, h2⟩
    exact ⟨⟨h1, le_trans h2 (Nat.div_le_self X (a ^ 2))⟩, key.mpr h2⟩

/-- For `n ≥ 1`, the fibre of `(a, m) ↦ a^2 * m` over `n` is the set of square
divisors of `n`. -/
lemma fiber_eq (rho : ℕ → ℕ) {X n : ℕ} (hn : n ∈ Finset.Icc 1 X) :
    (∑ x ∈ ((Finset.Icc 1 X).sigma (fun a => Finset.Icc 1 (X / a ^ 2))).filter
        (fun x => x.1 ^ 2 * x.2 = n), rho x.2)
      = sqDivSum rho n := by
  classical
  have hn1 : 1 ≤ n := (Finset.mem_Icc.mp hn).1
  have hnX : n ≤ X := (Finset.mem_Icc.mp hn).2
  have hset : (Finset.Icc 1 X).filter (fun a => a ^ 2 ∣ n)
      = n.divisors.filter (fun a => a ^ 2 ∣ n) := by
    ext a
    by_cases h2 : a ^ 2 ∣ n
    · simp only [Finset.mem_filter, h2, and_true, Finset.mem_Icc, Nat.mem_divisors]
      obtain ⟨c, hc⟩ := h2
      constructor
      · rintro ⟨-, -⟩
        exact ⟨⟨a * c, by rw [hc]; ring⟩, by omega⟩
      · rintro ⟨hdvd, -⟩
        have hpos : 0 < a := Nat.pos_of_dvd_of_pos hdvd (by omega)
        have hle : a ≤ n := Nat.le_of_dvd (by omega) hdvd
        exact ⟨hpos, by omega⟩
    · simp [Finset.mem_filter, h2]
  have hinner : ∀ a ∈ Finset.Icc 1 X,
      (∑ m ∈ Finset.Icc 1 (X / a ^ 2), (if a ^ 2 * m = n then rho m else 0))
        = (if a ^ 2 ∣ n then rho (n / a ^ 2) else 0) := by
    intro a ha
    obtain ⟨ha1, haX⟩ := Finset.mem_Icc.mp ha
    have hpos : 0 < a ^ 2 := pow_pos (by omega) 2
    by_cases hdvd : a ^ 2 ∣ n
    · rw [if_pos hdvd]
      have hmem : n / a ^ 2 ∈ Finset.Icc 1 (X / a ^ 2) := by
        refine Finset.mem_Icc.mpr ⟨(Nat.one_le_div_iff hpos).mpr (Nat.le_of_dvd (by omega) hdvd), ?_⟩
        rw [Nat.le_div_iff_mul_le hpos, Nat.div_mul_cancel hdvd]
        exact hnX
      have hiff : ∀ m, a ^ 2 * m = n ↔ m = n / a ^ 2 := by
        intro m
        constructor
        · intro h
          rw [← h]
          exact (Nat.mul_div_right m hpos).symm
        · intro h
          rw [h]
          exact Nat.mul_div_cancel' hdvd
      calc (∑ m ∈ Finset.Icc 1 (X / a ^ 2), (if a ^ 2 * m = n then rho m else 0))
          = ∑ m ∈ Finset.Icc 1 (X / a ^ 2), (if m = n / a ^ 2 then rho m else 0) := by
            apply Finset.sum_congr rfl
            intro m _
            by_cases hm : a ^ 2 * m = n
            · rw [if_pos hm, if_pos ((hiff m).mp hm)]
            · rw [if_neg hm, if_neg (fun h => hm ((hiff m).mpr h))]
        _ = (if n / a ^ 2 ∈ Finset.Icc 1 (X / a ^ 2) then rho (n / a ^ 2) else 0) :=
            Finset.sum_ite_eq' _ _ _
        _ = rho (n / a ^ 2) := by rw [if_pos hmem]
    · rw [if_neg hdvd]
      apply Finset.sum_eq_zero
      intro m _
      rw [if_neg]
      intro hcon
      exact hdvd ⟨m, hcon.symm⟩
  rw [Finset.sum_filter]
  rw [show (∑ x ∈ (Finset.Icc 1 X).sigma (fun a => Finset.Icc 1 (X / a ^ 2)),
        (if x.1 ^ 2 * x.2 = n then rho x.2 else 0))
      = ∑ a ∈ Finset.Icc 1 X, ∑ m ∈ Finset.Icc 1 (X / a ^ 2),
          (if a ^ 2 * m = n then rho m else 0) from
    (Finset.sum_sigma' (Finset.Icc 1 X) (fun a => Finset.Icc 1 (X / a ^ 2))
      (fun a m => if a ^ 2 * m = n then rho m else 0)).symm]
  rw [Finset.sum_congr rfl hinner, ← Finset.sum_filter, hset, Finset.sum_filter, sqDivSum]

/-- Step D: regroup the double sum over `(a, m)` by the product `n = a^2 * m`. -/
lemma stepD (rho : ℕ → ℕ) {X : ℕ} (hX : 0 < X) :
    (∑ a ∈ Finset.Icc 1 X, ∑ m ∈ Finset.Icc 1 (X / a ^ 2), rho m)
      = ∑ n ∈ Finset.Icc 1 X, sqDivSum rho n := by
  classical
  have hmaps : ∀ x ∈ (Finset.Icc 1 X).sigma (fun a => Finset.Icc 1 (X / a ^ 2)),
      x.1 ^ 2 * x.2 ∈ Finset.Icc 1 X := by
    intro x hx
    obtain ⟨hx1, hx2⟩ := Finset.mem_sigma.mp hx
    obtain ⟨ha1, haX⟩ := Finset.mem_Icc.mp hx1
    obtain ⟨hm1, hmX⟩ := Finset.mem_Icc.mp hx2
    have hpos : 0 < x.1 ^ 2 := pow_pos (by omega) 2
    refine Finset.mem_Icc.mpr ⟨?_, ?_⟩
    · exact Nat.one_le_iff_ne_zero.mpr (Nat.mul_ne_zero (by positivity) (by omega))
    · calc x.1 ^ 2 * x.2 ≤ x.1 ^ 2 * (X / x.1 ^ 2) := Nat.mul_le_mul_left _ hmX
        _ = X / x.1 ^ 2 * x.1 ^ 2 := by ring
        _ ≤ X := Nat.div_mul_le_self X (x.1 ^ 2)
  have hfib := Finset.sum_fiberwise_of_maps_to (s := (Finset.Icc 1 X).sigma
      (fun a => Finset.Icc 1 (X / a ^ 2))) (t := Finset.Icc 1 X)
      (g := fun x => x.1 ^ 2 * x.2) hmaps (f := fun x => rho x.2)
  rw [Finset.sum_sigma', ← hfib]
  exact Finset.sum_congr rfl (fun n hn => fiber_eq rho hn)

/-- **Reindexing of the native root count.** -/
theorem card_roots_eq (d X : ℕ) (hX : 0 < X) :
    (roots d X).card = ∑ n ∈ Finset.Icc 1 X, sqDivSum (rho d) n := by
  rw [stepA]
  trans ∑ a ∈ Finset.Icc 1 X, ∑ m ∈ Finset.Icc 1 X,
      (if a ^ 2 * m ≤ X then rho d m else 0)
  · exact Finset.sum_congr rfl (fun a ha => stepB d X a ha)
  · rw [stepC d X, stepD (rho d) hX]

end A343099.Reindex

import Reindex

/-!
# Elementary values of the local root count `rho`

`rho d m` is the number of residues `r < m` with `m ∣ r^2 + r + (d+1)/4`
(the local root count attached to `A343099.RootDensity.roots`).

For `d ≡ 3 (mod 8)` the quadratic `r^2 + r + (d+1)/4` is always odd, so every even
modulus has no root at all.  This is one of the two reasons the hypothesis
`Squarefree d` in the target identity is needed (the other is the prime `p^2 ∣ d`
case, where `rho (p^k) = 0` for `k ≥ 2` but the character coefficient is not `0`).
-/

open scoped BigOperators

namespace A343099.Reindex

lemma rho_zero (d : ℕ) : rho d 0 = 0 := by simp [rho]

lemma rho_one (d : ℕ) : rho d 1 = 1 := by
  simp [rho, polynomial]

/-- `r^2 + r` is even. -/
lemma even_sq_add_self (r : ℕ) : (r ^ 2 + r) % 2 = 0 := by
  rcases Nat.even_or_odd r with ⟨k, hk⟩ | ⟨k, hk⟩
  · rw [hk, show (k + k) ^ 2 + (k + k) = 2 * (2 * k ^ 2 + k) by ring]
    simp
  · rw [hk, show (2 * k + 1) ^ 2 + (2 * k + 1) = 2 * (2 * k ^ 2 + 3 * k + 1) by ring]
    simp

/-- For `d ≡ 3 (mod 8)` the quadratic `r^2 + r + (d+1)/4` is odd. -/
lemma polynomial_odd (d : ℕ) (hd : d % 8 = 3) (r : ℕ) : polynomial d r % 2 = 1 := by
  unfold polynomial
  have h4 : (d + 1) / 4 % 2 = 1 := by omega
  have hpar := even_sq_add_self r
  omega

/-- Every even modulus has no root, for `d ≡ 3 (mod 8)`. -/
lemma rho_eq_zero_of_even (d m : ℕ) (hd : d % 8 = 3) (hm : 2 ∣ m) : rho d m = 0 := by
  unfold rho
  rw [Finset.card_eq_zero, Finset.filter_eq_empty_iff]
  intro r _ hdiv
  have hodd := polynomial_odd d hd r
  have h2 : 2 ∣ polynomial d r := dvd_trans hm hdiv
  omega

lemma sqDivSum_one (ρ : ℕ → ℕ) : sqDivSum ρ 1 = ρ 1 := by
  simp [sqDivSum]

/-- At a prime index the square-divisor transform is the local count itself:
`1^2` is the only square divisor. -/
lemma sqDivSum_prime (ρ : ℕ → ℕ) {p : ℕ} (hp : p.Prime) : sqDivSum ρ p = ρ p := by
  have h2 : ¬ (p ^ 2 ∣ p) := fun h => by
    have hle := Nat.le_of_dvd hp.pos h
    have hp2 := hp.two_le
    nlinarith
  rw [sqDivSum, hp.divisors, Finset.sum_pair (by have := hp.two_le; omega : (1 : ℕ) ≠ p)]
  simp [h2]

/-- The square-divisor transform is monotone in the local count. -/
lemma sqDivSum_le_sqDivSum {ρ σ : ℕ → ℕ} (h : ∀ m, ρ m ≤ σ m) (n : ℕ) :
    sqDivSum ρ n ≤ sqDivSum σ n := by
  unfold sqDivSum
  apply Finset.sum_le_sum
  intro g _
  split_ifs <;> simp [h]

/-- The square-divisor sum is nonnegative, hence so is the summatory count. -/
lemma sqDivSum_eq_zero_of_forall (ρ : ℕ → ℕ) {n : ℕ} (h : ∀ m, ρ m = 0) :
    sqDivSum ρ n = 0 := by
  unfold sqDivSum
  exact Finset.sum_eq_zero (fun g _ => by split_ifs <;> simp [h])

#print axioms rho_eq_zero_of_even
#print axioms polynomial_odd
#print axioms sqDivSum_prime
#print axioms card_roots_eq

end A343099.Reindex

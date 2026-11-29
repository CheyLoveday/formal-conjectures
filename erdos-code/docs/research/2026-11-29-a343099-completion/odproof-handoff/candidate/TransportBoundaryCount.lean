import SquarefreeBoundary

namespace A343099.PrimeTransport

open A343099FormReduction
open Consolidated.Cutoff (h)
open SquarefreeBoundary

private theorem boundary_preimage {d : ℕ} (hd : d % 8 = 3)
    {a b c : ℤ} (hf : (a, b, c) ∈ reducedForms d)
    (hboundary : a = b ∨ a = c) :
    ∃ uv ∈ factorPairs d, boundary (uv.1 : ℤ) (uv.2 : ℤ) = (a, b, c) := by
  obtain ⟨hbox, _, hba, hac, hsign, hD, _⟩ := Finset.mem_filter.mp hf
  change b ≤ a at hba
  change a ≤ c at hac
  change (a = c → 0 ≤ b) at hsign
  change 4 * a * c - b ^ 2 = (d : ℤ) at hD
  have ha : 0 < a := by
    have ha' := (Finset.mem_Icc.mp (Finset.mem_product.mp hbox).1).1
    omega
  have hd' : (d : ℤ) % 4 = 3 := by omega
  have hd0 : d ≠ 0 := by omega
  have assemble (u v : ℤ) (hu : 0 < u) (huv : u < v)
      (hprod : u * v = (d : ℤ)) (he : boundary u v = (a, b, c)) :
      ∃ uv ∈ factorPairs d, boundary (uv.1 : ℤ) (uv.2 : ℤ) = (a, b, c) := by
    have hv : 0 ≤ v := by omega
    have hu' : (u.toNat : ℤ) = u := Int.toNat_of_nonneg hu.le
    have hv' : (v.toNat : ℤ) = v := Int.toNat_of_nonneg hv
    have hp : u.toNat * v.toNat = d := by
      exact_mod_cast (show (u.toNat : ℤ) * (v.toNat : ℤ) = (d : ℤ) by rwa [hu', hv'])
    refine ⟨(u.toNat, v.toNat), Finset.mem_filter.mpr
      ⟨Nat.mem_divisorsAntidiagonal.mpr ⟨hp, hd0⟩, ?_⟩, ?_⟩
    · dsimp
      exact_mod_cast (show (u.toNat : ℤ) < (v.toNat : ℤ) by rwa [hu', hv'])
    · simpa only [hu', hv'] using he
  by_cases hab : a = b
  · refine assemble a (4 * c - a) ha (by omega) ?_ ?_
    · rw [← hab] at hD
      nlinarith only [hD]
    · unfold boundary
      rw [if_pos (by omega : 3 * a ≤ 4 * c - a)]
      rw [show (a + (4 * c - a)) / 4 = c by omega, hab]
  · have hac' := hboundary.resolve_left hab
    have hb0 : b ≠ 0 := by
      intro he
      rw [he, zero_pow (by decide : 2 ≠ 0), sub_zero] at hD
      have h4 : (d : ℤ) % 4 = 0 := by rw [← hD, mul_assoc]; simp
      omega
    have hb : 0 < b := lt_of_le_of_ne (hsign hac') hb0.symm
    refine assemble (2 * a - b) (2 * a + b) (by omega) (by omega) ?_ ?_
    · rw [← hac'] at hD
      nlinarith only [hD]
    · unfold boundary
      rw [if_neg (by omega : ¬3 * (2 * a - b) ≤ 2 * a + b)]
      have hu : ((2 * a - b) + (2 * a + b)) / 4 = a := by omega
      have hv : ((2 * a + b) - (2 * a - b)) / 2 = b := by omega
      rw [hu, hv, hac']

/-- If every reduced form is on one of the two boundaries, the existing
unordered-factorization count bounds the exact form roster. -/
theorem upper_count_of_boundary {d : ℕ} (hsf : Squarefree d) (hd : d % 8 = 3)
    (hboundary : ∀ a b c : ℤ, (a, b, c) ∈ reducedForms d → a = b ∨ a = c) :
    h d ≤ 2 ^ (d.primeFactors.card - 1) := by
  let fromPair (uv : ℕ × ℕ) := boundary (uv.1 : ℤ) (uv.2 : ℤ)
  have hsub : reducedForms d ⊆ (factorPairs d).image fromPair := by
    rintro ⟨a,b,c⟩ hf
    exact Finset.mem_image.mpr (boundary_preimage hd hf (hboundary a b c hf))
  have hcount := (Finset.card_le_card hsub).trans
    (Finset.card_image_le (s := factorPairs d) (f := fromPair))
  rw [RootDensity.reducedForms_eq, factorPairs_card hsf (by omega)] at hcount
  exact hcount

end A343099.PrimeTransport

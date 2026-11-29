import A343099.H3Bridge

namespace A343099.Audit

theorem strongerFinite (d : ℕ) (hd9 : ¬ 9 ∣ d) (hd8 : d % 8 = 3)
    (hhi : d < 100000000) (hs : A343099H3.Support d) (hn : A343099H3.NoSmallSplit d) :
    d ∈ A343099H3.cores :=
  A343099H3.h3_stronger d hd9 hd8 hhi hs hn

theorem postedFiniteLiteral :
  ∀ d : ℕ, Squarefree d → d % 8 = 3 → d < 100000000 →
    (∀ p : ℕ, Nat.Prime p → p ∣ d → p % 8 = 1 ∨ p % 8 = 3) →
    (∀ q : ℕ, Nat.Prime q → q % 2 = 1 → 4 * q^2 < d →
      ∀ r : ℕ, 0 < r → r < q → (r^2 + d) % q ≠ 0) →
    d ∈ ({3, 11, 19, 43, 51, 67, 123, 163, 187, 267, 627} : Finset ℕ) :=
  A343099H3.h3_exact

theorem postedFinite : OMA.R_oeis_a343099_R1.H3 := h3_discharged

theorem remainingAfterH3 :
    (∀ n : ℕ, Bad n → PrimeSupport n) →
    (∀ n : ℕ, Bad n → NoSmallSplit n) → OMA.R_oeis_a343099_R1.H2 → Target :=
  main_after_h3

end A343099.Audit

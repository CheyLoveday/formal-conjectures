import PrimeTransportSeed

namespace A343099.ExpectedTransport

theorem seed {d : ℕ} (hsf : Squarefree d) (hbad : Bad d) :
    ∃ a b : ℕ, a % 2 = 1 ∧ b % 2 = 1 ∧ a.Coprime b ∧ d = 2 * a ^ 2 + b ^ 2 :=
  PrimeTransport.repeated_seed hsf hbad


theorem support {d : ℕ} (hsf : Squarefree d) (hbad : Bad d) :
    ∀ p : ℕ, p.Prime → p ∣ d → p % 8 = 1 ∨ p % 8 = 3 :=
  PrimeTransport.support_of_bad hsf hbad

end A343099.ExpectedTransport

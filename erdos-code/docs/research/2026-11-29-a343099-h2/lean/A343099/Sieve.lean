import A343099.IssueReduction

namespace A343099

def sievePrimes : Finset ℕ :=
  {3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37, 41,
    43, 47, 53, 59, 61, 67, 71, 73, 79, 83, 89, 97}

private theorem sieve_primes_are_odd :
    ∀ q ∈ sievePrimes, q.Prime ∧ q % 2 = 1 := by decide +kernel

/-- The remaining finite coverage theorem with every search variable bounded. -/
def FiniteSieveCertificate : Prop :=
  ∀ d : Fin 100000000, Squarefree d.val → d.val % 8 = 3 →
    (∀ p : Fin (d.val + 1), p.val.Prime → p.val ∣ d.val →
      p.val % 8 = 1 ∨ p.val % 8 = 3) →
    (∀ q ∈ sievePrimes, 4 * q ^ 2 < d.val →
      ∀ r : Fin q, 0 < r.val → (r.val ^ 2 + d.val) % q ≠ 0) →
    d.val ∈ squarefreeCores

theorem h3_from_certificate : FiniteSieveCertificate → OMA.R_oeis_a343099_R1.H3 := by
  intro certificate d hsf hmod hbound hsupport hno
  refine certificate ⟨d, hbound⟩ hsf hmod (fun p => hsupport p.val) ?_
  intro q hq hsize r hr
  obtain ⟨hprime, hodd⟩ := sieve_primes_are_odd q hq
  exact hno q hprime hodd hsize r.val hr r.isLt

end A343099

import PrimeMassComparison
import PrimeMassDeterminant

namespace A343099.PrimeMass

open Real

/-- Total weight over exactly the prime range in the mass comparison. -/
theorem total_weight (k : ℕ) (hk : 2 ≤ k) :
    log k - 7 / 3 < A004432PrimeMass.total k ∧
      A004432PrimeMass.total k < log k + 3 / 2 := by
  exact A004432Det.Primes.lemmaTwoA k hk

/-- Inert weight at the same auxiliary prime and with the same integer width. -/
theorem inert_weight {d R : ℕ} (hd : 8192 ≤ d) (hR : R.Prime)
    (hi : A004432PrimeMass.Inert d R) (hlo : (4 * d) ^ 4 < R)
    (hhi : R ≤ (4 * d) ^ 5) :
    A004432PrimeMass.inertMass d R -
        A004432PrimeMass.inertMass d R / (2 * ((R / 12 : ℕ) : ℝ)) - 79 / 18 ≤
      9 / 16 * log R + 25 / 96 * log (4 * d : ℕ) + 25 / 24 * log 2 + 6 * log R / R := by
  have sameMass : A004432Det.Iinert (4 * d) R = A004432PrimeMass.inertMass d R := by
    change A004432PrimeMass.inertMass ((4 * d) / 4) R = A004432PrimeMass.inertMass d R
    rw [show (4 * d) / 4 = d by omega]
  have h := A004432Det.inert_weight_bound hd hR hi hlo hhi
  simpa only [sameMass, A004432Det.Sof] using h

#print axioms A004432Det.nonvanishing
#print axioms A004432Det.Divisibility.divisibility_of_subset
#print axioms A004432Det.Size.sizeBound
#print axioms A343099.PrimeMass.total_weight
#print axioms A343099.PrimeMass.inert_weight

end A343099.PrimeMass

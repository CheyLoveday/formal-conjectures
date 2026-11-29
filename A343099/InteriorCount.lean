import A343099.AmbiguousForms
import A343099.FactorPairCount

/-!
# A343099: the target bound is exactly the absence of interior reduced forms

Combining

* `A343099.Ambig.hPrim_eq_card_add_interior` (every reduced primitive form of
  discriminant `-n`, `n ≡ 3 mod 8`, is either ambiguous — the boundary forms
  indexed by coprime factorisations — or strictly interior), and
* `A343099.AmbigCount.factorPairs_card` (there are exactly `2^(ω n - 1)` coprime
  factorisations, hence exactly `2^(ω n - 1)` ambiguous reduced forms),

we obtain the exact identity

`hPrim n = 2^(ω n - 1) + #{F strictly interior}`

and therefore that the target inequality `hPrim n ≤ 2^(ω n - 1)` holds **iff**
there is no strictly interior reduced primitive form of discriminant `-n`.

Consequently the universal A343099 bad-case upper bound is *equivalent* to the
statement that for every bad `n > 3` the class group of discriminant `-n` is an
elementary abelian 2-group (all reduced forms ambiguous) — the remaining
classical input (`A343099.OneSidedGauss`, Gauss's three-square class-number
inequality) is untouched here; this file proves the exact reduction and the
counting content needed to state it.
-/

namespace A343099.Final

open A343099

/-- Exact value of `hPrim` for `n ≡ 3 (mod 8)`: the boundary count plus the
number of strictly interior reduced primitive forms of discriminant `-n`. -/
theorem hPrim_eq_pow_add_interior {n : ℕ} (hn8 : n % 8 = 3) :
    A343099.hPrim n = 2 ^ (n.primeFactors.card - 1)
      + ((A343099.reducedPrimFormTriples n).filter A343099.Ambig.StrictInt).card := by
  rw [A343099.Ambig.hPrim_eq_card_add_interior hn8,
    A343099.AmbigCount.factorPairs_card hn8]

/-- **The target inequality is equivalent to the absence of interior forms.** -/
theorem hPrim_le_iff_interior_card {n : ℕ} (hn8 : n % 8 = 3) :
    A343099.hPrim n ≤ 2 ^ (n.primeFactors.card - 1) ↔
      ((A343099.reducedPrimFormTriples n).filter A343099.Ambig.StrictInt).card = 0 := by
  rw [hPrim_eq_pow_add_interior hn8]
  omega

/-- **The universal target is equivalent to "no interior forms at any bad n".** -/
theorem target_iff_no_interior :
    (∀ n : ℕ, A343099.Bad n → 3 < n →
        A343099.hPrim n ≤ 2 ^ (n.primeFactors.card - 1)) ↔
      (∀ n : ℕ, A343099.Bad n → 3 < n →
        ((A343099.reducedPrimFormTriples n).filter A343099.Ambig.StrictInt).card = 0) := by
  constructor
  · intro h n hb hn
    exact (hPrim_le_iff_interior_card hb.1).mp (h n hb hn)
  · intro h n hb hn
    exact (hPrim_le_iff_interior_card hb.1).mpr (h n hb hn)

/-- Every bad `n > 3` with the target bound has exactly `2^(ω n - 1)` reduced
primitive forms of discriminant `-n` — genus theory's maximum. -/
theorem hPrim_eq_pow_of_bound {n : ℕ} (hn8 : n % 8 = 3)
    (h : ((A343099.reducedPrimFormTriples n).filter A343099.Ambig.StrictInt).card = 0) :
    A343099.hPrim n = 2 ^ (n.primeFactors.card - 1) := by
  rw [hPrim_eq_pow_add_interior hn8, h, Nat.add_zero]

#print axioms A343099.Final.hPrim_eq_pow_add_interior
#print axioms A343099.Final.target_iff_no_interior
#print axioms A343099.AmbigCount.factorPairs_card
#print axioms A343099.Ambig.hPrim_eq_card_add_interior
#print axioms A343099.Ambig.card_ambig

end A343099.Final

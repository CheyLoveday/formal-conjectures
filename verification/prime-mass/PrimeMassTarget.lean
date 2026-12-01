import Closure
import PrimeMassPacking
import PrimeMassFinite
import PrimeMassInputs

namespace A343099.PrimeMass

theorem large_no_bad {d : ℕ} (hcut : 2 ^ 34 ≤ d) (hsf : Squarefree d)
    (hbad : A343099.Bad d) (hsupport : A343099.PrimeSupport d)
    (hsmall : A343099.NoSmallSplit d) : False := by
  have hfour : ¬ 4 ∣ d := by
    intro h
    have hz := Nat.mod_eq_zero_of_dvd h
    have hm := hbad.1
    omega
  apply A004432PrimeMass.exclude_of_multiplicity (n := d) (m := scaledMultiplicity d)
  · omega
  · exact hfour
  · unfold scaledMultiplicity
    positivity
  · exact density_bound hcut hsupport
  · exact source_small_split hsmall
  · exact split_weight (by omega) hsf hbad
  · exact total_weight
  · intro R hR hi hlo hhi
    exact inert_weight (by omega) hR hi hlo hhi

/-- Exact cutoff in the native four-obligation reduction. -/
theorem native_cutoff : OMA.R_oeis_a343099_R1.H2 := by
  intro d hsf hmod hnrep hsupport
  by_contra! hlo
  have hbad : A343099.Bad d := ⟨hmod, hnrep⟩
  have hsmall := (QuaternionTarget.squarefreeObstructions_of_squarefree_bad d hsf hbad).2
  rcases lt_or_ge d (2 ^ 34) with hi | hi
  · exact finite_no_bad (by omega) hi hbad hsupport hsmall
  · exact large_no_bad hi hsf hbad hsupport hsmall

end A343099.PrimeMass

/-- Native A343099 classification through the qualified prime-mass inputs. -/
theorem A343099.solution : A343099.RegisteredSpec.MainType :=
  A343099.Consolidated.registered_after_direct_lifting
    A343099.QuaternionTarget.squarefreeObstructions_of_squarefree_bad
    A343099.PrimeMass.native_cutoff

#print axioms A343099.PrimeMass.native_cutoff
#print axioms A343099.solution

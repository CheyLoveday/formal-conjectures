/-
A343099: exact native consumers of a source-qualified wall equation.

`PrimeTransport.upper_count_of_boundary` is the existing native
factor-pair/supplier argument, not a new external Gauss theorem.  This file
merely verifies the literal boundary consumer and compiles the existing
`TransportBoundaryCount` dependency in the replay environment.
-/
import TransportBoundaryCount
import PrimeTransportSeed
import PT5WallAdapter

namespace A343099.PT5.NativeUpper

open A343099.PT5

/-- The native squarefree upper count from a wall-equation input.  The
form-count inequality is supplied by the existing native factor-pair argument;
this theorem supplies its boundary premise. -/
theorem h_upper_of_wall {d : ℕ} (hsf : Squarefree d) (hd8 : d % 8 = 3)
    (hWall : WallAdapter.WallEquation d) :
    A343099.Consolidated.Cutoff.h d ≤ 2 ^ (d.primeFactors.card - 1) := by
  apply A343099.PrimeTransport.upper_count_of_boundary hsf hd8
  intro a b c hf
  have ha : 0 < a := by
    have hA := (Finset.mem_product.mp (Finset.mem_filter.mp hf).1).1
    have ha' := (Finset.mem_Icc.mp hA).1
    omega
  obtain ⟨_hbox, hab, hba, hac, _hsign, hD, _hgcd⟩ := Finset.mem_filter.mp hf
  rcases WallAdapter.native_canonical_boundary_of_wall hsf hd8 hWall
    ha hab hba hac hD with h | h
  · exact Or.inl h.symm
  · exact Or.inr h

/-- The exact `SquarefreeBoundary.noSmallSplit_from_upper` consumer. -/
theorem native_noSmallSplit_from_upper_of_wall {d : ℕ}
    (hsf : Squarefree d) (hd8 : d % 8 = 3) (hWall : WallAdapter.WallEquation d) :
    A343099.NoSmallSplit d :=
  A343099.SquarefreeBoundary.noSmallSplit_from_upper hsf hd8
    (h_upper_of_wall hsf hd8 hWall)

/-- The source theorem is needed only on squarefree bad cores.  The prime
support is proved independently by the native seed/`-2` residue argument. -/
theorem squarefreeObstructions_of_wall
    (hWall : ∀ d : ℕ, Squarefree d → A343099.Bad d → WallAdapter.WallEquation d) :
    A343099.Consolidated.SquarefreeObstructions := by
  intro d hsf hb
  exact ⟨A343099.PrimeTransport.support_of_bad hsf hb,
    native_noSmallSplit_from_upper_of_wall hsf hb.1 (hWall d hsf hb)⟩

/-- The actual `Cutoff.UpperCount` interface, restricting the wall equation to
its intended bad-squarefree population. -/
theorem upperCount_of_wall
    (hWall : ∀ d : ℕ, Squarefree d → A343099.Bad d → WallAdapter.WallEquation d) :
    A343099.Consolidated.Cutoff.UpperCount := by
  intro d hd
  exact h_upper_of_wall hd.1 hd.2.1.1 (hWall d hd.1 hd.2.1)

#print axioms A343099.PrimeTransport.upper_count_of_boundary
#print axioms A343099.PrimeTransport.support_of_bad
#print axioms A343099.PT5.NativeUpper.h_upper_of_wall
#print axioms A343099.PT5.NativeUpper.native_noSmallSplit_from_upper_of_wall
#print axioms A343099.PT5.NativeUpper.squarefreeObstructions_of_wall
#print axioms A343099.PT5.NativeUpper.upperCount_of_wall

end A343099.PT5.NativeUpper

/-
A343099 — the wall equation at the *exact* factor-pair / reduced-form consumer
(swarm smx23gemu, member m2, direction d1)

This file runs the adapter of `WallCore.lean` all the way into the erdos-code
candidate tree (commit `2026-11-29-a343099-completion`):

    Wall d  ⟹  every reduced form of discriminant -d is on the boundary
            ⟹  Cutoff.h d ≤ 2 ^ (ω(d) - 1)          (PrimeTransport.upper_count_of_boundary)
            ⟹  A343099.NoSmallSplit d               (SquarefreeBoundary.noSmallSplit_from_upper)

The two `reducedForms` copies (m5's `A343099.PT5.reducedForms` and the
candidate's `A343099FormReduction.reducedForms`, which is also
`A343099.Consolidated.Cutoff.reducedForms`) are *identical definitions*, so the
bridge `mem_reducedForms_iff` needs no proof content — this is the check that the
PT5 boundary theorem really is the input of the official factor-pair count.

Nothing here is unconditional: `Wall d` is the explicit hypothesis standing for
Shallit's `primitive_norm_equation_of_bad_split`, which this environment does not
have.
-/
import TransportBoundaryCount
import WallPT5

namespace A343099.WallEq

/-! ## 1. The two `reducedForms` copies coincide definitionally -/

theorem mem_reducedForms_iff {d : ℕ} {F : ℤ × ℤ × ℤ} :
    F ∈ A343099FormReduction.reducedForms d ↔ F ∈ A343099.PT5.reducedForms d :=
  Iff.rfl

/-! ## 2. The boundary hypothesis in the candidate tree's own language -/

/-- Every reduced form of discriminant `-d` is on the boundary, in the exact form
consumed by `A343099.PrimeTransport.upper_count_of_boundary`. -/
theorem boundary_candidate {d : ℕ} (hsf : Squarefree d) (hd8 : d % 8 = 3) (H : Wall d) :
    ∀ a b c : ℤ, (a, b, c) ∈ A343099FormReduction.reducedForms d → a = b ∨ a = c := by
  intro a b c hf
  have hf' : (a, b, c) ∈ A343099.PT5.reducedForms d := hf
  have h := A343099.PT5.reducedForms_boundary hsf hd8 (transport_of_wall hd8 H) hf'
  rcases h with h | h
  · exact Or.inl h.symm
  · exact Or.inr h

/-! ## 3. The exact factor-pair upper count -/

/-- **Structural upper count from the wall equation.**  For squarefree
`d ≡ 3 (mod 8)` the reduced-form roster is bounded by the number of coprime
factor pairs, `2 ^ (ω(d) - 1)`. -/
theorem upper_count_of_wall {d : ℕ} (hsf : Squarefree d) (hd8 : d % 8 = 3) (H : Wall d) :
    A343099.Consolidated.Cutoff.h d ≤ 2 ^ (d.primeFactors.card - 1) :=
  A343099.PrimeTransport.upper_count_of_boundary hsf hd8 (boundary_candidate hsf hd8 H)

/-- Same from the source form with the `q ∤ k` side condition dropped. -/
theorem upper_count_of_wallRel {d : ℕ} (hsf : Squarefree d) (hd8 : d % 8 = 3)
    (H : WallRel d) :
    A343099.Consolidated.Cutoff.h d ≤ 2 ^ (d.primeFactors.card - 1) :=
  A343099.PrimeTransport.upper_count_of_boundary hsf hd8
    (fun a b c hf =>
      let hp : (a, b, c) ∈ A343099.PT5.reducedForms d := hf
      match A343099.PT5.reducedForms_boundary hsf hd8 (transportRel_of_wallRel hd8 H) hp with
      | Or.inl h => Or.inl h.symm
      | Or.inr h => Or.inr h)

/-- Same from the `ℤ`-valued form of the source equation. -/
theorem upper_count_of_wallZ {d : ℕ} (hsf : Squarefree d) (hd8 : d % 8 = 3) (H : WallZ d) :
    A343099.Consolidated.Cutoff.h d ≤ 2 ^ (d.primeFactors.card - 1) :=
  upper_count_of_wallRel hsf hd8 (wallRel_of_wallZ H)

/-! ## 4. The two consumers of that count -/

/-- No odd prime `q` with `4q² < d` splits `-d` (the `A343099.NoSmallSplit`
predicate of the candidate tree). -/
theorem noSmallSplit_candidate_of_wall {d : ℕ} (hsf : Squarefree d) (hd8 : d % 8 = 3) (H : Wall d) :
    A343099.NoSmallSplit d :=
  A343099.SquarefreeBoundary.noSmallSplit_from_upper hsf hd8 (upper_count_of_wall hsf hd8 H)

/-- There is no strictly interior reduced form of discriminant `-d`. -/
theorem no_interior_of_wall {d : ℕ} (hsf : Squarefree d) (hd8 : d % 8 = 3) (H : Wall d)
    {a b c : ℤ} (hf : (a, b, c) ∈ A343099FormReduction.reducedForms d)
    (hab : b < a) (hac : a < c) : False :=
  A343099.SquarefreeBoundary.upper_count_forces_no_interior hsf hd8
    (upper_count_of_wall hsf hd8 H) hf hab hac

/-! ## 5. Axiom audit -/

#print axioms A343099.WallEq.mem_reducedForms_iff
#print axioms A343099.WallEq.boundary_candidate
#print axioms A343099.WallEq.upper_count_of_wall
#print axioms A343099.WallEq.upper_count_of_wallRel
#print axioms A343099.WallEq.upper_count_of_wallZ
#print axioms A343099.WallEq.noSmallSplit_candidate_of_wall
#print axioms A343099.WallEq.no_interior_of_wall


end A343099.WallEq

/-! ## 6. Position in the candidate tree's final join (conditional composition only)

These are *interface* theorems: they show exactly where the wall equation sits in
the candidate tree's existing join.  They are conditional: `Wall d` is not proved
here (it is the unformalised external supplier), `PrimeSupport` is a separate
direction, and the analytic suppliers `Density`, `AbelComparison`,
`CandidateSign` are open.  Nothing below is a claim that the registered target is
proved.
-/

namespace A343099.Consolidated.Cutoff

open OMA.R_oeis_a343099_R1 (H2)

/-- The wall equation on `LargeBad d` supplies the candidate tree's `UpperCount`
(`∀ d, LargeBad d → h d ≤ 2^(ω(d)-1)`). -/
theorem UpperCount_of_wall (H : ∀ d, LargeBad d → A343099.WallEq.Wall d) : UpperCount := by
  intro d hlarge
  exact A343099.WallEq.upper_count_of_wall hlarge.1 hlarge.2.1.1 (H d hlarge)

/-- `H2` from the wall equation plus the same three analytic suppliers that the
candidate's own `h2_from_revised_comparison` takes. -/
theorem h2_of_wall (L : ℕ → ℝ → ℝ) (eta : ℝ) (heta : 0 ≤ eta)
    (H : ∀ d, LargeBad d → A343099.WallEq.Wall d) (density : Density L)
    (abel : AbelComparison L eta) (sign : CandidateSign L) : H2 :=
  h2_from_revised_comparison L eta heta (UpperCount_of_wall H) density abel sign

/-- The wall equation plus prime support supply the structural half of the
candidate tree's `SquarefreeObstructions`. -/
theorem squarefreeObstructions_of_wall
    (H : ∀ d, Squarefree d → A343099.Bad d → A343099.WallEq.Wall d)
    (psupp : ∀ d, Squarefree d → A343099.Bad d → A343099.PrimeSupport d) :
    SquarefreeObstructions := by
  intro d hsf hbad
  exact ⟨psupp d hsf hbad,
    A343099.WallEq.noSmallSplit_candidate_of_wall hsf hbad.1 (H d hsf hbad)⟩

/-- Composition with the candidate tree's `registered_from_revised_suppliers`,
with `UpperCount` and `SquarefreeObstructions` both derived from the wall
equation.  Conditional on the four listed inputs. -/
theorem registered_of_wall (L : ℕ → ℝ → ℝ)
    (H : ∀ d, Squarefree d → A343099.Bad d → A343099.WallEq.Wall d)
    (psupp : ∀ d, Squarefree d → A343099.Bad d → A343099.PrimeSupport d)
    (density : Density L)
    (abel : ∀ eta, Eta.OrderedValue (31 / 32) eta → AbelComparison L eta)
    (sign : CandidateSign L) : A343099.RegisteredSpec.MainType :=
  registered_from_revised_suppliers L (squarefreeObstructions_of_wall H psupp)
    (UpperCount_of_wall (fun d hl => H d hl.1 hl.2.1)) density abel sign

#print axioms A343099.Consolidated.Cutoff.UpperCount_of_wall
#print axioms A343099.Consolidated.Cutoff.h2_of_wall
#print axioms A343099.Consolidated.Cutoff.squarefreeObstructions_of_wall
#print axioms A343099.Consolidated.Cutoff.registered_of_wall

end A343099.Consolidated.Cutoff

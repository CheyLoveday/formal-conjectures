/-
A343099 — the *sharp* wall equation, and the pure square-root supplier
(swarm smx23gemu, member m2, direction d1)

`WallPT5.lean` shows the wall equation gives PT5's boundary theorem.  PT5 only
ever uses the relation at primes `q` with `3 q² ≤ d` ("sharp interval"), and
`A343099.PT5.transportSharp_iff_sq` shows that inside that interval the relation
is *equivalent* to `4 q² - d` being a perfect square.  This file pushes both
reductions all the way to the candidate tree's factor-pair count:

    SquareAt d   :=  ∀ q r, q prime, q odd, r² ≡ -d (mod q), r ≢ 0, 3q² ≤ d
                       ⟹  ∃ t, t² + d = 4 q²
    SquareAt d  ⟹  WallSharp d  ⟹  TransportSharp d
                ⟹  every reduced form of discriminant -d is on the boundary
                ⟹  Cutoff.h d ≤ 2 ^ (ω(d) - 1).

So the structural upper count needs *no* quaternion, *no* norm equation and
*no* `Wall` at non-sharp primes: only the square test `4q² - d ∈ (ℕ)²` at the
finitely many odd split primes `q ≤ √(d/3)`.  (`q` is bounded because
`3q² ≤ d`.)  This is the weakest hypothesis under which the checked PT5 chain
supplies the count, and it is still unproved: `equiv.py` in
`../../smx1yknwj/m5/` shows it is *equivalent* to the target statement over the
tested range, so it cannot be cheaper than the conjecture itself.
-/
import WallFactorPair
import WallPT5

namespace A343099.WallEq

/-! ## 1. Boundary from the sharp hypothesis, in `ℕ` and in `ℤ` -/

/-- Every integral reduced triple of discriminant `-d` is on the boundary, from
the sharp-interval wall equation alone. -/
theorem boundary_of_wallSharp {d : ℕ} (hsf : Squarefree d) (hd8 : d % 8 = 3)
    (H : WallSharp d) {a b c : ℕ} (ha0 : 0 < a) (hba : b ≤ a) (hac : a ≤ c)
    (hdisc : b ^ 2 + d = 4 * a * c) : b = a ∨ a = c :=
  A343099.PT5.boundary_of_transport_sharp hsf hd8 (transportSharp_of_wallSharp hd8 H)
    ha0 hba hac hdisc

/-- The same in the `ℤ` language of `FormReduction.Canonical` (copy of
`A343099.PT5.canonical_boundary` with the sharp hypothesis). -/
theorem canonical_boundary_sharp {d : ℕ} (hsf : Squarefree d) (hd8 : d % 8 = 3)
    (H : WallSharp d) {a b c : ℤ} (ha : 0 < a) (hab : -a < b) (hba : b ≤ a)
    (hac : a ≤ c) (hD : 4 * a * c - b ^ 2 = (d : ℤ)) : b = a ∨ a = c := by
  have hc0 : (0 : ℤ) < c := by linarith
  have hdiscN : b.natAbs ^ 2 + d = 4 * a.natAbs * c.natAbs := by
    have h : (((b.natAbs ^ 2 + d : ℕ)) : ℤ) = (((4 * a.natAbs * c.natAbs : ℕ)) : ℤ) := by
      push_cast
      rw [sq_abs b, abs_of_pos ha, abs_of_pos hc0]
      linarith
    exact_mod_cast h
  have hA0 : 0 < a.natAbs := by
    have h : (0 : ℤ) < (a.natAbs : ℤ) := by
      rw [Int.natAbs_of_nonneg (le_of_lt ha)]
      exact ha
    exact_mod_cast h
  have hBA : b.natAbs ≤ a.natAbs :=
    Int.natAbs_le_iff_sq_le.mpr (by nlinarith)
  have hAC : a.natAbs ≤ c.natAbs :=
    Int.natAbs_le_iff_sq_le.mpr (by nlinarith)
  rcases boundary_of_wallSharp hsf hd8 H hA0 hBA hAC hdiscN with h | h
  · have h2 : b.natAbs = a.natAbs := h
    rcases Int.natAbs_eq_natAbs_iff.mp h2 with h3 | h3
    · exact Or.inl h3
    · exact absurd h3 (by linarith)
  · have h2 : a.natAbs = c.natAbs := h
    rcases Int.natAbs_eq_natAbs_iff.mp h2 with h3 | h3
    · exact Or.inr h3
    · exact absurd h3 (by linarith)

/-- In the exact `reducedForms` language of m5's PT5 file. -/
theorem reducedForms_boundary_sharp {d : ℕ} (hsf : Squarefree d) (hd8 : d % 8 = 3)
    (H : WallSharp d) {F : A343099.PT5.Form} (hF : F ∈ A343099.PT5.reducedForms d) :
    F.2.1 = F.1 ∨ F.1 = F.2.2 := by
  have hmem := (Finset.mem_filter.mp hF).1
  have hP := (Finset.mem_filter.mp hF).2
  rw [Finset.mem_product, Finset.mem_product] at hmem
  obtain ⟨h1, h2, h3⟩ := hmem
  have hpos : 0 < F.1 := by
    have := (Finset.mem_Icc.mp h1).1
    omega
  obtain ⟨hab, hba, hac, _hnc, hD, _hgcd⟩ := hP
  exact canonical_boundary_sharp hsf hd8 H hpos hab hba hac hD

/-! ## 2. The candidate tree's factor-pair count from the sharp hypothesis -/

/-- Every reduced form of discriminant `-d` is on the boundary, in the form
`A343099.PrimeTransport.upper_count_of_boundary` consumes. -/
theorem boundary_candidate_sharp {d : ℕ} (hsf : Squarefree d) (hd8 : d % 8 = 3)
    (H : WallSharp d) :
    ∀ a b c : ℤ, (a, b, c) ∈ A343099FormReduction.reducedForms d → a = b ∨ a = c := by
  intro a b c hf
  have hf' : (a, b, c) ∈ A343099.PT5.reducedForms d := hf
  have h := reducedForms_boundary_sharp hsf hd8 H hf'
  rcases h with h | h
  · exact Or.inl h.symm
  · exact Or.inr h

/-- **Structural upper count from the sharp wall equation.** -/
theorem upper_count_of_wallSharp {d : ℕ} (hsf : Squarefree d) (hd8 : d % 8 = 3)
    (H : WallSharp d) :
    A343099.Consolidated.Cutoff.h d ≤ 2 ^ (d.primeFactors.card - 1) :=
  A343099.PrimeTransport.upper_count_of_boundary hsf hd8 (boundary_candidate_sharp hsf hd8 H)

/-! ## 3. The pure square-root form of the same hypothesis -/

/-- **The square condition.**  At every odd prime `q` that splits `-d` and lies
in the sharp interval, `4q² - d` is a perfect square.  This is the whole
arithmetic content of PT2–PT4 as PT5 uses it (cf.
`A343099.PT5.transportSharp_iff_sq`). -/
def SquareAt (d : ℕ) : Prop :=
  ∀ (q r : ℕ), q.Prime → q % 2 = 1 → ¬ q ∣ r → q ∣ r ^ 2 + d → 3 * q ^ 2 ≤ d →
    ∃ t : ℕ, t ^ 2 + d = 4 * q ^ 2

theorem transportSharp_of_square {d : ℕ} (H : SquareAt d) :
    A343099.PT5.TransportSharp d :=
  (A343099.PT5.transportSharp_iff_sq (d := d)).mpr H

theorem square_of_transportSharp {d : ℕ} (H : A343099.PT5.TransportSharp d) :
    SquareAt d :=
  (A343099.PT5.transportSharp_iff_sq (d := d)).mp H

/-- The square condition implies the sharp wall equation (with `k = 1`,
`b = t`, `c = 4`): the two are the same hypothesis. -/
theorem wallSharp_of_square {d : ℕ} (H : SquareAt d) : WallSharp d := by
  intro q r hq hqo hqr hroot h3
  obtain ⟨t, ht⟩ := H q r hq hqo hqr hroot h3
  exact ⟨t, 1, 4, one_ne_zero, fun h => hq.not_dvd_one h, Or.inr (Or.inr rfl),
    by nlinarith [ht]⟩

/-- Conversely the sharp wall equation gives the square condition. -/
theorem squareAt_of_wallSharp {d : ℕ} (hd8 : d % 8 = 3) (H : WallSharp d) : SquareAt d :=
  square_of_transportSharp (transportSharp_of_wallSharp hd8 H)

/-- **Structural upper count from the square condition.**  No quaternions, no
norm equation: only `4q² - d ∈ (ℕ)²` at the odd split primes `q ≤ √(d/3)`. -/
theorem upper_count_of_square {d : ℕ} (hsf : Squarefree d) (hd8 : d % 8 = 3)
    (H : SquareAt d) : A343099.Consolidated.Cutoff.h d ≤ 2 ^ (d.primeFactors.card - 1) :=
  upper_count_of_wallSharp hsf hd8 (wallSharp_of_square H)

/-- And no strictly interior reduced form. -/
theorem no_interior_of_square {d : ℕ} (hsf : Squarefree d) (hd8 : d % 8 = 3)
    (H : SquareAt d) {a b c : ℤ} (hf : (a, b, c) ∈ A343099FormReduction.reducedForms d)
    (hab : b < a) (hac : a < c) : False :=
  A343099.SquarefreeBoundary.upper_count_forces_no_interior hsf hd8
    (upper_count_of_square hsf hd8 H) hf hab hac

#print axioms A343099.WallEq.boundary_of_wallSharp
#print axioms A343099.WallEq.canonical_boundary_sharp
#print axioms A343099.WallEq.reducedForms_boundary_sharp
#print axioms A343099.WallEq.boundary_candidate_sharp
#print axioms A343099.WallEq.upper_count_of_wallSharp
#print axioms A343099.WallEq.transportSharp_of_square
#print axioms A343099.WallEq.square_of_transportSharp
#print axioms A343099.WallEq.wallSharp_of_square
#print axioms A343099.WallEq.upper_count_of_square
#print axioms A343099.WallEq.no_interior_of_square

end A343099.WallEq

namespace A343099.Consolidated.Cutoff

/-- `UpperCount` for the candidate tree's final join, from the square condition on
`LargeBad d`. -/
theorem UpperCount_of_square (H : ∀ d, LargeBad d → A343099.WallEq.SquareAt d) :
    UpperCount := by
  intro d hlarge
  exact A343099.WallEq.upper_count_of_square hlarge.1 hlarge.2.1.1 (H d hlarge)

#print axioms A343099.Consolidated.Cutoff.UpperCount_of_square

end A343099.Consolidated.Cutoff

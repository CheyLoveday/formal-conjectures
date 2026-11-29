/-
A343099 — the wall-equation adapter, glued to the checked PT5 arithmetic
(swarm smx23gemu, member m2, direction d1)

This file only adds interface glue.  It identifies the local copy
`A343099.WallEq.TransportRel` with m5's `A343099.PT5.Transport` (the two
definitions are byte-identical), and then routes the wall equation of
`WallCore.lean` into every consumer that `PT5Arith.lean` already provides:

* `NoSmallSplit d`                      (`noSmallSplit_of_wall`)
* the reduced-form boundary `b = a ∨ a = c` (`boundary_of_wall`)
* "no strictly interior reduced form", in the exact `reducedForms` language
  that `A343099.SquarefreeBoundary.upper_count_forces_no_interior` consumes
  (`reducedForms_boundary_of_wall`, `no_interior_reducedForms_of_wall`)
* the sharp-interval collapse to the square condition `∃ t, t² + d = 4q²`
  (`square_of_wallSharp`).

No new mathematics, no new hypothesis: every statement has exactly the
hypotheses of the corresponding PT5 theorem, with `Transport d` replaced by the
reported wall equation.
-/
import PT5Arith
import WallCore

namespace A343099.WallEq

/-- The wall equation gives PT4's transport relation. -/
theorem transport_of_wall {d : ℕ} (hd8 : d % 8 = 3) (H : Wall d) :
    A343099.PT5.Transport d :=
  transportRel_of_wall hd8 H

/-- The wall equation without the `q ∤ k` side condition gives the transport relation. -/
theorem transport_of_wallRel {d : ℕ} (hd8 : d % 8 = 3) (H : WallRel d) :
    A343099.PT5.Transport d :=
  transportRel_of_wallRel hd8 H

/-- The `ℤ`-valued wall equation gives the transport relation. -/
theorem transport_of_wallZ {d : ℕ} (hd8 : d % 8 = 3) (H : WallZ d) :
    A343099.PT5.Transport d :=
  transportRel_of_wallZ hd8 H

/-- The sharp-interval wall equation gives `TransportSharp`. -/
theorem transportSharp_of_wallSharp {d : ℕ} (hd8 : d % 8 = 3) (H : WallSharp d) :
    A343099.PT5.TransportSharp d :=
  transportSharpRel_of_wallSharp hd8 H

/-! ## Consumers already present in `PT5Arith.lean` -/

/-- PT4.1 from the wall equation: no odd prime `q` with `4q² < d` splits `-d`. -/
theorem noSmallSplit_of_wall {d : ℕ} (hd8 : d % 8 = 3) (H : Wall d) :
    A343099.PT5.NoSmallSplit d :=
  A343099.PT5.noSmallSplit_of_transport (transport_of_wall hd8 H)

/-- PT5 from the wall equation: every integral reduced triple of discriminant
`-d` is on the boundary (`b = a` or `a = c`). -/
theorem boundary_of_wall {d : ℕ} (hsf : Squarefree d) (hd8 : d % 8 = 3) (H : Wall d)
    {a b c : ℕ} (ha0 : 0 < a) (hba : b ≤ a) (hac : a ≤ c)
    (hdisc : b ^ 2 + d = 4 * a * c) : b = a ∨ a = c :=
  A343099.PT5.boundary_of_transport hsf hd8 (transport_of_wall hd8 H) ha0 hba hac hdisc

/-- PT5 in `ℤ` language. -/
theorem canonical_boundary_of_wall {d : ℕ} (hsf : Squarefree d) (hd8 : d % 8 = 3)
    (H : Wall d) {a b c : ℤ} (ha : 0 < a) (hab : -a < b) (hba : b ≤ a) (hac : a ≤ c)
    (hD : 4 * a * c - b ^ 2 = (d : ℤ)) : b = a ∨ a = c :=
  A343099.PT5.canonical_boundary hsf hd8 (transport_of_wall hd8 H) ha hab hba hac hD

/-- **The exact input of the factor-pair count.**  Every `F ∈ reducedForms d` lies
on the boundary; this is precisely the hypothesis of
`A343099.SquarefreeBoundary.upper_count_forces_no_interior` /
`A343099.PrimeTransport.upper_count_of_boundary`. -/
theorem reducedForms_boundary_of_wall {d : ℕ} (hsf : Squarefree d) (hd8 : d % 8 = 3)
    (H : Wall d) {F : A343099.PT5.Form} (hF : F ∈ A343099.PT5.reducedForms d) :
    F.2.1 = F.1 ∨ F.1 = F.2.2 :=
  A343099.PT5.reducedForms_boundary hsf hd8 (transport_of_wall hd8 H) hF

/-- Hence: no strictly interior reduced form of discriminant `-d`. -/
theorem no_interior_reducedForms_of_wall {d : ℕ} (hsf : Squarefree d) (hd8 : d % 8 = 3)
    (H : Wall d) {a b c : ℤ} (hf : (a, b, c) ∈ A343099.PT5.reducedForms d) :
    ¬ (b < a ∧ a < c) :=
  A343099.PT5.no_interior_reducedForms hsf hd8 (transport_of_wall hd8 H) hf

/-- In the sharp interval the wall equation collapses to a square condition:
`4q² - d` is a perfect square at every odd split prime with `3q² ≤ d`. -/
theorem square_of_wallSharp {d : ℕ} (hd8 : d % 8 = 3) (H : WallSharp d) :
    ∀ (q r : ℕ), q.Prime → q % 2 = 1 → ¬ q ∣ r → q ∣ r ^ 2 + d → 3 * q ^ 2 ≤ d →
      ∃ t : ℕ, t ^ 2 + d = 4 * q ^ 2 :=
  (A343099.PT5.transportSharp_iff_sq (d := d)).mp (transportSharp_of_wallSharp hd8 H)

/-! ## Axiom audit -/

#print axioms A343099.WallEq.transport_of_wall
#print axioms A343099.WallEq.transport_of_wallRel
#print axioms A343099.WallEq.transport_of_wallZ
#print axioms A343099.WallEq.transportSharp_of_wallSharp
#print axioms A343099.WallEq.noSmallSplit_of_wall
#print axioms A343099.WallEq.boundary_of_wall
#print axioms A343099.WallEq.canonical_boundary_of_wall
#print axioms A343099.WallEq.reducedForms_boundary_of_wall
#print axioms A343099.WallEq.no_interior_reducedForms_of_wall
#print axioms A343099.WallEq.square_of_wallSharp

end A343099.WallEq

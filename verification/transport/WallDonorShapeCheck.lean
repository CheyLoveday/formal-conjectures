/-
ATK-WALL-QUALIFY-01 / semantic controls — donor-shape check.

`src/OMAStatements/S_oeis_a004432.lean` is the verbatim transcription of the two
predicate definitions of the pinned statement module (see its header).

Here the **exact type** of
`A004432Neighbors.primitive_norm_equation_of_bad_split`
(`proofs/oeis-a004432.lean`, revision
`f819bc658afbbdf8af8329decacc6335d1f13c9d`, lines 6507–6514) is written out as a
hypothesis with the real qualified predicate names, and:

* `donor_shape_check` proves that this type is *definitionally equal* to
  `A343099.WallQualify.ExternalWallSupplier` — the hypothesis the adapter takes.
  (`example : ExternalWallSupplier := ext` only elaborates if the two types are
  defeq.)
* `donor_instantiation` proves that, in a tree where the donor constant exists,
  the wall adapter is one application of it.

No proof of the external theorem is invented or assumed: `ext` is a hypothesis
throughout, and this file introduces no axiom and no `sorry`.
-/
import Mathlib
import WallSemanticAdapter
import OMAStatements.S_oeis_a004432

namespace A343099.WallQualify

set_option linter.unusedVariables false in
/-- The exact external statement type, with the pinned module's own predicate
names, as a hypothesis. -/
def DonorType : Prop :=
  ∀ {p n : ℕ} (hn : 0 < n) (h4 : ¬ 4 ∣ n)
    (hsum : OMA.S_oeis_a004432.IsSumOfThreeSquares n)
    (hbad : ¬ OMA.S_oeis_a004432.IsSumOfThreeDistinctNonzeroSquares n)
    (hp : p.Prime) (ho : 2 < p) (t : ZMod p) (ht : t ≠ 0)
    (htn : t ^ 2 + (n : ZMod p) = 0),
    ∃ k b : ℤ, (k : ZMod p) ≠ 0 ∧
      (k ^ 2 * (n : ℤ) + b ^ 2 = (p : ℤ) ^ 2 ∨
       k ^ 2 * (n : ℤ) + b ^ 2 = 2 * (p : ℤ) ^ 2 ∨
       k ^ 2 * (n : ℤ) + b ^ 2 = 4 * (p : ℤ) ^ 2)

/-- **The transcription is definitionally exact**: a proof of the pinned
theorem's type *is* a proof of the adapter's hypothesis. -/
theorem donor_shape_check : DonorType = ExternalWallSupplier := rfl

/-- The same, in application form. -/
theorem donor_shape_check' (ext : DonorType) : ExternalWallSupplier := ext

/-- **The one-line instantiation.**  In a tree that has the pinned constant, the
wall adapter consumes it directly. -/
theorem donor_instantiation (ext : DonorType) {d : ℕ} (hd8 : d % 8 = 3)
    (hbad : ¬ A343099.Representable d) : A343099.WallEq.WallZ d :=
  wallZ_of_external ext hd8 hbad

/-- The `Bad` form of the same instantiation. -/
theorem donor_instantiation_bad (ext : DonorType) {d : ℕ} (hbad : A343099.Bad d) :
    A343099.WallEq.WallZ d :=
  wallZ_of_external_bad ext hbad

#check @A343099.WallQualify.DonorType
#check @A343099.WallQualify.donor_shape_check
#check @A343099.WallQualify.donor_instantiation
#check @A343099.WallQualify.donor_instantiation_bad

#print axioms A343099.WallQualify.donor_shape_check
#print axioms A343099.WallQualify.donor_instantiation
#print axioms A343099.WallQualify.donor_instantiation_bad

end A343099.WallQualify

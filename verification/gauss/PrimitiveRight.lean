import ExceptionalArithmetic
import A343099.RepresentationPatterns
namespace A343099.ExceptionalArithmetic
open Finset
open A343099.Count

set_option maxRecDepth 100000

/-- Primitive condition on the second orientation. -/
theorem primitive_right_iff (n a b : ℕ) :
    (b, a, a) ∈ primitiveRepeatedTypes n ↔
      ((b, a, a) ∈ repeatedTypes n ∧ b.Coprime a) := by
  have hgcd : Nat.gcd b (Nat.gcd a a) = Nat.gcd b a := by simp
  simp only [primitiveRepeatedTypes, primitiveRootTypes, repeatedTypes,
    mem_filter, hgcd, Nat.coprime_iff_gcd_eq_one]
  constructor
  · intro h
    exact ⟨⟨h.1.1, h.2⟩, h.1.2⟩
  · intro h
    exact ⟨⟨h.1.1, h.2⟩, h.1.2⟩

end A343099.ExceptionalArithmetic

#print axioms A343099.ExceptionalArithmetic.primitive_right_iff

import ExceptionalArithmetic
import A343099.RepresentationPatterns
import CoprimeDistinct
import PrimitiveRight

namespace A343099.ExceptionalArithmetic

open Finset
open A343099.Count

set_option maxRecDepth 100000

/-- Orientation of an exactly-two-equal triple with the other coordinate last.
The limit 25 is the explicit box of this finite table, not a hidden universal
theorem on binary norm representations. -/
theorem repeated_left_mem_iff (n a b : ℕ) :
    (a, a, b) ∈ repeatedTypes n ↔
      1 ≤ a ∧ a ≤ b ∧ b ≤ 25 ∧ 2 * a ^ 2 + b ^ 2 = n ∧ a ≠ b := by
  have hs : a ^ 2 + a ^ 2 = 2 * a ^ 2 := by ring
  simp [repeatedTypes, rootTypes, boundedPositiveTriples, SumsTo, hs,
    ExactlyTwoEqual]
  omega

/-- The corresponding fact with the other coordinate first. -/
theorem repeated_right_mem_iff (n a b : ℕ) :
    (b, a, a) ∈ repeatedTypes n ↔
      1 ≤ b ∧ b ≤ a ∧ a ≤ 25 ∧ 2 * a ^ 2 + b ^ 2 = n ∧ a ≠ b := by
  have hs : b ^ 2 + a ^ 2 + a ^ 2 = 2 * a ^ 2 + b ^ 2 := by ring
  simp [repeatedTypes, rootTypes, boundedPositiveTriples, SumsTo, hs,
    ExactlyTwoEqual]
  omega

/-- Primitive root types add the coprimality condition explicitly. -/
theorem primitive_left_iff (n a b : ℕ) :
    (a, a, b) ∈ primitiveRepeatedTypes n ↔
      ((a, a, b) ∈ repeatedTypes n ∧ a.Coprime b) := by
  have hgcd : Nat.gcd a (Nat.gcd a b) = Nat.gcd a b := by
    rw [← Nat.gcd_assoc, Nat.gcd_self]
  simp only [primitiveRepeatedTypes, primitiveRootTypes, repeatedTypes,
    mem_filter, Nat.coprime_iff_gcd_eq_one, hgcd]
  constructor
  · intro h
    exact ⟨⟨h.1.1, h.2⟩, h.1.2⟩
  · intro h
    exact ⟨⟨h.1.1, h.2⟩, h.1.2⟩

/-- In the squarefree range `3 < n`, the positive coprime binary-norm family is
exactly the primitive repeated root family, in either coordinate orientation.
At `n = 3`, the primitive repeat is the all-equal `(1,1,1)`, explicitly kept
out of `ExactlyTwoEqual`; scaled root triples are excluded from primitive types.
-/
 theorem rset_mem_primitive_repeated_iff {a b n : ℕ} (hn : 3 < n)
    (hn627 : n ≤ 627) :
    (a, b) ∈ Rset n ↔
      ((a, a, b) ∈ primitiveRepeatedTypes n ∨
        (b, a, a) ∈ primitiveRepeatedTypes n) := by
  rw [mem_Rset]
  constructor
  · intro h
    obtain ⟨ha, hb, heq, hcop⟩ := h
    change a.Coprime b at hcop
    have hne := coprime_ne_of_three_lt hn hcop heq
    rcases le_or_gt a b with hab | hab
    · exact Or.inl ((primitive_left_iff n a b).mpr
        ⟨(repeated_left_mem_iff n a b).mpr
          ⟨ha, hab, by nlinarith [heq, hn627], heq, hne⟩, hcop⟩)
    · exact Or.inr ((primitive_right_iff n a b).mpr
        ⟨(repeated_right_mem_iff n a b).mpr
          ⟨hb, hab.le, by nlinarith [heq, hn627], heq, hne⟩,
          Nat.coprime_comm.mp hcop⟩)
  · rintro (h | h)
    · obtain ⟨hroot, hc⟩ := (primitive_left_iff n a b).mp h
      obtain ⟨ha, hab, hb25, heq, hne⟩ := (repeated_left_mem_iff n a b).mp hroot
      exact ⟨by omega, by omega, heq, hc⟩
    · obtain ⟨hroot, hc⟩ := (primitive_right_iff n a b).mp h
      obtain ⟨hb, hba, ha25, heq, hne⟩ := (repeated_right_mem_iff n a b).mp hroot
      exact ⟨by omega, by omega, heq, Nat.coprime_comm.mp hc⟩

example : (5, 3) ∈ Rset 59 := by decide +kernel
example : (1, 3, 7) ∈ distinctRootTypes 59 := by decide
#print axioms A343099.ExceptionalArithmetic.repeated_left_mem_iff
#print axioms A343099.ExceptionalArithmetic.repeated_right_mem_iff
#print axioms A343099.ExceptionalArithmetic.primitive_left_iff
#print axioms A343099.ExceptionalArithmetic.primitive_right_iff
#print axioms A343099.ExceptionalArithmetic.rset_mem_primitive_repeated_iff

end A343099.ExceptionalArithmetic

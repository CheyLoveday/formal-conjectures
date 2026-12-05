import A343099.ExceptionCounts
import A343099.RepresentationPatterns

/-!
# Finite repeated-coordinate (`B`-type) data for A343099

This is a finite continuation of `ExceptionCounts`, not a proof of Gauss's
identity or of the exception classification.  Here `D` is `(Dset n).card` and
`Bprim` is `(Rset n).card`: positive coprime solutions `(a,b)` of
`2*a^2+b^2=n`, equivalently primitive triples with repeated coordinate `a`.
For `n>3` these are exactly the primitive exactly-two-equal types.  At `n=3`
the pair `(1,1)` instead describes the all-equal type.
-/

namespace A343099.ExceptionBTypes

open Finset
open A343099.Count

set_option maxRecDepth 100000
set_option maxHeartbeats 1000000

/-- The two independently introduced repeated-coordinate finsets are literally
identical.  Thus `nCount` counts the primitive repeated-coordinate (`B`) data. -/
lemma Rset_eq_repeatedCoordSolutions (n : ℕ) :
    Rset n = repeatedCoordSolutions n := rfl

lemma Rset_card_eq_nCount (n : ℕ) : (Rset n).card = nCount n := rfl

/-- A bad integer has no all-distinct primitive positive type. -/
theorem Dset_card_eq_zero_of_bad {n : ℕ} (hb : Bad n) : (Dset n).card = 0 := by
  have hempty : Dset n = ∅ := by
    rw [← Finset.not_nonempty_iff_eq_empty]
    intro hne
    obtain ⟨p, hp⟩ := hne
    obtain ⟨h0, h1, h2, hc, hs⟩ := mem_Dset.mp hp
    have hsum : p.1 ^ 2 + p.2.1 ^ 2 + p.2.2 ^ 2 = n := hs
    obtain ⟨hox, hoy, hoz⟩ := Orbit.all_odd_of_sum_sq hsum hb.1
    exact hb.2 (hsum ▸ Orbit.repr_of_lt_odd hox hoy hoz h1 h2)
  rw [hempty]
  simp

/-- Specialization to the finite list uses only its checked forward `Bad`
verification, not the reverse classification theorem. -/
theorem Dset_card_eq_zero_of_mem_exceptions {n : ℕ} (hn : n ∈ exceptions) :
    (Dset n).card = 0 :=
  Dset_card_eq_zero_of_bad (bad_of_mem_exceptions hn)

/-- The finite reduced-form table is also a table of primitive repeated
positive solutions of `2*a^2+b^2=n`. -/
theorem hPrim_eq_Rset_card_of_mem_exceptions {n : ℕ} (hn : n ∈ exceptions) :
    hPrim n = (Rset n).card := by
  change hPrim n = nCount n
  exact ExceptionCounts.hPrim_eq_nCount_of_mem_exceptions hn

/-- On every listed exception above `3`, the finite `h=2D+Bprim` pattern holds.
This does not assert the general squarefree Gauss formula. -/
theorem hPrim_eq_two_mul_Dset_add_Rset_of_mem_exceptions {n : ℕ}
    (hn : n ∈ exceptions) (hn3 : 3 < n) :
    hPrim n = 2 * (Dset n).card + (Rset n).card := by
  rw [Dset_card_eq_zero_of_mem_exceptions hn]
  simpa using hPrim_eq_Rset_card_of_mem_exceptions hn

/-- The same definitional bridge turns the bad-case repeated-coordinate orbit
count into a count over `Rset`, with no class-number premise. -/
theorem r3prim_eq_24_mul_Rset_card_of_bad {n : ℕ} (hb : Bad n) (hn3 : 3 < n) :
    Orbit.r3prim n = 24 * (Rset n).card := by
  change Orbit.r3prim n = 24 * Orbit.nCount n
  exact Orbit.r3prim_eq_24_mul_nCount hb hn3

/-- The primitive `B`-counts at the twelve exceptions above `3`. -/
theorem Rset_card_values :
    (Rset 11).card = 1 ∧ (Rset 19).card = 1 ∧ (Rset 27).card = 1 ∧
      (Rset 43).card = 1 ∧ (Rset 51).card = 2 ∧ (Rset 67).card = 1 ∧
      (Rset 99).card = 2 ∧ (Rset 123).card = 2 ∧ (Rset 163).card = 1 ∧
      (Rset 187).card = 2 ∧ (Rset 267).card = 2 ∧ (Rset 627).card = 4 := by
  simpa only [Rset_card_eq_nCount] using ExceptionCounts.nCount_values

/-- At conductor `3` over discriminant `-3`, the imprimitive all-equal type
`(3,3,3)` contributes no `Rset` pair: the only pair is `(1,5)`. -/
theorem Rset_27 : Rset 27 = {(1, 5)} := by decide

/-- At conductor `3` over discriminant `-11`, the imprimitive `(3,3,9)` type
contributes no `Rset` pair: `(3,9)` is not coprime. -/
theorem Rset_99 : Rset 99 = {(7, 1), (5, 7)} := by decide

example : (3, 3) ∉ Rset 27 := by rw [Rset_27]; decide
example : (3, 9) ∉ Rset 99 := by rw [Rset_99]; decide

/-! A finite non-exception control: at `35`, `h=2D+Bprim` has a genuinely
all-distinct term.  Merely invoking the minimal genus count would miss that
`Bprim=0`; the Kronecker factor at either prime `5` or `7` is zero. -/

theorem hPrim_35 : hPrim 35 = 2 := by
  rw [ExceptionCounts.hPrim_eq_pair_card (by norm_num) (by norm_num)]
  decide

theorem Dset_35 : (Dset 35).card = 1 := by decide

theorem Rset_35 : (Rset 35).card = 0 := by
  change nCount 35 = 0
  rw [ExceptionCounts.nCount_eq_sol_card (by norm_num)]
  decide

theorem control_35 : hPrim 35 = 2 * (Dset 35).card + (Rset 35).card ∧
    (Rset 35).card = 0 := by
  rw [hPrim_35, Dset_35, Rset_35]
  decide

#print axioms A343099.ExceptionBTypes.Rset_card_eq_nCount
#print axioms A343099.ExceptionBTypes.hPrim_eq_two_mul_Dset_add_Rset_of_mem_exceptions
#print axioms A343099.ExceptionBTypes.r3prim_eq_24_mul_Rset_card_of_bad
#print axioms A343099.ExceptionBTypes.Rset_card_values
#print axioms A343099.ExceptionBTypes.Rset_27
#print axioms A343099.ExceptionBTypes.Rset_99
#print axioms A343099.ExceptionBTypes.control_35

end A343099.ExceptionBTypes

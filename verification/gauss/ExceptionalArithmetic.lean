import A343099.ExceptionCounts

namespace A343099.ExceptionalArithmetic

open Finset

set_option maxRecDepth 100000

/-!


Finite positive-three-square types for the arithmetic-structure discussion.
This deliberately does **not** require primitivity: imprimitive scaled triples
at 27 and 99 must also be represented in the root account. Classical Gauss /
form-class correspondences require separate compatibility assumptions.

The box `[1,25]` works for this finite table by inspection. No assertion of a
universal representation count or of Gauss's genus / class-number formula is
made from these enumerations.
-/

/-- Positive, nondecreasing root triples in the small bounding box. -/
def boundedPositiveTriples : Finset (ℕ × ℕ × ℕ) :=
  ((Icc 1 25) ×ˢ (Icc 1 25 ×ˢ Icc 1 25)).filter fun p =>
    p.1 ≤ p.2.1 ∧ p.2.1 ≤ p.2.2

def SumsTo (n : ℕ) (p : ℕ × ℕ × ℕ) : Prop :=
  p.1 ^ 2 + p.2.1 ^ 2 + p.2.2 ^ 2 = n

def AllDistinct (p : ℕ × ℕ × ℕ) : Prop :=
  p.1 < p.2.1 ∧ p.2.1 < p.2.2

def ExactlyTwoEqual (p : ℕ × ℕ × ℕ) : Prop :=
  (p.1 = p.2.1 ∧ p.1 ≠ p.2.2) ∨
    ((p.1 ≠ p.2.1) ∧ p.2.1 = p.2.2)

def AllEqual (p : ℕ × ℕ × ℕ) : Prop :=
  p.1 = p.2.1 ∧ p.2.1 = p.2.2

instance (n : ℕ) : DecidablePred (SumsTo n) := by
  unfold SumsTo
  infer_instance

instance : DecidablePred AllDistinct := by
  unfold AllDistinct
  infer_instance

instance : DecidablePred ExactlyTwoEqual := by
  unfold ExactlyTwoEqual
  infer_instance

instance : DecidablePred AllEqual := by
  unfold AllEqual
  infer_instance

def rootTypes (n : ℕ) : Finset (ℕ × ℕ × ℕ) :=
  boundedPositiveTriples.filter (fun p => decide (SumsTo n p))

def primitiveRootTypes (n : ℕ) : Finset (ℕ × ℕ × ℕ) :=
  rootTypes n |>.filter fun p => Nat.gcd p.1 (Nat.gcd p.2.1 p.2.2) = 1

def distinctRootTypes (n : ℕ) : Finset (ℕ × ℕ × ℕ) :=
  rootTypes n |>.filter (fun p => decide (AllDistinct p))

def repeatedTypes (n : ℕ) : Finset (ℕ × ℕ × ℕ) :=
  rootTypes n |>.filter (fun p => decide (ExactlyTwoEqual p))

def primitiveRepeatedTypes (n : ℕ) : Finset (ℕ × ℕ × ℕ) :=
  primitiveRootTypes n |>.filter (fun p => decide (ExactlyTwoEqual p))

/-- All thirteen exceptions have no ordered positive distinct representation
of the ordered form `x^2 + y^2 + z^2`. This is kernel finite computation and
not merely a pattern inferred from the class-number observation. -/
theorem exceptions_have_no_distinct_types :
    ([3, 11, 19, 27, 43, 51, 67, 99, 123, 163, 187, 267, 627].all
      (fun n => decide ((distinctRootTypes n).card = 0))) = true := by decide +kernel

/-- Exact complete root triples for smallest exceptional values. -/
theorem roots_three : rootTypes 3 = {(1, 1, 1)} := by decide +kernel
theorem roots_twentyseven : rootTypes 27 = {(1, 1, 5), (3, 3, 3)} := by decide +kernel
example : rootTypes 11 = {(1, 1, 3)} := by decide +kernel
example : rootTypes 19 = {(1, 3, 3)} := by decide +kernel

/-- The two examples whose repeated types need genuinely different semantics. -/
theorem roots_ninetynine : rootTypes 99 = {(1, 7, 7), (3, 3, 9), (5, 5, 7)} := by decide +kernel
theorem roots_sixtwentyseven :
    rootTypes 627 = {(1, 1, 25), (7, 7, 23), (7, 17, 17), (13, 13, 17)} := by decide +kernel

/-- Primitive form-class enumeration is not confused with the preceding
positive-root types: e.g. 27 has one primitive repeated triple and one extra
imprimitive triple, and 99 has two primitive repeated triples and one extra
imprimitive repeated triple.
-/
theorem primitive_repeated_at_twentyseven :
    (primitiveRepeatedTypes 27).card = 1 ∧
      (repeatedTypes 27).card = 1 ∧
        ((rootTypes 27).filter (fun p => decide (AllEqual p))).card = 1 := by decide +kernel

theorem primitive_repeated_at_ninetynine :
    (primitiveRepeatedTypes 99).card = 2 ∧ (repeatedTypes 99).card = 3 := by decide +kernel

/-- An actual genus-minimality countercontrol. At 35 the class number achieves
2, but B is 0 and R is 1; B is not simply the count of ambiguous classes nor a
universal `2^(ω(n)-1)` quantity. -/
theorem thirtyfive_countercontrol :
    hPrim 35 = 2 ∧ distinctRootTypes 35 = {(1, 3, 5)} ∧ repeatedTypes 35 = ∅ := by
  refine ⟨?_, ?_, ?_⟩
  · rw [ExceptionCounts.hPrim_eq_pair_card (by norm_num) (by norm_num)]
    decide
  · decide
  · decide

/-- At 59, R=B=1, matching `r_3=24*3`. The other positive type is not discarded
when explaining the meaning of R. -/
theorem fiftynine_comparison :
    hPrim 59 = 3 ∧ distinctRootTypes 59 = {(1, 3, 7)} ∧
      repeatedTypes 59 = {(3, 5, 5)} := by
  refine ⟨?_, ?_, ?_⟩
  · rw [ExceptionCounts.hPrim_eq_pair_card (by norm_num) (by norm_num)]
    decide
  · decide
  · decide

#print axioms A343099.ExceptionalArithmetic.exceptions_have_no_distinct_types
#print axioms A343099.ExceptionalArithmetic.roots_three
#print axioms A343099.ExceptionalArithmetic.roots_twentyseven
#print axioms A343099.ExceptionalArithmetic.roots_ninetynine
#print axioms A343099.ExceptionalArithmetic.roots_sixtwentyseven
#print axioms A343099.ExceptionalArithmetic.primitive_repeated_at_twentyseven
#print axioms A343099.ExceptionalArithmetic.primitive_repeated_at_ninetynine
#print axioms A343099.ExceptionalArithmetic.thirtyfive_countercontrol
#print axioms A343099.ExceptionalArithmetic.fiftynine_comparison

end A343099.ExceptionalArithmetic

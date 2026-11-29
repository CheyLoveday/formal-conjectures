import A343099.Target
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Data.Set.Card

namespace A343099

abbrev SignedTriple := ℤ × ℤ × ℤ
abbrev BinaryForm := ℕ × ℤ × ℕ

def PrimitiveTriple (n : ℕ) (v : SignedTriple) : Prop :=
  v.1 ^ 2 + v.2.1 ^ 2 + v.2.2 ^ 2 = (n : ℤ) ∧
    Nat.gcd v.1.natAbs (Nat.gcd v.2.1.natAbs v.2.2.natAbs) = 1

def ReducedPrimitiveForm (n : ℕ) (F : BinaryForm) : Prop :=
  0 < F.1 ∧ F.2.1.natAbs ≤ F.1 ∧ F.1 ≤ F.2.2 ∧
    ((F.2.1.natAbs = F.1 ∨ F.1 = F.2.2) → 0 ≤ F.2.1) ∧
    F.2.1 ^ 2 - 4 * (F.1 : ℤ) * (F.2.2 : ℤ) = -(n : ℤ) ∧
    Nat.gcd F.1 (Nat.gcd F.2.1.natAbs F.2.2) = 1

noncomputable def primitiveTripleCount (n : ℕ) : ℕ :=
  ({v : SignedTriple | PrimitiveTriple n v} : Set SignedTriple).ncard

noncomputable def reducedFormCount (n : ℕ) : ℕ :=
  ({F : BinaryForm | ReducedPrimitiveForm n F} : Set BinaryForm).ncard

/-- The Gauss formula must cover nonfundamental discriminants as well. -/
def GaussPrimitiveFormula : Prop :=
  ∀ n : ℕ, 3 < n → n % 8 = 3 → primitiveTripleCount n = 24 * reducedFormCount n

def ClassNumberAtGenusBound : Prop :=
  ∀ n : ℕ, 3 < n → Bad n → reducedFormCount n = 2 ^ (n.primeFactors.card - 1)

/-- The applied analytic estimate on the range needed by the cutoff proof. -/
def EffectiveClassNumberLowerBound : Prop :=
  ∀ d : ℕ, Squarefree d → d % 8 = 3 → 100000000 ≤ d →
    Real.sqrt (d : ℝ) / (14 * Real.log (d : ℝ)) < (reducedFormCount d : ℝ)

end A343099

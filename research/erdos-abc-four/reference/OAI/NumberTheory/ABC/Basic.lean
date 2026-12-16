module

public import Mathlib.Data.Nat.PrimeFin
public import Mathlib.Analysis.SpecialFunctions.Pow.Real

@[expose] public section

namespace OAI.NumberTheory.ABC

/-- Reference definition from the frozen ClassicalABC challenge. -/
def radical (n : ℕ) : ℕ := (Nat.primeFactors n).prod id

/-- Theorem A for ordinary positive integers, with one constant per
positive real exponent increment. -/
def Conjecture : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ K : ℝ, 0 < K ∧
    ∀ a b c : ℕ, 0 < a → 0 < b → 0 < c → a + b = c → Nat.Coprime a b →
      (c : ℝ) ≤ K * (radical (a * b * c) : ℝ) ^ (1 + ε)

end OAI.NumberTheory.ABC

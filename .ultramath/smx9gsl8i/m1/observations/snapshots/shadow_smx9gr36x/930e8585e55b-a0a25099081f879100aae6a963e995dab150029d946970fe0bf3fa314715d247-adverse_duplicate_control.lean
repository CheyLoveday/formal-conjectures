import FormalConjecturesForMathlib.Data.Nat.Full
import FormalConjecturesForMathlib.Data.Nat.Prime.Finset
import Mathlib.Tactic

-- EXPECTED FAILURE: duplicate syntax does not give three finset elements.
example : [1, 1, 2].toFinset.card = 3 := by decide

-- EXPECTED FAILURE: a two-element witness cannot satisfy the r=5 card r-2 goal.
example : ({1, 2} : Finset ℕ).card = 5 - 2 := by decide

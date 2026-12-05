import Mathlib
import Erdos939SixPlus

#check Erdos939.main
#print Erdos939.Erdos939Sums
#print axioms Erdos939.main

example : splitCoeff 6 1 0 = 40 := by decide
example : splitCoeff 7 1 0 = 70 := by decide
example : splitCoeff 8 2 0 = 1 := by decide
example : splitCoeff 8 2 1 = 111 := by decide
example : t = 1 → True := by intro; trivial

example : ¬ Set.InjOn (fun _ : ℕ => (16 : ℕ)) (↑(Finset.range 2) : Set ℕ) := by
  intro h
  have he := h (show (0 : ℕ) ∈ (Finset.range 2 : Finset ℕ) by simp)
    (show (1 : ℕ) ∈ (Finset.range 2 : Finset ℕ) by simp) rfl
  omega

-- The theorem's lower-bound premise rejects r = 4.
example : ¬ (4 ≥ 6) := by decide

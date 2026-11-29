/-
Copyright 2026 The Formal Conjectures Authors.

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

    https://www.apache.org/licenses/LICENSE-2.0

Unless required by applicable law or agreed to in writing, software
distributed under the License is distributed on an "AS IS" BASIS,
WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
See the License for the specific language governing permissions and
limitations under the License.
-/
module

public import FormalConjecturesUtil

/-!
# Sums of three distinct odd squares

The sequence lists the sums of three pairwise distinct positive odd squares in increasing order.

*References:*
- [A343099](https://oeis.org/A343099)
-/

@[expose] public section

namespace OeisA343099

/-- A number belongs to the sequence if it is a sum of three distinct positive odd squares. -/
def A (n : ℕ) : Prop :=
  ∃ a b c : ℕ, a < b ∧ b < c ∧ n = (2 * a + 1) ^ 2 + (2 * b + 1) ^ 2 + (2 * c + 1) ^ 2

/-- The first listed term, $35$, belongs to the sequence. -/
@[category test, AMS 11]
theorem a_1 : A 35 := by
  exact ⟨0, 1, 2, by decide, by decide, by decide⟩

/-- The second listed term, $59$, belongs to the sequence. -/
@[category test, AMS 11]
theorem a_2 : A 59 := by
  exact ⟨0, 1, 3, by decide, by decide, by decide⟩

/-- The third listed term, $75$, belongs to the sequence. -/
@[category test, AMS 11]
theorem a_3 : A 75 := by
  exact ⟨0, 2, 3, by decide, by decide, by decide⟩

/-- The fourth listed term, $83$, belongs to the sequence. -/
@[category test, AMS 11]
theorem a_4 : A 83 := by
  exact ⟨1, 2, 3, by decide, by decide, by decide⟩

/-- The fifth listed term, $91$, belongs to the sequence. -/
@[category test, AMS 11]
theorem a_5 : A 91 := by
  exact ⟨0, 1, 4, by decide, by decide, by decide⟩

/--
Robert Israel's classification conjecture, recorded in the comments of OEIS A343099.

"Conjecture: contains all numbers == 3 (mod 8) except 3, 11, 19, 27, 43, 51, 67, 99, 123, 163, 187,
267, 627."
-/
@[category research open, AMS 11]
theorem israel_three_odd_squares_conjecture (n : ℕ) (hn : n % 8 = 3) :
    A n ↔ n ∉ ({3, 11, 19, 27, 43, 51, 67, 99, 123, 163, 187, 267, 627} : Finset ℕ) := by
  sorry

end OeisA343099

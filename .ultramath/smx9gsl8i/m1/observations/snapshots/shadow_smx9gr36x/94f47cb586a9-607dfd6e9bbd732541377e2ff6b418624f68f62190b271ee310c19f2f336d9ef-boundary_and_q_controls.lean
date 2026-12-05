import Mathlib

/-- The split count from the frozen construction. -/
def splitCount (r : ℕ) : ℕ := r / 2 - 2

/-- The final split coefficient, using truncated natural subtraction as in the source. -/
def splitLast (r : ℕ) : ℕ := 2 * Nat.choose r 3 - Nat.choose (splitCount r) 2

-- r=6: first leg + odd j=1,5 legs + one split j=3 leg = 4 legs.
example : splitCount 6 = 1 := by decide
example : splitLast 6 = 40 := by norm_num [splitLast, splitCount, Nat.choose]
example : 1 + 2 + splitCount 6 = 6 - 2 := by decide

-- r=7: the odd j=r leg is present; there are five legs in total.
example : splitCount 7 = 1 := by decide
example : splitLast 7 = 70 := by norm_num [splitLast, splitCount, Nat.choose]
example : 1 + 3 + splitCount 7 = 7 - 2 := by decide

-- r=8: split coefficients 1 and 111 sum to 2*choose(8,3)=112.
example : splitCount 8 = 2 := by decide
example : splitLast 8 = 111 := by norm_num [splitLast, splitCount, Nat.choose]
example : 1 + 3 + splitCount 8 = 8 - 2 := by decide
example : 1 + splitLast 8 = 2 * Nat.choose 8 3 := by
  norm_num [splitLast, splitCount, Nat.choose]

-- r=9 provides the other parity at split count two and includes j=r.
example : splitCount 9 = 2 := by decide
example : splitLast 9 = 167 := by norm_num [splitLast, splitCount, Nat.choose]
example : 1 + 4 + splitCount 9 = 9 - 2 := by decide

#check Nat.exists_infinite_primes

/-- The active API supplies arbitrarily large primes. -/
lemma prime_gt_control (B : ℕ) : ∃ q : ℕ, B < q ∧ q.Prime := by
  obtain ⟨q, hBq, hq⟩ := Nat.exists_infinite_primes (B + 1)
  exact ⟨q, by omega, hq⟩

/-- If B is positive, any larger prime cannot divide B. -/
lemma prime_not_dvd_of_lt_of_pos {B q : ℕ} (hB : 0 < B) (hBq : B < q)
    (_hq : q.Prime) : ¬ q ∣ B := by
  intro hdiv
  have hqB : q ≤ B := Nat.le_of_dvd hB hdiv
  omega

example (B : ℕ) : ∃ q : ℕ, B < q ∧ q.Prime := prime_gt_control B

#print axioms prime_gt_control
#print axioms prime_not_dvd_of_lt_of_pos

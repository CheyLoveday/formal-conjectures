import Mathlib

/-!
# Counterexample to `∀ n : Nat, n % 2 = 1 → Nat.Prime (n + 1)`

Substitute the explicit witness `n = 3`.
* The antecedent holds: `3 % 2 = 1`.
* The conclusion becomes `Nat.Prime (3 + 1)`, i.e. `Nat.Prime 4`.
  This is false because `4 = 2 * 2` with `1 < 2` and `2 < 4`.
  The `norm_num` primality extension independently discharges this arithmetic.

Thus applying the original universally quantified implication at `3` yields
`Nat.Prime (3 + 1)`, contradicting the separately proved negation below.
-/

/-- The explicit witness satisfies the original antecedent. -/
theorem witness_antecedent : (3 : Nat) % 2 = 1 := by
  decide

/-- The explicit witness falsifies the original primality conclusion. -/
theorem witness_negated_primality : ¬ Nat.Prime (3 + 1) := by
  norm_num

/-- Both sides of the counterexample, packaged for the same explicit witness. -/
theorem counterexample_witness :
    ∃ n : Nat, n % 2 = 1 ∧ ¬ Nat.Prime (n + 1) := by
  exact ⟨3, witness_antecedent, witness_negated_primality⟩

/-- The original proposition, with its quantifier and implication unchanged, is false. -/
theorem original_proposition_is_false :
    ¬ (∀ n : Nat, n % 2 = 1 → Nat.Prime (n + 1)) := by
  intro h
  have h_prime : Nat.Prime (3 + 1) := h 3 witness_antecedent
  exact witness_negated_primality h_prime

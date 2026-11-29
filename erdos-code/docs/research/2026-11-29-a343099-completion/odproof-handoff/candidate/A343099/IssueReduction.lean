import A343099.Target
import Lean.Elab.Tactic.Omega
import Mathlib.Data.Fintype.Basic
import Mathlib.Tactic.NormNum

/-!
A343099 four-obligation reduction draft, 29 November 2026.
UNCOMPILED: no Lean/Lake executable was available for this source audit.
H1--H4 remain explicit obligations. This is not an unconditional solution.
The target source is pinned at OMA commit 67bdb5b869f286a4459acd597ccc87ab04a6f6de,
statement blob 6dfed3675af86c6d6841a2676fbc66831d2e4665.
Auxiliary predicates are inlined because the OMA reduction linter permits only
H1--H4 definitions. The upstream theorem is used only through its type.
-/

namespace OMA.R_oeis_a343099_R1
open OMA.S_oeis_a343099

/- Only 13³ indexed triples are considered; ordering guards reduce the
nontrivial checks to binomial(13,3)=286 triples. Ordinary `decide`, not native
code evaluation. This source has not been run in Lean. -/
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
private theorem finiteNegative :
    ∀ a b c : Fin 13, a.val < b.val → b.val < c.val →
      (2 * a.val + 1)^2 + (2 * b.val + 1)^2 + (2 * c.val + 1)^2 ∉ exceptions := by
  decide

/-- Every listed exception is at most 627, hence each odd root is at most 25;
the unbounded existential is therefore covered by the finite check. -/
private theorem exceptionsNotRepresented (n : ℕ) (hn : n ∈ exceptions) :
    ¬ IsSumThreeDistinctOddSquares n := by
  intro h
  rcases h with ⟨a, b, c, hab, hbc, heq⟩
  have hbound : n < 628 := by
    simp only [exceptions, Finset.mem_insert, Finset.mem_singleton] at hn
    omega
  have hc : c < 13 := by
    by_contra! hlarge
    have hroot : 27 ≤ 2*c+1 := by omega
    have hsq : (27 : ℕ)^2 ≤ (2*c+1)^2 := Nat.pow_le_pow_left hroot 2
    norm_num at hsq
    omega
  have ha : a < 13 := by omega
  have hb : b < 13 := by omega
  have hsum := finiteNegative ⟨a, ha⟩ ⟨b, hb⟩ ⟨c, hc⟩ hab hbc
  apply hsum
  simpa only [heq] using hn

/-- Structural counting, prime support, small split-prime obstruction, descent. -/
def H1 : Prop :=
  ∀ n : ℕ, n % 8 = 3 → ¬ IsSumThreeDistinctOddSquares n →
    ((∀ p : ℕ, Nat.Prime p → p ∣ n → p % 8 = 1 ∨ p % 8 = 3) ∧
      (∀ q : ℕ, Nat.Prime q → q % 2 = 1 → 4 * q^2 < n →
        ∀ r : ℕ, 0 < r → r < q → (r^2 + n) % q ≠ 0)) ∧
    ∃ d f : ℕ, Squarefree d ∧ n = d * f^2 ∧ 0 < f ∧ d % 8 = 3 ∧
      ¬ IsSumThreeDistinctOddSquares d ∧
      (∀ m : ℕ, m ∣ f → (d * m^2) % 8 = 3 ∧
        ¬ IsSumThreeDistinctOddSquares (d * m^2))

/-- Analytic cutoff; the effective class-number and zero-free bridges are open. -/
def H2 : Prop :=
  ∀ d : ℕ, Squarefree d → d % 8 = 3 → ¬ IsSumThreeDistinctOddSquares d →
    (∀ p : ℕ, Nat.Prime p → p ∣ d → p % 8 = 1 ∨ p % 8 = 3) →
    d < 100000000

/-- Bounded arithmetic classification; Python verification is separate evidence. -/
def H3 : Prop :=
  ∀ d : ℕ, Squarefree d → d % 8 = 3 → d < 100000000 →
    (∀ p : ℕ, Nat.Prime p → p ∣ d → p % 8 = 1 ∨ p % 8 = 3) →
    (∀ q : ℕ, Nat.Prime q → q % 2 = 1 → 4 * q^2 < d →
      ∀ r : ℕ, 0 < r → r < q → (r^2 + d) % q ≠ 0) →
    d ∈ ({3, 11, 19, 43, 51, 67, 123, 163, 187, 267, 627} : Finset ℕ)

/-- Elimination of square multipliers by fixed split primes and witnesses. -/
def H4 : Prop :=
  ∀ d f : ℕ,
    d ∈ ({3, 11, 19, 43, 51, 67, 123, 163, 187, 267, 627} : Finset ℕ) →
    0 < f →
    (∀ m : ℕ, m ∣ f →
      ((d * m^2) % 8 = 3 ∧ ¬ IsSumThreeDistinctOddSquares (d * m^2)) ∧
      (∀ p : ℕ, Nat.Prime p → p ∣ d * m^2 → p % 8 = 1 ∨ p % 8 = 3) ∧
      (∀ q : ℕ, Nat.Prime q → q % 2 = 1 → 4 * q^2 < d * m^2 →
        ∀ r : ℕ, 0 < r → r < q → (r^2 + d * m^2) % q ≠ 0)) →
    d * f^2 ∈ exceptions

theorem main : H1 → H2 → H3 → H4 →
    ∀ n : ℕ, n % 8 = 3 →
      ((∃ a b c : ℕ, a < b ∧ b < c ∧
          n = (2 * a + 1) ^ 2 + (2 * b + 1) ^ 2 + (2 * c + 1) ^ 2) ↔
        n ∉ ({3, 11, 19, 27, 43, 51, 67, 99, 123, 163, 187, 267, 627} : Finset ℕ)) := by
  intro h1 h2 h3 h4 n hn
  constructor
  · intro hrep hex
    exact exceptionsNotRepresented n hex hrep
  · intro hnot
    by_contra hbad
    rcases (h1 n hn hbad).2 with ⟨d, f, hsf, heq, hf, hd, hdbad, hsub⟩
    have hs := (h1 d hd hdbad).1
    have hbnd := h2 d hsf hd hdbad hs.1
    have hcore := h3 d hsf hd hbnd hs.1 hs.2
    apply hnot
    rw [heq]
    apply h4 d f hcore hf
    intro m hdiv
    have hm := hsub m hdiv
    exact ⟨hm, (h1 (d * m^2) hm.1 hm.2).1⟩

end OMA.R_oeis_a343099_R1

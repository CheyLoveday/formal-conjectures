/-
Catalogue signatures and predicates adapted from the Formal Conjectures
Authors (2026), Apache-2.0. The strengthened inequalities are stated separately.
This file is a downstream check. No proof module imports it.
-/
import Four

open Filter
open scoped Nat

namespace FourSpec

-- These statements spell out the functions that the target signatures use.
example (n : ℕ) : Erdos393.f n =
    sInf {m : ℕ | 1 ≤ m ∧ ∃ a : ℕ, ∃ s : Finset ℕ, s ⊆ Finset.Icc a (a + m) ∧
      a ∈ s ∧ a + m ∈ s ∧ s.prod id = n.factorial} := rfl
example : Erdos373.S =
    {(n, l) : ℕ × List ℕ | n.factorial = (l.map Nat.factorial).prod ∧
      l.Pairwise (· ≥ ·) ∧ l.headI < n - 1 ∧ ∀ a ∈ l, 1 < a} := rfl
example (r n : ℕ) : Erdos367.B r n =
    ∏ p ∈ n.factorization.support with r ≤ n.factorization p, p ^ n.factorization p := rfl
example (n : ℕ) : Nat.maxPrimeFac n = n.primeFactorsList.getLastD n := rfl
example (n : ℕ) : OAI.NumberTheory.ABC.radical n = n.primeFactors.prod id := rfl
example (n : ℕ) : ABC.radical n = OAI.NumberTheory.ABC.radical n := rfl
example (n : ℕ) : AbcConsequences.naturalRadical n = OAI.NumberTheory.ABC.radical n := rfl
example (n : ℕ) : OpenAIAbcBridge.radical n = OAI.NumberTheory.ABC.radical n := rfl
example (n : ℕ) : OpenAIAbcBridge.naturalRadical n = OAI.NumberTheory.ABC.radical n := rfl
example : OAI.NumberTheory.ABC.radical 72 = 6 := by decide +kernel

-- Proof-bearing type witnesses for odProof.
-- Classical abc signatures come from specification/ClassicalABC.lean.txt.
theorem abcFinite (ε : ℝ) (hε : 0 < ε) :
    {(a, b, c) : ℕ × ℕ × ℕ | 0 < a ∧ 0 < b ∧ 0 < c ∧ ({a, b, c} : Set ℕ).Pairwise Nat.Coprime ∧
    a + b = c ∧ (OAI.NumberTheory.ABC.radical <| a * b * c : ℝ)^(1 + ε) < c}.Finite :=
  OAI.NumberTheory.ABC.abc ε hε

theorem abcConstant (ε : ℝ) (hε : 0 < ε) : ∃ K,
    ∀ (a b c : ℕ), 0 < a → 0 < b → 0 < c → ({a, b, c} : Set ℕ).Pairwise Nat.Coprime → a + b = c →
    c < K * (OAI.NumberTheory.ABC.radical <| a * b * c : ℝ)^(1 + ε) :=
  OAI.NumberTheory.ABC.abc.variants.lt_constant_mul ε hε

theorem sharp :
    ∀ δ : ℝ, 0 < δ → ∀ᶠ n : ℕ in atTop,
      (n : ℝ) - (1 + δ) * (Real.log (n : ℝ) / Real.log 2) ≤ (Erdos393.f n : ℝ) :=
  Erdos393.sharp_span

theorem upper (n : ℕ) (hn : 3 ≤ n) : Erdos393.f n ≤ n - 2 :=
  Erdos393.f_le_sub_two n hn

theorem ratio :
    Tendsto (fun n : ℕ ↦ (Erdos393.f n : ℝ) / (n : ℝ)) atTop (nhds 1) :=
  Erdos393.span_asymptotic

theorem divergence : Tendsto Erdos393.f atTop atTop :=
  Erdos393.erdos_393

theorem fibre (m : ℕ) : {n : ℕ | Erdos393.f n = m}.Finite :=
  Erdos393.finite_level m

theorem negative : ¬ {n : ℕ | Erdos393.f n = 1}.Infinite :=
  Erdos393.not_infinitely_often_one

theorem finiteness : Set.Finite Erdos373.S :=
  Erdos373.erdos_373

theorem leading :
    ∀ δ : ℝ, 0 < δ → ∀ᶠ n : ℕ in atTop,
      (1 - δ) * ((n : ℝ) * Real.log (n : ℝ)) ≤ (Nat.maxPrimeFac (n ! + 1) : ℝ) :=
  Erdos977.factorial_leading

theorem factorial :
    Tendsto (fun n : ℕ ↦ (Nat.maxPrimeFac (n ! + 1) : ℝ) / (n : ℝ)) atTop atTop :=
  Erdos977.erdos_977.variants.factorial

theorem part_i :
    ∀ ε : ℝ, 0 < ε → ∀ ℓ : ℕ, 1 ≤ ℓ → ∀ᶠ n : ℕ in atTop,
      (Erdos367.B 2 (∏ m ∈ Finset.Icc n (n + ℓ), m) : ℝ) < (n : ℝ) ^ (2 + ε) :=
  Erdos935.erdos_935.parts.i

theorem part_ii :
    ∀ ℓ : ℕ, 2 ≤ ℓ → ∀ C : ℝ, ∃ᶠ n : ℕ in atTop,
      C * (n : ℝ) ^ 2 < ((Erdos367.B 2 (∏ m ∈ Finset.Icc n (n + ℓ), m) : ℕ) : ℝ) :=
  Erdos935.erdos_935.parts.ii

theorem part_iii :
    ∀ ℓ : ℕ, 2 ≤ ℓ → Tendsto
      (fun n : ℕ ↦ (Erdos367.B 2 (∏ m ∈ Finset.Icc n (n + ℓ), m) : ℝ) / (n : ℝ) ^ (ℓ + 1))
      atTop (nhds 0) :=
  Erdos935.erdos_935.parts.iii

theorem pell (t ℓ : ℕ) (hℓ : 2 ≤ ℓ) :
    ∃ n : ℕ, 0 < n ∧ 5 ^ (t + 2) ≤ n + 2 ∧
      5 ^ (t + 2) * n ^ 2 < Erdos367.B 2 (∏ m ∈ Finset.Icc n (n + ℓ), m) :=
  Four.Pell.witness t ℓ hℓ

-- Interior omission, strict inequalities, nontrivial lists, exact prime powers.
example : Erdos393.f 7 ≤ 2 :=
  Nat.sInf_le ⟨by norm_num, 70, {70, 72}, by decide, by decide, by decide, by decide⟩
example : (10, [7, 6]) ∈ Erdos373.S := by
  simp [Erdos373.S, List.pairwise_cons, List.headI, Nat.factorial]
example : (3, [2]) ∉ Erdos373.S := by
  simp [Erdos373.S, List.headI, Nat.factorial]
example : (1, []) ∉ Erdos373.S := by simp [Erdos373.S]
example : Nat.maxPrimeFac (4 ! + 1) = 5 := by decide +kernel
example : Erdos367.B 2 (2 * 3 * 4) = 8 := by decide +kernel
example : Erdos367.B 2 (8 * 9 * 10) = 144 := by decide +kernel

end FourSpec

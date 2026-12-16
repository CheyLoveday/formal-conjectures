import Mathlib

/-!
# From OpenAI's abc theorem to the qualitative abc inequality used in this repository

`OAIStatement` is, word for word, the statement of
`OAI.NumberTheory.ABC.abc.variants.lt_constant_mul` in `openai/math`
(`lean/ComparatorChallenges/ClassicalABC.lean`, commit 0a7d702, 12 Dec 2026), which is itself
`ABC.abc.variants.lt_constant_mul` of google-deepmind/formal-conjectures, with `radical` copied verbatim.
OpenAI's Lean library proves it (`lean/OAI/NumberTheory/ABC/Main.lean`).

`AbcWeak` says: for every `n` there is a positive natural `T` with
`c ≤ T · rad(abc)^(1 + 1/(n+1))` for all coprime `a + b = c`. It is Alpöge's `AbcInequality`
with the explicit tower constant replaced by "some constant". All results in this repository
that used Alpöge's statement only use positivity of the constant, so they hold under `AbcWeak`.
-/

namespace OpenAIAbcBridge

/-- Copied verbatim from `openai/math` (`OAI.NumberTheory.ABC.radical`). -/
def radical (n : ℕ) : ℕ := n.primeFactors.prod id

/-- The statement of `OAI.NumberTheory.ABC.abc.variants.lt_constant_mul`, word for word. -/
def OAIStatement : Prop := ∀ (ε : ℝ) (hε : 0 < ε), ∃ K,
    ∀ (a b c : ℕ), 0 < a → 0 < b → 0 < c → ({a, b, c} : Set ℕ).Pairwise Nat.Coprime → a + b = c →
    c < K * (radical <| a * b * c : ℝ)^(1 + ε)

/-- Alpöge's radical and inequality (from `statements_only/AbcInequalityRationals.lean`). -/
def naturalRadical (m : ℕ) : ℕ := ∏ p ∈ m.primeFactors, p

def NaturalInequalityAt (ε K : ℝ) : Prop :=
  ∀ a b c : ℕ, 0 < a → 0 < b → a.Coprime b → a + b = c →
    (c : ℝ) ≤ K * (naturalRadical (a * b * c) : ℝ) ^ (1 + ε)

/-- Qualitative abc in Alpöge's normalization. -/
def AbcWeak : Prop := ∀ n : ℕ, ∃ T : ℕ, 0 < T ∧ NaturalInequalityAt (1 / (n + 1)) T

lemma radical_eq (m : ℕ) : radical m = naturalRadical m := rfl

lemma pairwise_of_coprime {a b c : ℕ} (hab : a.Coprime b) (habc : a + b = c) :
    ({a, b, c} : Set ℕ).Pairwise Nat.Coprime := by
  have hac : a.Coprime c := by
    subst habc; simpa [Nat.coprime_add_self_right, Nat.Coprime] using
      (Nat.coprime_add_self_right).2 hab
  have hbc : b.Coprime c := by
    subst habc; simpa [add_comm, Nat.Coprime] using (Nat.coprime_add_self_right).2 hab.symm
  intro x hx y hy hxy
  simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hx hy
  rcases hx with rfl | rfl | rfl <;> rcases hy with rfl | rfl | rfl <;>
    first | exact absurd rfl hxy | assumption | exact Nat.Coprime.symm (by assumption)

theorem abcWeak_of_oai (h : OAIStatement) : AbcWeak := by
  intro n
  obtain ⟨K, hK⟩ := h (1 / ((n : ℝ) + 1)) (by positivity)
  refine ⟨⌈K⌉₊ + 1, Nat.succ_pos _, ?_⟩
  intro a b c ha hb hcop habc
  have hc : 0 < c := by omega
  have h1 := hK a b c ha hb hc (pairwise_of_coprime hcop habc) habc
  have hKle : K ≤ ((⌈K⌉₊ + 1 : ℕ) : ℝ) := by
    push_cast; linarith [Nat.le_ceil K]
  have hr : (0 : ℝ) ≤ (naturalRadical (a * b * c) : ℝ) ^ (1 + 1 / ((n : ℝ) + 1)) := by positivity
  rw [radical_eq] at h1
  have : (c : ℝ) < ((⌈K⌉₊ + 1 : ℕ) : ℝ) * (naturalRadical (a * b * c) : ℝ) ^ (1 + 1 / ((n : ℝ) + 1)) :=
    lt_of_lt_of_le h1 (mul_le_mul_of_nonneg_right hKle hr)
  simpa using this.le

end OpenAIAbcBridge

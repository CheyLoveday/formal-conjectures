-- Excerpt for the full part under products. Adapted from Prizmic (MIT).
import MarkPort.Erdos935

/-!
# Erdős Problem 367, part (i) for k ≤ 3, from Alpöge's abc statement

Conclusion stated exactly as `Erdos367.erdos_367.parts.i` in google-deepmind/formal-conjectures,
restricted to `k ≤ 3`. Hypothesis: `AbcStatement.AbcInequality` (Alpöge, verbatim; see `Erdos935`).

The key step is `B 2 a * B 2 b ≤ B 2 (a * b)`, which reduces the product of 2-full parts of
consecutive integers to the 2-full part of their product, i.e. to Erdős 935 (i).
-/

open Filter Real Asymptotics

namespace Erdos367Abc

open AbcStatement Erdos935Abc

/-- `g p v` is the contribution of the prime power `p^v` to `B r`. -/
def g (r p v : ℕ) : ℕ := if r ≤ v then p ^ v else 1

lemma B_eq_prod (r n : ℕ) :
    Erdos367.B r n = ∏ p ∈ n.primeFactors, g r p (n.factorization p) := by
  unfold Erdos367.B g
  rw [Finset.prod_filter, Nat.support_factorization]

lemma B_eq_prod_of_subset (r n : ℕ) {S : Finset ℕ} (hS : n.primeFactors ⊆ S) :
    Erdos367.B r n = ∏ p ∈ S, g r p (n.factorization p) := by
  rw [B_eq_prod]
  apply Finset.prod_subset hS
  intro p _ hp
  have : n.factorization p = 0 := Finsupp.notMem_support_iff.mp
    (by rwa [Nat.support_factorization])
  simp [g, this]

lemma g_mul_le (r p x y : ℕ) (hp : 1 ≤ p) : g r p x * g r p y ≤ g r p (x + y) := by
  unfold g
  by_cases hx : r ≤ x <;> by_cases hy : r ≤ y
  · rw [if_pos hx, if_pos hy, if_pos (by omega), pow_add]
  · rw [if_pos hx, if_neg hy, if_pos (by omega), mul_one]
    exact Nat.pow_le_pow_right hp (by omega)
  · rw [if_neg hx, if_pos hy, if_pos (by omega), one_mul]
    exact Nat.pow_le_pow_right hp (by omega)
  · rw [if_neg hx, if_neg hy, mul_one]
    split_ifs
    · exact Nat.one_le_pow _ _ hp
    · exact le_rfl

lemma B_mul_le (r : ℕ) {a b : ℕ} (ha : a ≠ 0) (hb : b ≠ 0) :
    Erdos367.B r a * Erdos367.B r b ≤ Erdos367.B r (a * b) := by
  set S := (a * b).primeFactors
  have hSa : a.primeFactors ⊆ S := Nat.primeFactors_mono (dvd_mul_right a b) (mul_ne_zero ha hb)
  have hSb : b.primeFactors ⊆ S := Nat.primeFactors_mono (dvd_mul_left b a) (mul_ne_zero ha hb)
  rw [B_eq_prod_of_subset r a hSa, B_eq_prod_of_subset r b hSb, B_eq_prod r (a * b),
    ← Finset.prod_mul_distrib, Nat.factorization_mul ha hb]
  apply Finset.prod_le_prod'
  intro p hp
  simpa using g_mul_le r p (a.factorization p) (b.factorization p)
    (Nat.prime_of_mem_primeFactors hp).one_lt.le

lemma one_le_B (r n : ℕ) : 1 ≤ Erdos367.B r n := by
  rw [B_eq_prod]
  apply Finset.one_le_prod'
  intro p hp
  unfold g
  split_ifs
  · exact Nat.one_le_pow _ _ (Nat.prime_of_mem_primeFactors hp).pos
  · exact le_rfl

lemma prod_B_le_B_prod (r : ℕ) (s : Finset ℕ) (hs : ∀ m ∈ s, m ≠ 0) :
    ∏ m ∈ s, Erdos367.B r m ≤ Erdos367.B r (∏ m ∈ s, m) := by
  induction s using Finset.induction_on with
  | empty => simp [Erdos367.B]
  | insert a s has ih =>
    rw [Finset.prod_insert has, Finset.prod_insert has]
    have ha : a ≠ 0 := hs a (Finset.mem_insert_self a s)
    have hs' : ∀ m ∈ s, m ≠ 0 := fun m hm => hs m (Finset.mem_insert_of_mem hm)
    have hprod : ∏ m ∈ s, m ≠ 0 := Finset.prod_ne_zero_iff.mpr hs'
    calc Erdos367.B r a * ∏ m ∈ s, Erdos367.B r m
        ≤ Erdos367.B r a * Erdos367.B r (∏ m ∈ s, m) := Nat.mul_le_mul_left _ (ih hs')
      _ ≤ Erdos367.B r (a * ∏ m ∈ s, m) := B_mul_le r ha hprod

end Erdos367Abc

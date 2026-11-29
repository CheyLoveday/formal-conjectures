import FiniteConvolution
import Mathlib.Algebra.BigOperators.Group.Finset.Sigma
import Mathlib.Data.Nat.Sqrt

namespace A343099.FiniteHyperbola

open scoped BigOperators

private def pairs (N : ℕ) : Finset (ℕ × ℕ) :=
  (Finset.Icc 1 N ×ˢ Finset.Icc 1 N).filter (fun p => p.1*p.2 ≤ N)

private theorem mem_pairs {N : ℕ} {p : ℕ × ℕ} :
    p ∈ pairs N ↔ 0 < p.1 ∧ 0 < p.2 ∧ p.1*p.2 ≤ N := by
  simp only [pairs, Finset.mem_filter, Finset.mem_product, Finset.mem_Icc]
  constructor
  · exact fun ⟨⟨⟨h1,_⟩,⟨h2,_⟩⟩,h⟩ => ⟨h1,h2,h⟩
  · intro ⟨h1,h2,h⟩
    exact ⟨⟨⟨h1, (Nat.le_mul_of_pos_right _ h2).trans h⟩,
      ⟨h2, (Nat.le_mul_of_pos_left _ h1).trans h⟩⟩, h⟩

private theorem grouped_by_product {R : Type*} [AddCommMonoid R]
    (W : ℕ → ℕ → R) (N : ℕ) :
    (∑ n ∈ Finset.Icc 1 N, ∑ p ∈ n.divisorsAntidiagonal, W p.1 p.2) =
      ∑ p ∈ pairs N, W p.1 p.2 := by
  rw [Finset.sum_sigma']
  apply Finset.sum_bij (fun t _ => t.2)
  · intro t ht
    obtain ⟨htN,htP⟩ := Finset.mem_sigma.mp ht
    exact mem_pairs.mpr ⟨Nat.pos_of_ne_zero (Nat.left_ne_zero_of_mem_divisorsAntidiagonal htP),
      Nat.pos_of_ne_zero (Nat.right_ne_zero_of_mem_divisorsAntidiagonal htP),
      (Nat.mem_divisorsAntidiagonal.mp htP).1.le.trans (Finset.mem_Icc.mp htN).2⟩
  · intro s hs t ht he
    have hs' := (Nat.mem_divisorsAntidiagonal.mp (Finset.mem_sigma.mp hs).2).1
    have ht' := (Nat.mem_divisorsAntidiagonal.mp (Finset.mem_sigma.mp ht).2).1
    exact Sigma.ext (hs'.symm.trans ((congrArg (fun p : ℕ × ℕ => p.1*p.2) he).trans ht'))
      (heq_of_eq he)
  · intro p hp
    obtain ⟨h1,h2,h⟩ := mem_pairs.mp hp
    have hp0 := Nat.mul_pos h1 h2
    exact ⟨⟨p.1*p.2,p⟩, Finset.mem_sigma.mpr
      ⟨Finset.mem_Icc.mpr ⟨hp0,h⟩, Nat.mem_divisorsAntidiagonal.mpr ⟨rfl,hp0.ne'⟩⟩, rfl⟩
  · intros
    rfl

/-- Finite weighted hyperbola decomposition at any two admissible cuts. -/
theorem sum_divisor_weights {R : Type*} [AddCommMonoid R]
    (W : ℕ → ℕ → R) {N U V : ℕ} (hcut : N < (U+1)*(V+1)) :
    (∑ n ∈ Finset.Icc 1 N, ∑ m ∈ n.divisors, W m (n / m)) =
      (∑ m ∈ Finset.Icc 1 U, ∑ j ∈ Finset.Icc 1 (N / m), W m j) +
      ∑ j ∈ Finset.Icc 1 V, ∑ m ∈ Finset.Ioc U (N / j), W m j := by
  simp_rw [← Nat.sum_divisorsAntidiagonal W]
  rw [grouped_by_product]
  rw [← Finset.sum_filter_add_sum_filter_not (pairs N) (fun p => p.1 ≤ U)]
  congr 1
  · apply Finset.sum_finset_product'
    intro p
    rw [Finset.mem_filter, mem_pairs, Finset.mem_Icc, Finset.mem_Icc]
    constructor
    · exact fun ⟨⟨h1,h2,h⟩,hU⟩ =>
        ⟨⟨h1,hU⟩,⟨h2,(Nat.le_div_iff_mul_le h1).mpr (by simpa [mul_comm] using h)⟩⟩
    · intro ⟨⟨h1,hU⟩,⟨h2,h⟩⟩
      exact ⟨⟨h1,h2,by simpa [mul_comm] using (Nat.le_div_iff_mul_le h1).mp h⟩,hU⟩
  · apply Finset.sum_finset_product_right'
    intro p
    rw [Finset.mem_filter, mem_pairs, Finset.mem_Icc, Finset.mem_Ioc]
    constructor
    · intro ⟨⟨h1,h2,h⟩,hU⟩
      have hV : p.2 ≤ V := by
        by_contra! hV
        exact (not_le_of_gt hcut) ((Nat.mul_le_mul (by omega) (by omega)).trans h)
      exact ⟨⟨h2,hV⟩,⟨by omega,(Nat.le_div_iff_mul_le h2).mpr h⟩⟩
    · intro ⟨⟨h2,_⟩,⟨hU,h⟩⟩
      exact ⟨⟨by omega,h2,(Nat.le_div_iff_mul_le h2).mp h⟩,by omega⟩

theorem partialCoeff_eq (f : ℕ → ℤ) {N U V : ℕ} (hcut : N < (U+1)*(V+1)) :
    FiniteConvolution.partialCoeff f N =
      (∑ m ∈ Finset.Icc 1 U, (N / m : ℕ) * f m) +
        ∑ j ∈ Finset.Icc 1 V, ∑ m ∈ Finset.Ioc U (N / j), f m := by
  have h := sum_divisor_weights (fun m _ => f m) hcut
  simpa [FiniteConvolution.partialCoeff, FiniteConvolution.coeff, Nat.card_Icc, nsmul_eq_mul] using h

theorem sum_divisor_weights_sqrt {R : Type*} [AddCommMonoid R]
    (W : ℕ → ℕ → R) (N : ℕ) :
    (∑ n ∈ Finset.Icc 1 N, ∑ m ∈ n.divisors, W m (n / m)) =
      (∑ m ∈ Finset.Icc 1 N.sqrt, ∑ j ∈ Finset.Icc 1 (N / m), W m j) +
      ∑ j ∈ Finset.Icc 1 N.sqrt, ∑ m ∈ Finset.Ioc N.sqrt (N / j), W m j :=
  sum_divisor_weights W ((Nat.sqrt_lt).mp (Nat.lt_succ_self N.sqrt))

def partialFirst (f : ℕ → ℤ) (N : ℕ) : ℤ := ∑ m ∈ Finset.Icc 1 N, f m

private theorem sum_Ioc_eq_sub (f : ℕ → ℤ) {U H : ℕ} (hle : U ≤ H) :
    (∑ m ∈ Finset.Ioc U H, f m) = partialFirst f H - partialFirst f U := by
  have hdis : Disjoint (Finset.Icc 1 U) (Finset.Ioc U H) := by
    apply Finset.disjoint_left.mpr
    intro m h1 h2
    exact (not_lt_of_ge (Finset.mem_Icc.mp h1).2) (Finset.mem_Ioc.mp h2).1
  have hunion : Finset.Icc 1 U ∪ Finset.Ioc U H = Finset.Icc 1 H := by
    ext m
    simp only [Finset.mem_union, Finset.mem_Icc, Finset.mem_Ioc]
    omega
  have h := Finset.sum_union (f := f) hdis
  rw [hunion] at h
  unfold partialFirst
  omega

/-- The unweighted form includes the overlap exactly once. -/
theorem partialCoeff_sub_overlap (f : ℕ → ℤ) {N U V : ℕ}
    (hrect : U*V ≤ N) (hcut : N < (U+1)*(V+1)) :
    FiniteConvolution.partialCoeff f N =
      (∑ m ∈ Finset.Icc 1 U, (N / m : ℕ) * f m) +
        (∑ j ∈ Finset.Icc 1 V, partialFirst f (N / j)) - (V : ℤ) * partialFirst f U := by
  have hsum :
      (∑ j ∈ Finset.Icc 1 V, ∑ m ∈ Finset.Ioc U (N / j), f m) =
        (∑ j ∈ Finset.Icc 1 V, (partialFirst f (N / j) - partialFirst f U)) := by
    apply Finset.sum_congr rfl
    intro j hj
    obtain ⟨hj0,hjV⟩ := Finset.mem_Icc.mp hj
    exact sum_Ioc_eq_sub f ((Nat.le_div_iff_mul_le hj0).mpr ((Nat.mul_le_mul_left U hjV).trans hrect))
  rw [partialCoeff_eq f hcut, hsum, Finset.sum_sub_distrib, Finset.sum_const,
    Nat.card_Icc, show V+1-1 = V by omega, nsmul_eq_mul, add_sub_assoc]

#print axioms partialCoeff_sub_overlap
#print axioms sum_divisor_weights
#print axioms partialCoeff_eq
#print axioms sum_divisor_weights_sqrt

end A343099.FiniteHyperbola

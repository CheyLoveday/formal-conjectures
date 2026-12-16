import JSP324.Direct.Span
import Mathlib.NumberTheory.SumPrimeReciprocals
import Mathlib.Data.Nat.Totient

/-!
An elementary sieve for the omitted factors of a factorial.
The prime-wise cancellation adapts Peilin Liu's even count (Apache-2.0).
The modulus is chosen before the endpoint tends to infinity.
-/

open Finset Filter
open scoped Nat
namespace Erdos393

/-- Euler's product and divergence of the prime reciprocal sum. -/
lemma sieve_modulus (k : ℕ) : ∃ q : ℕ, 0 < q ∧ k * q.totient ≤ q := by
  obtain ⟨s,hs⟩ : ∃ s : Finset Nat.Primes, (k:ℝ) < ∑ p ∈ s, 1 / (p.val:ℝ) := by
    by_contra! h
    exact Nat.Primes.not_summable_one_div (summable_of_sum_le (fun p => by
      change 0 ≤ 1 / (p.val:ℝ)
      positivity) h)
  let q := ∏ p ∈ s, p.val
  have hq : 0 < q := prod_pos fun p _ => p.property.pos
  refine ⟨q,hq,?_⟩
  have hsub : s.image (fun p : Nat.Primes => p.val) ⊆ q.primeFactors := by
    intro p hp
    obtain ⟨p,hmem,rfl⟩ := mem_image.mp hp
    exact Nat.mem_primeFactors.mpr ⟨p.property,dvd_prod_of_mem _ hmem,hq.ne'⟩
  have hsum : (k:ℝ) ≤ ∑ p ∈ q.primeFactors, (p:ℝ)⁻¹ := by
    refine hs.le.trans ?_
    simp only [one_div]
    refine le_trans ?_ (sum_le_sum_of_subset_of_nonneg hsub (by intros; positivity))
    exact (sum_image (s := s) (g := fun p : Nat.Primes => p.val) (f := fun i : ℕ => (i:ℝ)⁻¹)
      (by exact Subtype.val_injective.injOn)).symm.le
  have hprod : (q.totient:ℝ) ≤ (q:ℝ) * Real.exp (-(k:ℝ)) := by
    have he := Nat.totient_eq_mul_prod_factors q
    have hR := congrArg (fun x : ℚ => (x:ℝ)) he
    push_cast at hR
    rw [hR]
    apply mul_le_mul_of_nonneg_left _ (by positivity)
    refine le_trans ?_ (Real.exp_le_exp.mpr (neg_le_neg hsum))
    rw [← sum_neg_distrib, Real.exp_sum]
    apply prod_le_prod₀
    · intro p hp
      have h : (1 : ℝ) ≤ p := by exact_mod_cast (Nat.mem_primeFactors.mp hp).1.one_le
      exact sub_nonneg.mpr (inv_le_one_of_one_le₀ h)
    · intro p _
      linarith [Real.add_one_le_exp (-(p:ℝ)⁻¹)]
  have hfinal : (k:ℝ) * (q.totient:ℝ) ≤ q := by
    rw [Real.exp_neg, ← div_eq_mul_inv, le_div_iff₀ (by positivity)] at hprod
    rw [mul_comm]
    exact (mul_le_mul_of_nonneg_left (by linarith [Real.add_one_le_exp (k:ℝ)] :
      (k:ℝ) ≤ Real.exp k) (by positivity)).trans hprod
  exact_mod_cast hfinal

lemma full_interval {a D : ℕ} (ha : 0 < a) :
    (∏ i ∈ Icc a (a+D), i) = (D+1)! * (a+D).choose (D+1) := by
  have he : Icc a (a+D) = (range (D+1)).image (fun i => a+i) := by
    ext x
    simp only [mem_Icc,mem_image,mem_range]
    constructor
    · intro h
      exact ⟨x-a,by omega,by omega⟩
    · rintro ⟨i,hi,rfl⟩
      omega
  rw [he, prod_image (add_right_injective a).injOn, ← Nat.ascFactorial_eq_prod_range]
  have h := Nat.ascFactorial_eq_factorial_mul_choose (a-1) (D+1)
  rwa [show a-1+1 = a by omega, show a-1+(D+1) = a+D by omega] at h

lemma prime_omissions {n a D : ℕ} (ha : 0 < a) (hD : D+1 ≤ n)
    {S : Finset ℕ} (hs : S ⊆ Icc a (a+D)) (hp : ∏ i ∈ S, i = n !)
    {p : ℕ} (hpr : p.Prime) :
    ((Icc a (a+D) \ S).filter (fun i => p ∣ i)).card ≤ Nat.log 2 (a+D) := by
  let E := (Icc a (a+D) \ S).filter (fun i => p ∣ i)
  have hd : p ^ E.card ∣ ∏ i ∈ Icc a (a+D) \ S, i := by
    have h : (∏ _i ∈ E, p) ∣ ∏ i ∈ E, i :=
      prod_dvd_prod_of_dvd _ _ (fun i hi => (mem_filter.mp hi).2)
    rw [prod_const] at h
    exact h.trans (prod_dvd_prod_of_subset _ _ _ (filter_subset _ _))
  have hq : p ^ E.card ∣ (a+D).choose (D+1) := by
    apply (Nat.mul_dvd_mul_iff_left (Nat.factorial_pos (D+1))).mp
    have ht := prod_sdiff (f := fun j => j) hs
    rw [hp, mul_comm, full_interval ha] at ht
    exact (mul_dvd_mul (Nat.factorial_dvd_factorial hD) hd).trans (dvd_of_eq ht)
  have hne : (a+D).choose (D+1) ≠ 0 := (Nat.choose_pos (by omega)).ne'
  have h := ((Nat.factorization_le_iff_dvd (pow_ne_zero _ hpr.ne_zero) hne).mpr hq) p
  rw [Nat.factorization_pow_self hpr] at h
  apply Nat.le_log_of_pow_le (by decide : 1 < 2)
  exact (Nat.pow_le_pow_left hpr.two_le E.card).trans
    ((Nat.pow_le_pow_right hpr.pos h).trans (Nat.pow_factorization_choose_le (by omega)))

lemma sieved_count {n a D : ℕ} (ha : 0 < a) (hD : D+1 ≤ n)
    {S : Finset ℕ} (hs : S ⊆ Icc a (a+D)) (hp : ∏ i ∈ S, i = n !)
    {q : ℕ} (hq : 0 < q) :
    D+1 ≤ S.card + q.primeFactors.card * Nat.log 2 (a+D) + (n/q+1) * q.totient := by
  let E (p : ℕ) := (Icc a (a+D) \ S).filter (fun i => p ∣ i)
  let T (j : ℕ) := (Ico (a+q*j) (a+q*j+q)).filter q.Coprime
  have hc : Icc a (a+D) ⊆ S ∪ q.primeFactors.biUnion E ∪ (range (n/q+1)).biUnion T := by
    intro x hx
    by_cases h : x ∈ S
    · exact mem_union.mpr (.inl (mem_union.mpr (.inl h)))
    by_cases hcop : q.Coprime x
    · obtain ⟨hl,hu⟩ := mem_Icc.mp hx
      have hj := Nat.div_le_div_right (c := q) (show x-a ≤ n by omega)
      refine mem_union.mpr (.inr (mem_biUnion.mpr ⟨(x-a)/q, mem_range.mpr (by omega),
        mem_filter.mpr ⟨mem_Ico.mpr ?_, hcop⟩⟩))
      have := Nat.mod_add_div (x-a) q
      have := Nat.mod_lt (x-a) hq
      omega
    · obtain ⟨p,hh,hq',hx'⟩ := Nat.Prime.not_coprime_iff_dvd.mp hcop
      exact mem_union.mpr (.inl (mem_union.mpr (.inr (mem_biUnion.mpr
        ⟨p,Nat.mem_primeFactors.mpr ⟨hh,hq',hq.ne'⟩,mem_filter.mpr ⟨mem_sdiff.mpr ⟨hx,h⟩,hx'⟩⟩))))
  have hE : (q.primeFactors.biUnion E).card ≤ q.primeFactors.card * Nat.log 2 (a+D) := by
    refine card_biUnion_le.trans ?_
    simpa using (sum_le_sum (s := q.primeFactors) (f := fun p => (E p).card)
      (g := fun _ => Nat.log 2 (a+D)) fun p h =>
        prime_omissions ha hD hs hp (Nat.mem_primeFactors.mp h).1)
  have hT : ((range (n/q+1)).biUnion T).card ≤ (n/q+1) * q.totient := by
    refine card_biUnion_le.trans ?_
    simp [T,Nat.filter_coprime_Ico_eq_totient]
  rw [← show (Icc a (a+D)).card = D+1 by rw [Nat.card_Icc]; omega]
  exact (card_le_card hc).trans ((card_union_le _ _).trans
    (Nat.add_le_add ((card_union_le _ _).trans (Nat.add_le_add_left hE _)) hT))

end Erdos393

import A343099.Target
import Mathlib

/-!
# Density for the single-circle prime count

The count uses the real multiplicity `(3/5) * 2^ω(d)`. Prime support bounds
the cost of small factors. The two numerical comparisons are at `2^34`
and `2^36`, with the second comparison propagating to every larger prime
count. See research/a343099/PRIME_MASS_SECOND_PASS_2026-12-01.md, section 2.
-/

namespace A343099.PrimeMass

open Finset
open scoped BigOperators

/-- Multiplicity passed to the prime-mass comparison after packing the
single radius-two circle. -/
noncomputable def scaledMultiplicity (d : ℕ) : ℝ := (3 / 5 : ℝ) * 2 ^ d.primeFactors.card

private def smallEligiblePrimes : Finset ℕ := {3, 11, 17, 19, 41, 43, 59}

private theorem small_eligible_complete :
    ∀ p : Fin 64, p.val.Prime → (p.val % 8 = 1 ∨ p.val % 8 = 3) →
      p.val ∈ smallEligiblePrimes := by
  decide +kernel

private theorem small_eligible_upper :
    ∀ p ∈ smallEligiblePrimes, p ≤ 64 := by
  intro p hp
  simp only [smallEligiblePrimes, mem_insert, mem_singleton] at hp
  omega

private theorem small_eligible_product :
    64 ^ smallEligiblePrimes.card ≤ 4096 * ∏ p ∈ smallEligiblePrimes, p := by
  decide +kernel

/-- Distinct eligible prime factors below 64 incur a total loss at most
4096. Factors at least 64 each pay for one factor 64. -/
private theorem prime_support_product {d : ℕ} (hd : 0 < d) (hsupport : PrimeSupport d) :
    64 ^ d.primeFactors.card ≤ 4096 * d := by
  let primes := d.primeFactors
  let small := primes.filter (· < 64)
  have hsmall : small ⊆ primes := filter_subset _ _
  have heligible : small ⊆ smallEligiblePrimes := by
    intro p hp
    obtain ⟨hmem, hlt⟩ := mem_filter.mp hp
    have hprime := Nat.prime_of_mem_primeFactors hmem
    exact small_eligible_complete ⟨p, hlt⟩ hprime
      (hsupport p hprime (Nat.dvd_of_mem_primeFactors hmem))
  have hcomplement :
      ∏ p ∈ smallEligiblePrimes \ small, p ≤ 64 ^ (smallEligiblePrimes \ small).card := by
    rw [← Finset.prod_const]
    exact prod_le_prod fun p hp => small_eligible_upper p (mem_sdiff.mp hp).1
  have hsmallProduct : 64 ^ small.card ≤ 4096 * ∏ p ∈ small, p := by
    have hpad :
        64 ^ small.card * 64 ^ (smallEligiblePrimes \ small).card ≤
          (4096 * ∏ p ∈ small, p) * 64 ^ (smallEligiblePrimes \ small).card := calc
      _ = 64 ^ smallEligiblePrimes.card := by
        rw [← pow_add, add_comm, card_sdiff_add_card_eq_card heligible]
      _ ≤ 4096 * ∏ p ∈ smallEligiblePrimes, p := small_eligible_product
      _ = (4096 * ∏ p ∈ small, p) * ∏ p ∈ smallEligiblePrimes \ small, p := by
        rw [mul_assoc, mul_comm (∏ p ∈ small, p), prod_sdiff heligible]
      _ ≤ _ := Nat.mul_le_mul_left _ hcomplement
    exact Nat.le_of_mul_le_mul_right hpad (by positivity)
  have hlargeProduct : 64 ^ (primes \ small).card ≤ ∏ p ∈ primes \ small, p := by
    rw [← Finset.prod_const]
    apply prod_le_prod
    intro p hp
    obtain ⟨hmem, hnotSmall⟩ := mem_sdiff.mp hp
    exact le_of_not_gt fun hlt => hnotSmall (mem_filter.mpr ⟨hmem, hlt⟩)
  change 64 ^ primes.card ≤ 4096 * d
  calc
    _ = 64 ^ (primes \ small).card * 64 ^ small.card := by
      rw [← pow_add, card_sdiff_add_card_eq_card hsmall]
    _ ≤ (∏ p ∈ primes \ small, p) * (4096 * ∏ p ∈ small, p) :=
      Nat.mul_le_mul hlargeProduct hsmallProduct
    _ = 4096 * ∏ p ∈ primes, p := by rw [mul_left_comm, prod_sdiff hsmall]
    _ ≤ 4096 * d := Nat.mul_le_mul_left _ (Nat.le_of_dvd hd d.prod_primeFactors_dvd)

/-- If the logarithmic budget holds at `2^(2*a)`, it holds for every
greater radicand at the same multiplicity. -/
private theorem density_from_power {d a : ℕ} {m : ℝ} (ha : 17 ≤ a)
    (hd : 2 ^ (2 * a) ≤ d) (hm : 0 ≤ m)
    (hend : 64 * m * ((2 + 2 * (a : ℝ)) * (7 / 10)) ≤ (2 : ℝ) ^ a) :
    64 * m * Real.log (4 * (d : ℝ)) ≤ Real.sqrt d := by
  let base : ℝ := 2 ^ a
  let ratio : ℝ := Real.sqrt d / base
  have hbase : 0 < base := by dsimp [base]; positivity
  have hdLower : (2 : ℝ) ^ (2 * a) ≤ (d : ℝ) := by exact_mod_cast hd
  have hdPos : 0 < (d : ℝ) := (by positivity : 0 < (2 : ℝ) ^ (2 * a)).trans_le hdLower
  have hbaseSq : base ^ 2 ≤ (d : ℝ) := by
    simpa only [base, pow_mul] using (show (2 : ℝ) ^ (a * 2) ≤ (d : ℝ) by
      rwa [Nat.mul_comm a 2])
  have hbaseLe : base ≤ Real.sqrt d := Real.le_sqrt_of_sq_le hbaseSq
  have hratio : 1 ≤ ratio := by
    dsimp [ratio]
    exact (le_div_iff₀ hbase).mpr (by simpa using hbaseLe)
  have hratioPos : 0 < ratio := zero_lt_one.trans_le hratio
  have hrecompose : base * ratio = Real.sqrt d := by
    dsimp [ratio]
    field_simp [hbase.ne']
  have hproduct : 4 * (d : ℝ) = (4 * base ^ 2) * ratio ^ 2 := calc
    _ = 4 * (base * ratio) ^ 2 := by rw [hrecompose, Real.sq_sqrt hdPos.le]
    _ = _ := by ring
  have hlogFour : Real.log 4 = 2 * Real.log 2 := by
    rw [show (4 : ℝ) = 2 ^ 2 by norm_num, Real.log_pow] <;> norm_num
  have hlogBase : Real.log (4 * base ^ 2) = (2 + 2 * (a : ℝ)) * Real.log 2 := by
    rw [Real.log_mul (by norm_num : (4 : ℝ) ≠ 0) (pow_ne_zero _ hbase.ne'),
      hlogFour, Real.log_pow]
    dsimp [base]
    rw [Real.log_pow]
    push_cast <;> ring
  have haReal : (17 : ℝ) ≤ a := by exact_mod_cast ha
  have hlogLower : 2 ≤ Real.log (4 * base ^ 2) := by
    rw [hlogBase]
    calc
      (2 : ℝ) ≤ (2 + 2 * 17) * (69 / 100) := by norm_num
      _ ≤ (2 + 2 * (a : ℝ)) * Real.log 2 :=
        mul_le_mul (by linarith) (by linarith [Real.log_two_gt_d9]) (by norm_num)
          (by positivity)
  have hlogUpper : Real.log (4 * base ^ 2) ≤ (2 + 2 * (a : ℝ)) * (7 / 10) := by
    rw [hlogBase]
    exact mul_le_mul_of_nonneg_left (by linarith [Real.log_two_lt_d9]) (by positivity)
  have hscale : Real.log (4 * (d : ℝ)) ≤ ratio * Real.log (4 * base ^ 2) := by
    rw [hproduct, Real.log_mul (by positivity) (pow_ne_zero _ hratioPos.ne'), Real.log_pow]
    have hlogRatio := Real.log_le_sub_one_of_pos hratioPos
    have hfirst : Real.log (4 * base ^ 2) + (2 : ℝ) * Real.log ratio ≤
        Real.log (4 * base ^ 2) + 2 * (ratio - 1) :=
      add_le_add le_rfl (mul_le_mul_of_nonneg_left hlogRatio (by norm_num))
    have hsecond : Real.log (4 * base ^ 2) + 2 * (ratio - 1) ≤
        ratio * Real.log (4 * base ^ 2) := by
      calc
        _ = ratio * Real.log (4 * base ^ 2) -
            (ratio - 1) * (Real.log (4 * base ^ 2) - 2) := by ring
        _ ≤ _ := sub_le_self _ (mul_nonneg (sub_nonneg.mpr hratio) (sub_nonneg.mpr hlogLower))
    simpa only [Nat.cast_ofNat] using hfirst.trans hsecond
  calc
    _ ≤ (64 * m) * (ratio * Real.log (4 * base ^ 2)) :=
      mul_le_mul_of_nonneg_left hscale (by positivity)
    _ = (64 * m * Real.log (4 * base ^ 2)) * ratio := by ring
    _ ≤ (64 * m * ((2 + 2 * (a : ℝ)) * (7 / 10))) * ratio :=
      mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left hlogUpper (by positivity))
        hratioPos.le
    _ ≤ base * ratio := mul_le_mul_of_nonneg_right hend hratioPos.le
    _ = _ := hrecompose

private theorem exponent_linear_le_geometric (j : ℕ) :
    (38 : ℝ) + 6 * (j : ℝ) ≤ 38 * 4 ^ j := by
  induction j with
  | zero => norm_num
  | succ j ih =>
    have hone : (1 : ℝ) ≤ 4 ^ j := one_le_pow₀ (by norm_num)
    rw [Nat.cast_succ, pow_succ]
    nlinarith only [ih, hone]

/-- The density premise of the prime-mass theorem at the revised cutoff. -/
theorem density_bound {d : ℕ} (hcut : 2 ^ 34 ≤ d) (hsupport : PrimeSupport d) :
    64 * scaledMultiplicity d * Real.log (4 * (d : ℝ)) ≤ Real.sqrt d := by
  have hmult : 0 ≤ scaledMultiplicity d := by unfold scaledMultiplicity; positivity
  by_cases hfew : d.primeFactors.card ≤ 7
  · have hpowNat := Nat.pow_le_pow_right (show 0 < (2 : ℕ) by decide) hfew
    have hpow : (2 : ℝ) ^ d.primeFactors.card ≤ 2 ^ 7 := by exact_mod_cast hpowNat
    refine density_from_power (a := 17) (by decide) hcut hmult ?_
    unfold scaledMultiplicity
    calc
      _ ≤ 64 * ((3 / 5 : ℝ) * (2 : ℝ) ^ 7) * ((2 + 2 * (17 : ℝ)) * (7 / 10)) := by
        exact mul_le_mul_of_nonneg_right
          (mul_le_mul_of_nonneg_left
            (mul_le_mul_of_nonneg_left hpow (by norm_num)) (by norm_num)) (by norm_num)
      _ ≤ _ := by norm_num
  · let j := d.primeFactors.card - 8
    have hcount : d.primeFactors.card = 8 + j := by dsimp [j]; omega
    have hdPos : 0 < d := lt_of_lt_of_le (by decide : 0 < 2 ^ 34) hcut
    have hprod := prime_support_product hdPos hsupport
    have hbaseNat : 2 ^ (2 * (18 + 3 * j)) ≤ d := by
      have hpad : 2 ^ (2 * (18 + 3 * j)) * 4096 ≤ 4096 * d := calc
        _ = 2 ^ (2 * (18 + 3 * j) + 12) := by rw [pow_add]; norm_num
        _ = 2 ^ (6 * d.primeFactors.card) := by
          rw [show 2 * (18 + 3 * j) + 12 = 6 * d.primeFactors.card by omega]
        _ = 64 ^ d.primeFactors.card := by rw [pow_mul]; norm_num
        _ ≤ _ := hprod
      exact Nat.le_of_mul_le_mul_right (by simpa only [Nat.mul_comm 4096 d] using hpad)
        (by decide : 0 < 4096)
    refine density_from_power (a := 18 + 3 * j) (by omega) hbaseNat hmult ?_
    let coefficient : ℝ := 64 * ((3 / 5 : ℝ) * (2 : ℝ) ^ 8) * (7 / 10)
    have hcoefficient : 0 ≤ coefficient := by dsimp [coefficient]; positivity
    have hpowEight : (2 : ℝ) ^ j * 4 ^ j = 8 ^ j := by rw [← mul_pow]; norm_num
    calc
      _ = coefficient * ((2 : ℝ) ^ j * (38 + 6 * (j : ℝ))) := by
        unfold scaledMultiplicity
        rw [hcount, pow_add]
        dsimp [coefficient]
        push_cast
        ring
      _ ≤ coefficient * ((2 : ℝ) ^ j * (38 * 4 ^ j)) :=
        mul_le_mul_of_nonneg_left
          (mul_le_mul_of_nonneg_left (exponent_linear_le_geometric j) (by positivity))
          hcoefficient
      _ = (coefficient * 38) * 8 ^ j := by rw [← hpowEight]; ring
      _ ≤ (2 : ℝ) ^ 18 * 8 ^ j :=
        mul_le_mul_of_nonneg_right (by norm_num [coefficient]) (by positivity)
      _ = _ := by rw [pow_add, pow_mul]; norm_num

#print axioms density_bound

end A343099.PrimeMass

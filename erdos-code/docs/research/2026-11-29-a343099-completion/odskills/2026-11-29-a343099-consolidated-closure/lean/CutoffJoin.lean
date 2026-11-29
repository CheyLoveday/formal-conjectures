import Closure
import Constants
import OrderedEta
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Data.Int.Interval
import Mathlib.Data.Nat.Squarefree
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

namespace A343099.Consolidated.Cutoff

open OMA.R_oeis_a343099_R1 (H2)
open scoped BigOperators

-- The retained H2 reconstruction supplies the same finite form definition.
abbrev Form := ℤ × ℤ × ℤ

def reducedForms (d : ℕ) : Finset Form :=
  ((Finset.Icc (1 : ℤ) (d : ℤ)) ×ˢ
    ((Finset.Icc (-(d : ℤ)) (d : ℤ)) ×ˢ Finset.Icc (1 : ℤ) (d : ℤ))).filter
      (fun f =>
        let a := f.1
        let b := f.2.1
        let c := f.2.2
        (-a < b ∧ b ≤ a ∧ a ≤ c ∧ (a = c → 0 ≤ b) ∧
        4*a*c - b^2 = (d : ℤ) ∧
        Nat.gcd a.natAbs (Nat.gcd b.natAbs c.natAbs) = 1))

def h (d : ℕ) : ℕ := (reducedForms d).card

theorem count_le (k : ℕ) : 2^(k-1) ≤ 32*2^(k-6) := by
  have hk : k-1 ≤ 5+(k-6) := by omega
  calc
    2^(k-1) ≤ 2^(5+(k-6)) := Nat.pow_le_pow_right (by decide) hk
    _ = 32*2^(k-6) := by rw [pow_add]; norm_num

-- L5.2: support growth without sorting or choosing seven prime factors.
private def smallPrimes : Finset ℕ := {3, 11, 17, 19, 41, 43}

private theorem small_complete : ∀ p : Fin 59,
    Nat.Prime p.val → (p.val % 8 = 1 ∨ p.val % 8 = 3) →
      p.val ∈ smallPrimes := by
  decide

theorem support_growth :
    ∀ d : ℕ, Squarefree d → PrimeSupport d → 100000000 ≤ d →
      100000000 * 8^(d.primeFactors.card - 6) ≤ d := by
  intro d hsf hsupp hd
  let P := d.primeFactors
  let S := smallPrimes
  let I := P ∩ S
  let R := P \ S
  let T := S \ P
  let k := P.card
  let i := I.card
  change 100000000 * 8^(k-6) ≤ d
  by_cases hk : k ≤ 6
  · have hm : k-6 = 0 := by omega
    simpa [hm] using hd
  · have hk7 : 7 ≤ k := by omega
    have hS : S.card = 6 := by change smallPrimes.card = 6; decide
    have hprodS : (∏ p ∈ S, p) = 18791817 := by
      change (∏ p ∈ smallPrimes, p) = 18791817
      decide
    have hi : i ≤ 6 := by
      have h := Finset.card_le_card (show I ⊆ S from Finset.inter_subset_right)
      change i ≤ S.card at h
      omega
    have hRcard : R.card = (k-6)+(6-i) := by
      have h : R.card = k-i := by
        dsimp [R,k,i,I]
        rw [Finset.card_sdiff, Finset.inter_comm]
      omega
    have hTcard : T.card = 6-i := by
      dsimp [T,i,I]
      rw [Finset.card_sdiff, hS]
    have hprodD : (∏ p ∈ I, p) * (∏ p ∈ R, p) = d := by
      dsimp [I,R,P]
      rw [Finset.prod_inter_mul_prod_sdiff, Nat.prod_primeFactors_of_squarefree hsf]
    have hprodSmall : (∏ p ∈ I, p) * (∏ p ∈ T, p) = 18791817 := by
      calc
        _ = (∏ p ∈ S ∩ P, p) * (∏ p ∈ S \ P, p) := by
          simp only [I,T,Finset.inter_comm P S]
        _ = (∏ p ∈ S, p) := Finset.prod_inter_mul_prod_sdiff S P id
        _ = 18791817 := hprodS
    have hlargePrime : ∀ p ∈ R, 59 ≤ p := by
      intro p hp
      have hp' : p ∈ P ∧ p ∉ S := Finset.mem_sdiff.mp hp
      by_contra! hlt
      have hprime : Nat.Prime p := Nat.prime_of_mem_primeFactors hp'.1
      have hdiv : p ∣ d := Nat.dvd_of_mem_primeFactors hp'.1
      exact hp'.2 (small_complete ⟨p,hlt⟩ hprime (hsupp p hprime hdiv))
    have hsmallPrime : ∀ p ∈ T, p ≤ 59 := by
      intro p hp
      have hp' : p ∈ S := (Finset.mem_sdiff.mp hp).1
      simp only [S,smallPrimes,Finset.mem_insert,Finset.mem_singleton] at hp'
      omega
    have hRprod : 59^R.card ≤ (∏ p ∈ R, p) := by
      simpa only [Finset.prod_const] using
        (Finset.prod_le_prod₀ (s := R) (f := fun _ => (59 : ℕ))
          (g := fun p => p) (fun _ _ => by positivity) hlargePrime)
    have hTprod : (∏ p ∈ T, p) ≤ 59^(6-i) := by
      rw [← hTcard]
      simpa only [Finset.prod_const] using
        (Finset.prod_le_prod₀ (s := T) (f := fun p => p)
          (g := fun _ => (59 : ℕ)) (fun _ _ => Nat.zero_le _) hsmallPrime)
    have hpadMul : 18791817 * 59^(k-6) * 59^(6-i) ≤ d * 59^(6-i) := by
      calc
        _ = (∏ p ∈ I, p)*(∏ p ∈ T, p)*59^R.card := by
          rw [hRcard, pow_add, hprodSmall]
          ring
        _ ≤ (∏ p ∈ I, p)*(∏ p ∈ T, p)*(∏ p ∈ R, p) :=
          Nat.mul_le_mul_left _ hRprod
        _ = d*(∏ p ∈ T, p) := by rw [← hprodD]; ac_rfl
        _ ≤ d*59^(6-i) := Nat.mul_le_mul_left _ hTprod
    have hpad : 18791817*59^(k-6) ≤ d :=
      Nat.le_of_mul_le_mul_right hpadMul (by positivity)
    have hm : k-6 = 1+(k-7) := by omega
    calc
      100000000*8^(k-6) = 800000000*8^(k-7) := by rw [hm,pow_add]; ring
      _ ≤ (18791817*59)*59^(k-7) :=
        Nat.mul_le_mul (by decide) (Nat.pow_le_pow_left (by decide) _)
      _ = 18791817*59^(k-6) := by rw [hm,pow_add]; ring
      _ ≤ d := hpad

abbrev LargeBad (d : ℕ) : Prop :=
  Squarefree d ∧ Bad d ∧ PrimeSupport d ∧ 100000000 ≤ d

def UpperCount : Prop :=
  ∀ d, LargeBad d → h d ≤ 2^(d.primeFactors.card - 1)

def Density (L : ℕ → ℝ → ℝ) : Prop :=
  ∀ d, LargeBad d → ∀ u : ℝ, 0 < u → u^64 = (d : ℝ) →
    L d 1 * u^32 ≤ (18 / 5) * (h d : ℝ)

def AbelComparison (L : ℕ → ℝ → ℝ) (eta : ℝ) : Prop :=
  ∀ d, LargeBad d → ∀ u : ℝ, 0 < u → u^64 = (d : ℝ) →
    1 - 1/u^93 - (9/4 : ℝ)*(31/15)/u^13 - 31*L d 1*u^3 ≤
      eta * L d (31/32) / (1 - (2 : ℝ)^(1 - (31/32 : ℝ)))

def CandidateSign (L : ℕ → ℝ → ℝ) : Prop :=
  ∀ d, LargeBad d → 0 ≤ L d (31/32)

/-- Exact H2 from the revised scalar comparison and the concrete form-count upper bound.
    The ordered real L-function and eta coefficients still need concrete suppliers. -/
theorem h2_from_revised_comparison (L : ℕ → ℝ → ℝ) (eta : ℝ) (heta : 0 ≤ eta)
    (upper : UpperCount) (density : Density L) (abel : AbelComparison L eta)
    (sign : CandidateSign L) : H2 := by
  intro d hsquarefree hmod hbad hsupport
  by_contra! hlarge
  have hc : LargeBad d := ⟨hsquarefree, ⟨hmod, hbad⟩, hsupport, hlarge⟩
  have hdpos : (0 : ℝ) < d := by exact_mod_cast (show 0 < d by omega)
  let u := (d : ℝ) ^ ((64 : ℝ)⁻¹)
  have hu : 0 < u := Real.rpow_pos_of_pos hdpos _
  have hud : u^64 = (d : ℝ) := Real.rpow_inv_natCast_pow hdpos.le (by decide)
  have hden : 1 - (2 : ℝ)^(1 - (31/32 : ℝ)) < 0 := by
    have hp : 1 < (2 : ℝ)^(1 - (31/32 : ℝ)) :=
      Real.one_lt_rpow (by norm_num) (by norm_num)
    linarith
  have hcomparison : eta * L d (31/32) / (1 - (2 : ℝ)^(1 - (31/32 : ℝ))) ≤ 0 :=
    div_nonpos_of_nonneg_of_nonpos (mul_nonneg heta (sign d hc)) hden.le
  have hpowers := A343099.H2Constants.power_bound_of_finite_density d (h d)
    u (L d 1) _ hlarge hu hud (density d hc u hu hud) (abel d hc u hu hud) hcomparison
  have hs := support_growth d hsquarefree hsupport hlarge
  have hupp := (upper d hc).trans (count_le d.primeFactors.card)
  exact (not_lt_of_ge (A343099.H2Constants.power_gap d (h d) _ hs hupp).le) hpowers

/-- Bind the revised H2 join to the exact registered statement and the proved direct lift. -/
theorem registered_from_revised_suppliers (L : ℕ → ℝ → ℝ)
    (obstructions : SquarefreeObstructions) (upper : UpperCount) (density : Density L)
    (abel : ∀ eta, Eta.OrderedValue (31 / 32) eta → AbelComparison L eta)
    (sign : CandidateSign L) : RegisteredSpec.MainType := by
  obtain ⟨eta, heta, hordered⟩ := Eta.exists_ordered_eta_positive (by norm_num : (0 : ℝ) < 31/32)
  exact registered_after_direct_lifting obstructions
    (h2_from_revised_comparison L eta heta.le upper density (abel eta hordered) sign)

#print axioms support_growth
#print axioms h2_from_revised_comparison
#print axioms registered_from_revised_suppliers

end A343099.Consolidated.Cutoff

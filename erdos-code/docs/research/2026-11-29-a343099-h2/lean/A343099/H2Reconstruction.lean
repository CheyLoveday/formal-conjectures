import Mathlib

/-!
# A343099: H2 reconstruction, from the mathematical proof, not an OAI port.
UNCOMPILED scratch module. No Lean executable is available in this runtime.
The statements below expose the remaining analytic and representation leaves.
No external zero-free theorem, placeholder theorem or new axiom is imported.
The final assembly is conditional on the explicitly stated leaves.
-/

namespace A343099H2
open MeasureTheory
open scoped BigOperators

-- Same meaning as the registered definition, independently reconstructed here.
def Rep (n : ℕ) : Prop :=
  ∃ a b c : ℕ, a < b ∧ b < c ∧
    n = (2 * a + 1)^2 + (2 * b + 1)^2 + (2 * c + 1)^2

def Support (d : ℕ) : Prop :=
  ∀ p : ℕ, Nat.Prime p → p ∣ d → p % 8 = 1 ∨ p % 8 = 3

def H2 : Prop :=
  ∀ d : ℕ, Squarefree d → d % 8 = 3 → ¬ Rep d → Support d →
    d < 100000000

-- Concrete primitive, canonical reduced positive-definite forms of discriminant -d.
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

def chi (d n : ℕ) : ℤ := jacobiSym (n : ℤ) d

def coeff (d n : ℕ) : ℤ := ∑ m ∈ n.divisors, chi d m

-- Ordered partial sums, not the unordered `tsum` of a conditionally convergent series.
def partialChi (d N : ℕ) : ℤ := ∑ m ∈ Finset.Icc 1 N, chi d m

def partialCoeff (d N : ℕ) : ℤ := ∑ n ∈ Finset.Icc 1 N, coeff d n

noncomputable def Lreal (d : ℕ) (s : ℝ) : ℝ :=
  s * ∫ t in Set.Ioi (1 : ℝ),
    (partialChi d ⌊t⌋₊ : ℝ) * Real.rpow t (-s-1)

-- Representation leaf H2.L4 / H1: the count is of these actual forms.
def MinimalCount : Prop :=
  ∀ d : ℕ, Squarefree d → d % 8 = 3 → ¬ Rep d → 100000000 ≤ d →
    h d = 2^(d.primeFactors.card - 1)

-- Arithmetic leaf H2.L5: small-prime padding proves this without sorting.
def SupportGrowth : Prop :=
  ∀ d : ℕ, Squarefree d → Support d → 100000000 ≤ d →
    100000000 * 8^(d.primeFactors.card - 6) ≤ d

-- L2: count forms directly by the root-orbit/lattice density argument.
def FormDensity : Prop :=
  ∀ d : ℕ, Squarefree d → d % 8 = 3 → 100000000 ≤ d →
    ∀ u : ℝ, 0 < u → u^64 = (d : ℝ) →
      Lreal d 1 * u^32 = Real.pi * (h d : ℝ)

-- L3: Abel continuation and explicit hyperbola error, on the concrete sums.
def AbelLower : Prop :=
  ∀ d : ℕ, Squarefree d → d % 8 = 3 → 100000000 ≤ d →
    ∀ u : ℝ, 0 < u → u^64 = (d : ℝ) →
      1 - 1/u^93 - (9/4 : ℝ)*(31/15)/u^13 -
          31 * Lreal d 1 * u^3 ≤
        (riemannZeta ((31/32 : ℝ) : ℂ)).re * Lreal d (31/32)

private theorem root_exists (d : ℕ) (hd : 100000000 ≤ d) :
    ∃ u : ℝ, 0 < u ∧ u^64 = (d : ℝ) := by
  have hdpos : (0 : ℝ) < d := by exact_mod_cast (show 0 < d by omega)
  refine ⟨(d : ℝ) ^ ((64 : ℝ)⁻¹), Real.rpow_pos_of_pos hdpos _, ?_⟩
  exact Real.rpow_inv_natCast_pow hdpos.le (by decide : (64 : ℕ) ≠ 0)

-- L1.3: triangle inequality for the hyperbola decomposition.
-- R is floor rounding, T the sum of character partial sums, B the endpoint
-- correction, I the scaled tail integral, and d*v = u = sqrt(d*x).
theorem hyperbola_error_core (d u v R T B I E : ℝ)
    (hprod : d*v = u)
    (hR : |R| ≤ u) (hT : |T| ≤ (d/2)*v)
    (hB : |B| ≤ d/2) (hI : |I| ≤ (d/2)*v)
    (hE : E = R+T+B-I) : |E| ≤ 2*u+d/2 := by
  rw [hE]
  calc
    |R+T+B-I| = |(R+T+B)+(-I)| := by rw [sub_eq_add_neg]
    _ ≤ |R+T+B|+|I| := by simpa only [abs_neg] using abs_add_le (R+T+B) (-I)
    _ ≤ |R+T|+|B|+|I| := by linarith only [abs_add_le (R+T) B]
    _ ≤ |R|+|T|+|B|+|I| := by linarith only [abs_add_le R T]
    _ ≤ u+(d/2)*v+d/2+(d/2)*v := by linarith only [hR,hT,hB,hI]
    _ = 2*u+d/2 := by nlinarith only [hprod]

-- The residual analytic leaf is a single real sign, not a global zero-free region.
def CandidateSign : Prop :=
  ∀ d : ℕ, Squarefree d → d % 8 = 3 → ¬ Rep d → 100000000 ≤ d →
    0 ≤ Lreal d (31/32)

-- This standard zeta sign is deliberately explicit in the assembly until its
-- integral representation is connected to Mathlib's riemannZeta.
def ZetaSign : Prop := (riemannZeta ((31/32 : ℝ) : ℂ)).re ≤ 0

-- L3.1: exact rational constants at d ≥ 10^8.
private theorem root_bounds (d : ℕ) (hd : 100000000 ≤ d)
    (u : ℝ) (hu : 0 < u) (hud : u^64 = (d : ℝ)) :
    40 < u^13 ∧ 1000 < u^93 := by
  have hdR : (100000000 : ℝ) ≤ d := by exact_mod_cast hd
  have hu1 : 1 < u := by
    apply lt_of_pow_lt_pow_left₀ 64 hu.le
    rw [hud]
    norm_num
    linarith
  constructor
  · apply lt_of_pow_lt_pow_left₀ 64 (pow_nonneg hu.le 13)
    calc
      (40 : ℝ)^64 < (100000000 : ℝ)^13 := by norm_num
      _ ≤ (d : ℝ)^13 := pow_le_pow_left₀ (by norm_num) hdR 13
      _ = (u^13)^64 := by rw [← hud, ← pow_mul, ← pow_mul]
  · calc
      (1000 : ℝ) < 100000000 := by norm_num
      _ ≤ (d : ℝ) := hdR
      _ = u^64 := hud.symm
      _ ≤ u^93 := pow_le_pow_right₀ hu1.le (by norm_num)

-- L3.2: algebraic power inequality from the proved paper comparison.
theorem power_bound_of_sign (d hcount : ℕ) (u ell F : ℝ)
    (hd : 100000000 ≤ d) (hu : 0 < u) (hud : u^64 = (d : ℝ))
    (hclass : ell * u^32 = Real.pi * (hcount : ℝ))
    (hcomparison : 1 - 1/u^93 - (9/4 : ℝ)*(31/15)/u^13 -
      31*ell*u^3 ≤ F) (hF : F ≤ 0) :
    d^29 < (112*hcount)^64 := by
  obtain ⟨h13, h93⟩ := root_bounds d hd u hu hud
  have he1 : 1/u^93 < (1/1000 : ℝ) := by
    apply (div_lt_div_iff₀ (pow_pos hu 93) (by norm_num)).2
    linarith
  have he2 : (9/4 : ℝ)*(31/15)/u^13 < (9/4 : ℝ)*(31/15)/40 := by
    apply (div_lt_div_iff₀ (pow_pos hu 13) (by norm_num)).2
    linarith
  have hlower : (7/8 : ℝ) < 31*ell*u^3 := by
    linarith only [he1, he2, hcomparison, hF]
  have hm := mul_lt_mul_of_pos_right hlower (pow_pos hu 29)
  have hscaled : (7/8 : ℝ)*u^29 < 31*Real.pi*(hcount : ℝ) := by
    calc
      (7/8 : ℝ)*u^29 < (31*ell*u^3)*u^29 := hm
      _ = 31*ell*(u^3*u^29) := by ring
      _ = 31*(ell*u^32) := by rw [← pow_add]; ring
      _ = 31*Real.pi*(hcount : ℝ) := by rw [hclass]; ring
  have hc0 : (0 : ℝ) ≤ (hcount : ℝ) := by positivity
  have hp := mul_le_mul_of_nonneg_right Real.pi_lt_d2.le hc0
  have hsmall : u^29 < 112*(hcount : ℝ) := by nlinarith only [hscaled, hp, hc0]
  have hpowers : (u^29)^64 < (112*(hcount : ℝ))^64 :=
    pow_lt_pow_left₀ hsmall (pow_nonneg hu.le 29) (by decide)
  have hcomm : (u^29)^64 = (u^64)^29 := by rw [← pow_mul, ← pow_mul]
  rw [hcomm, hud] at hpowers
  exact_mod_cast hpowers

-- L5.1: the exact numerical contradiction for every k, via m = max(k-6,0).
theorem power_gap (d hcount m : ℕ)
    (hd : 100000000 * 8^m ≤ d) (hh : hcount ≤ 32*2^m) :
    (112*hcount)^64 < d^29 := by
  have hbase : (112*32 : ℕ)^64 < (100000000 : ℕ)^29 := by norm_num
  have hstep : (2 : ℕ)^64 ≤ 8^29 := by norm_num
  have hscale := Nat.pow_le_pow_left hstep m
  calc
    (112*hcount)^64 ≤ (112*(32*2^m))^64 :=
      Nat.pow_le_pow_left (Nat.mul_le_mul_left 112 hh) 64
    _ = (112*32)^64 * (2^64)^m := by
      rw [← Nat.mul_assoc, Nat.mul_pow, ← pow_mul (2 : ℕ) m 64,
        ← pow_mul (2 : ℕ) 64 m, Nat.mul_comm m 64]
    _ < (100000000 : ℕ)^29 * (2^64)^m :=
      Nat.mul_lt_mul_of_pos_right hbase (by positivity)
    _ ≤ (100000000 : ℕ)^29 * (8^29)^m := Nat.mul_le_mul_left _ hscale
    _ = (100000000*8^m)^29 := by
      rw [Nat.mul_pow, ← pow_mul (8 : ℕ) 29 m, ← pow_mul (8 : ℕ) m 29,
        Nat.mul_comm m 29]
    _ ≤ d^29 := Nat.pow_le_pow_left hd 29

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

private theorem support_growth_proof : SupportGrowth := by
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

-- L6.1: hypothetical large counterexamples force a negative real value.
-- This is stronger than merely restating the cutoff with an analytic hypothesis.
theorem large_bad_negative (hmin : MinimalCount)
    (hdensity : FormDensity) (habel : AbelLower) (hzeta : ZetaSign)
    (d : ℕ) (hsf : Squarefree d) (hmod : d % 8 = 3)
    (hbad : ¬ Rep d) (hsupp : Support d) (hlarge : 100000000 ≤ d) :
    Lreal d (31/32) < 0 := by
  by_contra! hsign
  obtain ⟨u, hu, hud⟩ := root_exists d hlarge
  have hclass := hdensity d hsf hmod hlarge u hu hud
  have hcomp := habel d hsf hmod hlarge u hu hud
  have hF : (riemannZeta ((31/32 : ℝ) : ℂ)).re * Lreal d (31/32) ≤ 0 :=
    mul_nonpos_of_nonpos_of_nonneg hzeta hsign
  have hup := power_bound_of_sign d (h d) u (Lreal d 1) _ hlarge hu hud hclass hcomp hF
  have hcnt : h d ≤ 32*2^(d.primeFactors.card - 6) := by
    rw [hmin d hsf hmod hbad hlarge]
    exact count_le _
  exact (not_lt_of_ge (power_gap d (h d) _ (support_growth_proof d hsf hsupp hlarge) hcnt).le) hup

-- L6.2: exact H2 conditional assembly, not an OMA submission.
theorem h2_from_leaves (hmin : MinimalCount)
    (hdensity : FormDensity) (habel : AbelLower)
    (hsign : CandidateSign) (hzeta : ZetaSign) : H2 := by
  intro d hsf hmod hbad hsupp
  by_contra! hlarge
  have hneg := large_bad_negative hmin hdensity habel hzeta d hsf hmod hbad hsupp hlarge
  exact (not_lt_of_ge (hsign d hsf hmod hbad hlarge)) hneg

end A343099H2

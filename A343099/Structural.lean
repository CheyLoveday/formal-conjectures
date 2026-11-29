import A343099.ChunkAll
import A343099.CutoffReal
import A343099.Orbit
import A343099.BoundaryLower
import A343099.RootPair

/-!
# A343099: minimal structural interface

Concrete, decidable definitions of the three counting functions that the
structural argument actually compares, and the reduction that shows:

* one-sided Gauss  `24 * hPrim n ≤ r3prim n`  (only this direction),
* the explicit reduced-form lower bound  `2^(ω n - 1) ≤ hPrim n`,
* the root-pair count bound  `nCount n ≤ 2^(ω n - 1)`,
* the repeated-coordinate count  `r3prim n = 24 * nCount n`  under `Bad n`,
* the strict-interior split-prime form  `2^(ω n - 1) < hPrim n`

imply `PrimeSupportObstruction` and `SmallSplitPrimeObstruction`.  No full
Gauss identity `r3prim = 24 * h` is used anywhere.
-/

namespace A343099

open Finset

/-! ## The three counts -/

/-- Reduced primitive positive-definite forms `aX²+bXY+cY²` of discriminant
`-n`, as triples `(a,b,c)`.  Every reduced form of discriminant `-n` with
`n ≥ 1` satisfies `1 ≤ a ≤ c ≤ n` and `|b| ≤ n`, so this box is complete. -/
def reducedPrimFormTriples (n : ℕ) : Finset (ℤ × ℤ × ℤ) :=
  ((Icc (1 : ℤ) (n : ℤ)) ×ˢ ((Icc (-(n : ℤ)) (n : ℤ)) ×ˢ
      (Icc (1 : ℤ) (n : ℤ)))).filter
    fun t => t.2.1 ^ 2 - 4 * t.1 * t.2.2 = -(n : ℤ) ∧
      |t.2.1| ≤ t.1 ∧ t.1 ≤ t.2.2 ∧
      (t.1 = |t.2.1| → 0 ≤ t.2.1) ∧ (t.1 = t.2.2 → 0 ≤ t.2.1) ∧
      Int.gcd t.1 (Int.gcd t.2.1 t.2.2) = 1

/-- Number of reduced primitive positive-definite forms of discriminant `-n`. -/
def hPrim (n : ℕ) : ℕ := (reducedPrimFormTriples n).card

/-- Positive coprime solutions of `2a² + b² = n`. -/
def repeatedCoordSolutions (n : ℕ) : Finset (ℕ × ℕ) :=
  ((range (n + 1)) ×ˢ (range (n + 1))).filter
    fun p => 0 < p.1 ∧ 0 < p.2 ∧ 2 * p.1 ^ 2 + p.2 ^ 2 = n ∧ p.1.Coprime p.2

/-- Number of positive coprime solutions of `2a² + b² = n`. -/
def nCount (n : ℕ) : ℕ := (repeatedCoordSolutions n).card

/-- Primitive integer triples representing `n` as a sum of three squares. -/
def primRepTriples (n : ℕ) : Finset (ℤ × ℤ × ℤ) :=
  ((Icc (-(n : ℤ)) (n : ℤ)) ×ˢ ((Icc (-(n : ℤ)) (n : ℤ)) ×ˢ
      (Icc (-(n : ℤ)) (n : ℤ)))).filter
    fun t => t.1 ^ 2 + t.2.1 ^ 2 + t.2.2 ^ 2 = (n : ℤ) ∧
      Int.gcd t.1 (Int.gcd t.2.1 t.2.2) = 1

/-- Number of primitive representations of `n` as a sum of three squares. -/
def r3prim (n : ℕ) : ℕ := (primRepTriples n).card

/-! ## Kernel sanity checks of the definitions -/

set_option maxRecDepth 100000 in
example : hPrim 3 = 1 := by decide
set_option maxRecDepth 100000 in
example : nCount 27 = 1 := by decide
set_option maxRecDepth 100000 in
example : nCount 35 = 0 := by decide

/-! ## A single guaranteed reduced form -/

/-- The boundary form `(1, 1, (n+1)/4)` is reduced and primitive of
discriminant `-n` for every `n ≡ 3 (mod 8)`.  This elementary existence fact,
adapted from the independently checked Gauss-route audit, does not require the
full boundary-form family. -/
lemma boundary_one_mem {n : ℕ} (hn : n % 8 = 3) :
    ((1 : ℤ), (1 : ℤ), (((n + 1) / 4 : ℕ) : ℤ)) ∈ reducedPrimFormTriples n := by
  have hn3 : 3 ≤ n := by omega
  have hdvd : 4 ∣ n + 1 := by omega
  obtain ⟨k, hk⟩ := hdvd
  have hkval : (n + 1) / 4 = k := by
    rw [hk]; simp
  have hk4 : (4 : ℤ) * (k : ℤ) = (n : ℤ) + 1 := by
    have : ((4 * k : ℕ) : ℤ) = ((n + 1 : ℕ) : ℤ) := by rw [hk]
    push_cast at this ⊢
    linarith
  have hk1 : 1 ≤ k := by omega
  have hkn : k ≤ n := by omega
  simp only [reducedPrimFormTriples, Finset.mem_filter, Finset.mem_product,
      Finset.mem_Icc, hkval]
  refine ⟨⟨⟨by norm_num, by omega⟩, ⟨by omega, by omega⟩, ⟨by omega, by omega⟩⟩, ?_⟩
  refine ⟨by push_cast; nlinarith, by norm_num, by omega, by norm_num, by omega, ?_⟩
  simp

lemma hPrim_pos_of_three_mod_eight {n : ℕ} (hn : n % 8 = 3) : 0 < hPrim n := by
  rw [hPrim]
  exact Finset.card_pos.mpr ⟨_, boundary_one_mem hn⟩

/-! ## The five structural inputs -/

/-- **One-sided Gauss.**  Reduced primitive forms of discriminant `-n` inject
into the sign/permutation orbits of primitive three-square representations of
`n` (each orbit has exactly `24` triples).  Only this inequality is used. -/
def OneSidedGauss : Prop :=
  ∀ n : ℕ, n % 8 = 3 → 3 < n → 24 * hPrim n ≤ r3prim n

/-- **Explicit boundary-form lower bound.**  The `2^(ω n - 1)` forms attached
to the unordered coprime factorisations of `n` are distinct reduced primitive
forms of discriminant `-n`. -/
def BoundaryFormLowerBound : Prop :=
  ∀ n : ℕ, n % 8 = 3 → 1 < n → 2 ^ (n.primeFactors.card - 1) ≤ hPrim n

/-- Both explicit boundary families and their factor-pair cardinality are
proved; this is no longer an input to the structural reduction. -/
theorem boundaryFormLowerBound : BoundaryFormLowerBound :=
  A343099.Boundary.boundaryFormLowerBound

/-- **Root-pair count.**  The map from coprime solutions of `2a² + b² = n` to
the root pair `{b a⁻¹, -b a⁻¹}` of `-2` modulo `n` is injective on pairs; the
congruence `x² ≡ -2 (mod n)` has at most `2^(ω n)` roots. -/
def RootPairCountBound : Prop :=
  ∀ n : ℕ, n % 8 = 3 → nCount n ≤ 2 ^ (n.primeFactors.card - 1)

/-- Root-pair injectivity and the prime-power/CRT root count prove this bound. -/
theorem rootPairCountBound : RootPairCountBound :=
  A343099.Root.rootPairCountBound

/-- **Repeated-coordinate count.**  For bad `n`, every primitive representation
has a repeated absolute coordinate, so the primitive representations are
exactly the `24` signed ordered triples over each coprime solution of
`2a² + b² = n`. -/
def RepeatedCoordinateCount : Prop :=
  ∀ n : ℕ, Bad n → 3 < n → r3prim n = 24 * nCount n

/-- The sign/permutation orbit decomposition proves the repeated-coordinate
count directly; it is no longer an input to the structural reductions. -/
theorem repeatedCoordinateCount : RepeatedCoordinateCount := by
  intro n hb hn
  exact A343099.Orbit.r3prim_eq_24_mul_nCount hb hn

/-- **Strict interior split-prime form.**  A nonzero root of `-n` modulo a
small odd prime `q` with `4q² < n` yields a primitive form `(q, b, (b²+n)/(4q))`
that is strictly reduced, hence one more than the `2^(ω n - 1)` boundary
forms. -/
def StrictInteriorSplitPrimeForm : Prop :=
  ∀ n q : ℕ, Bad n → q.Prime → q % 2 = 1 → 4 * q ^ 2 < n →
    NonzeroRootNegMod n q → 2 ^ (n.primeFactors.card - 1) < hPrim n

/-! ## Extraction from positivity -/

lemma exists_repeated_coord_of_nCount_pos {n : ℕ} (h : 0 < nCount n) :
    ∃ a b : ℕ, 0 < a ∧ 0 < b ∧ 2 * a ^ 2 + b ^ 2 = n ∧ a.Coprime b := by
  rw [nCount] at h
  obtain ⟨p, hp⟩ := Finset.card_pos.mp h
  simp only [repeatedCoordSolutions, mem_filter] at hp
  exact ⟨p.1, p.2, hp.2.1, hp.2.2.1, hp.2.2.2.1, hp.2.2.2.2⟩

/-! ## The structural equality -/

/-- Under `Bad n` (with `n > 3`) the sandwich collapses: `hPrim n` equals
`2^(ω n - 1)` and so does `nCount n`. -/
theorem hPrim_eq_pow_of_interface (hG : OneSidedGauss)
    {n : ℕ} (hb : Bad n) (hn : 3 < n) :
    hPrim n = 2 ^ (n.primeFactors.card - 1) ∧
      nCount n = 2 ^ (n.primeFactors.card - 1) := by
  have h1 : 24 * hPrim n ≤ r3prim n := hG n hb.1 hn
  have h2 : r3prim n = 24 * nCount n := repeatedCoordinateCount n hb hn
  have h3 : nCount n ≤ 2 ^ (n.primeFactors.card - 1) := rootPairCountBound n hb.1
  have h4 : 2 ^ (n.primeFactors.card - 1) ≤ hPrim n := boundaryFormLowerBound n hb.1 (by omega)
  omega

/-! ## Prime support -/

/-- Every prime divisor of a bad integer is `1` or `3` mod `8`. -/
theorem primeSupport_of_interface (hG : OneSidedGauss) : PrimeSupportObstruction := by
  intro n p hb hp hpn
  have hn8 : n % 8 = 3 := hb.1
  have hp2 : p ≠ 2 := by
    rintro rfl
    have h2 : (2 : ℕ) ∣ n := hpn
    omega
  rcases Nat.lt_or_ge 3 n with hn | hn
  · -- A positive form count and the two representation counts give a solution.
    -- No upper bound on the number of root pairs is needed in this existence
    -- argument.
    have hform : 0 < hPrim n := hPrim_pos_of_three_mod_eight hn8
    have hpos : 0 < nCount n := by
      have hr := hG n hn8 hn
      have hd := repeatedCoordinateCount n hb hn
      omega
    obtain ⟨a, b, ha, hbpos, heqn, hcop⟩ := exists_repeated_coord_of_nCount_pos hpos
    have hpa : ¬ p ∣ a := by
      intro hpa
      have hpb : p ∣ b := by
        have hb2 : p ∣ b ^ 2 := by
          have hsplit : b ^ 2 = n - 2 * a ^ 2 := by omega
          rw [hsplit]
          have h2a : p ∣ 2 * a ^ 2 := by
            obtain ⟨k, hk⟩ := hpa
            exact ⟨2 * (k * a), by rw [hk]; ring⟩
          exact Nat.dvd_sub hpn h2a
        exact hp.dvd_of_dvd_pow hb2
      exact hp.not_dvd_one (hcop ▸ Nat.dvd_gcd hpa hpb)
    have : Fact p.Prime := ⟨hp⟩
    have hn0 : ((n : ℕ) : ZMod p) = 0 := by
      obtain ⟨k, hk⟩ := hpn
      rw [hk, Nat.cast_mul, ZMod.natCast_self, zero_mul]
    have hsum : (2 : ZMod p) * (a : ZMod p) ^ 2 + (b : ZMod p) ^ 2 = 0 := by
      have hcast : ((2 * a ^ 2 + b ^ 2 : ℕ) : ZMod p) = 0 := by rw [heqn, hn0]
      push_cast at hcast
      linear_combination hcast
    have ha0 : (a : ZMod p) ≠ 0 := by
      intro h0
      apply hpa
      have hmod : a ≡ (0 : ℕ) [MOD p] := by
        rw [← ZMod.natCast_eq_natCast_iff]
        simpa using h0
      exact Nat.modEq_zero_iff_dvd.mp hmod
    have hsq : IsSquare (-2 : ZMod p) := by
      refine ⟨(b : ZMod p) * (a : ZMod p)⁻¹, ?_⟩
      have hb2 : (b : ZMod p) ^ 2 = -2 * (a : ZMod p) ^ 2 := by
        linear_combination hsum
      have ha2 : ((a : ZMod p)) ^ 2 ≠ 0 := pow_ne_zero 2 ha0
      have key : (b : ZMod p) * (a : ZMod p)⁻¹ * ((b : ZMod p) * (a : ZMod p)⁻¹)
          = -2 := by
        have h1 : (b : ZMod p) * (a : ZMod p)⁻¹ * ((b : ZMod p) * (a : ZMod p)⁻¹)
            = (b : ZMod p) ^ 2 * ((a : ZMod p) ^ 2)⁻¹ := by
          rw [pow_two, pow_two, mul_inv]
          ring
        rw [h1, hb2, mul_assoc, mul_inv_cancel₀ ha2, mul_one]
      exact key.symm
    exact (ZMod.exists_sq_eq_neg_two_iff (p := p) hp2).mp hsq
  · -- `n ≤ 3` with `n % 8 = 3` forces `n = 3`
    have hn3 : n = 3 := by omega
    subst hn3
    have hp3 : p = 3 := by
      rcases (Nat.dvd_prime Nat.prime_three).mp hpn with h | h
      · exact absurd h hp.ne_one
      · exact h
    rw [hp3]
    decide

/-! ## Small split primes -/

/-- No small split prime can divide a bad integer beyond its own square. -/
theorem smallSplitPrime_of_interface (hG : OneSidedGauss)
    (hE : StrictInteriorSplitPrimeForm) :
    SmallSplitPrimeObstruction := by
  intro n q hb hq hqodd hlarge hroot
  have hq2 : 2 ≤ q := hq.two_le
  have hn3 : 3 < n := by nlinarith
  have heq := (hPrim_eq_pow_of_interface hG hb hn3).1
  have hlt := hE n q hb hq hqodd hlarge hroot
  omega

/-! ## Assembly -/

/-- **A343099 from the structural interface.**  Only one-sided Gauss and the
strict-interior split-prime form remain structural hypotheses. The
repeated-coordinate, boundary-form, and root-pair counts are proved. -/
theorem bad_iff_mem_exceptions_of_structural_interface
    (hG : OneSidedGauss)
    (hE : StrictInteriorSplitPrimeForm)
    (hcomp : BadSquarefreeClassNumberComparison) {n : ℕ} :
    (Bad n ↔ n ∈ exceptions) :=
  bad_iff_mem_exceptions_of_obstructions (primeSupport_of_interface hG)
    (smallSplitPrime_of_interface hG hE)
    (coreClassification_of_cutoff_and_sieve
      (squarefreeCoreCutoff_of_classNumberComparison
        (primeSupport_of_interface hG) hcomp)
      (finite_core_sieve_chunked (smallSplitPrime_of_interface hG hE)))

/-- The registered OMA-shaped conclusion, from the structural interface. -/
theorem a343099_of_structural_interface
    (hG : OneSidedGauss)
    (hE : StrictInteriorSplitPrimeForm)
    (hcomp : BadSquarefreeClassNumberComparison) {n : ℕ} :
    (n % 8 = 3 ∧ ¬ ∃ a b c : ℕ, a < b ∧ b < c ∧
      n = (2 * a + 1) ^ 2 + (2 * b + 1) ^ 2 + (2 * c + 1) ^ 2) ↔
      n ∈ [3, 11, 19, 27, 43, 51, 67, 99, 123, 163, 187, 267, 627] :=
  bad_iff_mem_exceptions_of_structural_interface hG hE hcomp

end A343099

#print axioms A343099.bad_iff_mem_exceptions_of_structural_interface
#print axioms A343099.a343099_of_structural_interface

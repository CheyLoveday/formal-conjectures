import Mathlib.NumberTheory.LegendreSymbol.QuadraticReciprocity
import A343099.RootCardinality
import A343099.BoundaryLower
import A343099.RepresentationPatterns

/-!
# The root-pair count is *exactly* `2 ^ (ω n - 1)` under prime support

`A343099.Root.rootPairCountBoundM` proves `nCount n ≤ 2 ^ (ω n - 1)` for every
`n % 8 = 3`.  This file proves the matching lower bound for **squarefree** `n`
whose prime factors are all `≡ 1` or `3 (mod 8)`, hence the exact identity

    nCount n = 2 ^ (ω n - 1)      (n squarefree, n % 8 = 3, 1 < n, prime support).

The input is the supplementary law of quadratic reciprocity, already in Mathlib
as `ZMod.exists_sq_eq_neg_two_iff`: `-2` is a square modulo an odd prime `p` iff
`p % 8 ∈ {1, 3}`.  Under prime support every factor of `n` therefore contributes
exactly two roots of `X² = -2`, and the Chinese remainder theorem
(`ZMod.equivPi`) multiplies the counts.
-/

namespace A343099.RootLower

open Finset

/-! ## §1. Two roots modulo a prime in the support -/

/-- **Exactly two roots of `X² = -2` modulo a prime `p ≡ 1, 3 (mod 8)`.** -/
theorem card_rootSet_prime {p : ℕ} [hp : Fact p.Prime] (hp2 : p ≠ 2)
    (h8 : p % 8 = 1 ∨ p % 8 = 3) :
    (A343099.Root.rootSet p).card = 2 := by
  haveI : NeZero p := ⟨hp.out.ne_zero⟩
  refine le_antisymm (A343099.Root.card_roots_mod_prime_le hp.out hp2) ?_
  obtain ⟨y, hy⟩ := (ZMod.exists_sq_eq_neg_two_iff hp2).mpr h8
  have hy2 : y ^ 2 = -2 := by rw [pow_two]; exact hy.symm
  have hmem : y ∈ A343099.Root.rootSet p := A343099.Root.mem_rootSet.mpr hy2
  have hmem' : (-y) ∈ A343099.Root.rootSet p := by
    rw [A343099.Root.mem_rootSet]
    have h : (-y) ^ 2 = y ^ 2 := by ring
    rw [h, hy2]
  have h2ne : (2 : ZMod p) ≠ 0 := by
    intro h
    have hdvd : p ∣ 2 := (ZMod.natCast_eq_zero_iff 2 p).mp h
    rcases (Nat.dvd_prime Nat.prime_two).mp hdvd with h' | h'
    · exact hp.out.ne_one h'
    · exact hp2 h'
  have hne : y ≠ -y := by
    intro he
    have h2y : (2 : ZMod p) * y = 0 := by
      have h : y + y = 0 := by
        nth_rewrite 2 [he]
        exact add_neg_cancel y
      calc (2 : ZMod p) * y = y + y := by ring
        _ = 0 := h
    have hy0 : y = 0 := by
      rcases mul_eq_zero.mp h2y with h | h
      · exact absurd h h2ne
      · exact h
    have hneg2 : (-2 : ZMod p) = 0 := by rw [← hy2, hy0]; ring
    exact h2ne (neg_eq_zero.mp hneg2)
  have hsub : ({y, -y} : Finset (ZMod p)) ⊆ A343099.Root.rootSet p := by
    intro z hz
    rcases Finset.mem_insert.mp hz with rfl | hz
    · exact hmem
    · rw [Finset.mem_singleton] at hz
      exact hz ▸ hmem'
  have hpair : ({y, -y} : Finset (ZMod p)).card = 2 := by
    rw [Finset.card_insert_of_notMem (by simpa using hne), Finset.card_singleton]
  calc 2 = ({y, -y} : Finset (ZMod p)).card := hpair.symm
    _ ≤ (A343099.Root.rootSet p).card := Finset.card_le_card hsub

/-! ## §2. The root count modulo a squarefree integer -/

/-- **Exact root count.**  For squarefree `n ≡ 3 (mod 8)` with prime support the
Chinese remainder theorem multiplies the two roots modulo each prime factor. -/
theorem card_rootSet_eq_two_pow {n : ℕ} [NeZero n] (hsf : Squarefree n)
    (hn8 : n % 8 = 3) (_hn1 : 1 < n)
    (hsupp : ∀ p ∈ n.primeFactors, p % 8 = 1 ∨ p % 8 = 3) :
    (A343099.Root.rootSet n).card = 2 ^ n.primeFactors.card := by
  have hn0 : n ≠ 0 := NeZero.ne n
  have hn2 : n % 2 = 1 := by omega
  haveI hne : ∀ p : n.primeFactors, NeZero ((p : ℕ) ^ n.factorization (p : ℕ)) :=
    fun p => ⟨pow_ne_zero _ (Nat.mem_primeFactors.mp p.2).1.ne_zero⟩
  -- for squarefree `n` every prime exponent is exactly one
  have hfac : ∀ p : n.primeFactors, n.factorization (p : ℕ) = 1 := by
    intro p
    have hpprime : (p : ℕ).Prime := (Nat.mem_primeFactors.mp p.2).1
    have hpdvd : (p : ℕ) ∣ n := (Nat.mem_primeFactors.mp p.2).2.1
    have hle : n.factorization (p : ℕ) ≤ 1 :=
      ((Nat.squarefree_iff_factorization_le_one hn0).mp hsf) (p : ℕ)
    have hge : 1 ≤ n.factorization (p : ℕ) := hpprime.factorization_pos_of_dvd hn0 hpdvd
    omega
  -- the ring equivalence commutes with `X² = -2`
  have hiff : ∀ x : ZMod n,
      (x ^ 2 = -2) ↔ ∀ p : n.primeFactors,
        ((ZMod.equivPi n hn0 x) p) ^ 2 = -2 := by
    intro x
    constructor
    · intro hx p
      have h := congrArg (fun z => (ZMod.equivPi n hn0 z) p) hx
      rw [map_pow, map_neg] at h
      simp only [Pi.pow_apply, Pi.neg_apply] at h
      have h2' : ((ZMod.equivPi n hn0 (2 : ZMod n)) p) = 2 :=
        congrFun (map_ofNat (ZMod.equivPi n hn0) 2) p
      rw [h2'] at h
      exact h
    · intro hx
      apply (ZMod.equivPi n hn0).injective
      funext p
      rw [map_pow, map_neg]
      simp only [Pi.pow_apply, Pi.neg_apply]
      have h2' : ((ZMod.equivPi n hn0 (2 : ZMod n)) p) = 2 :=
        congrFun (map_ofNat (ZMod.equivPi n hn0) 2) p
      rw [h2']
      exact hx p
  -- transport the subtype of solutions across the ring equivalence
  have e1 : {x : ZMod n // x ^ 2 = -2} ≃
      (∀ p : n.primeFactors,
        {y : ZMod ((p : ℕ) ^ n.factorization (p : ℕ)) // y ^ 2 = -2}) :=
    ((Equiv.subtypeEquivRight (p := fun x : ZMod n => x ^ 2 = -2)
        (q := fun x : ZMod n => ∀ p : n.primeFactors,
          ((ZMod.equivPi n hn0 x) p) ^ 2 = -2) hiff).trans
      ((ZMod.equivPi n hn0).toEquiv.subtypeEquiv (fun _ => Iff.rfl))).trans
      Equiv.subtypePiEquivPi
  have hcard : (A343099.Root.rootSet n).card = Fintype.card {x : ZMod n // x ^ 2 = -2} := by
    rw [A343099.Root.rootSet, Fintype.card_subtype]
  rw [hcard, Fintype.card_congr e1, Fintype.card_pi]
  -- each prime power contributes exactly two roots
  have hpl : ∀ p : n.primeFactors,
      Fintype.card {y : ZMod ((p : ℕ) ^ n.factorization (p : ℕ)) // y ^ 2 = -2} = 2 := by
    intro p
    have hpprime : (p : ℕ).Prime := (Nat.mem_primeFactors.mp p.2).1
    haveI : Fact (p : ℕ).Prime := ⟨hpprime⟩
    haveI : NeZero (p : ℕ) := ⟨hpprime.ne_zero⟩
    have hp2 : (p : ℕ) ≠ 2 := by
      intro h2p
      have hdiv : (p : ℕ) ∣ n := (Nat.mem_primeFactors.mp p.2).2.1
      rw [h2p] at hdiv
      obtain ⟨c, hc⟩ := hdiv
      omega
    -- the exponent is one, so the prime power is the prime
    have hpeq : ((p : ℕ) ^ n.factorization (p : ℕ)) = (p : ℕ) := by rw [hfac p, pow_one]
    have econg : {y : ZMod ((p : ℕ) ^ n.factorization (p : ℕ)) // y ^ 2 = -2} ≃
        {y : ZMod (p : ℕ) // y ^ 2 = -2} := by
      rw [hpeq]
    rw [Fintype.card_congr econg, Fintype.card_subtype]
    exact card_rootSet_prime hp2 (hsupp (p : ℕ) p.2)
  rw [Finset.prod_congr rfl (fun p (_ : p ∈ Finset.univ) => hpl p)]
  simp

/-! ## §3. The exact repeated-pair count -/

/-- **The repeated-pair count equals the boundary count** for squarefree `n ≡ 3
(mod 8)` with prime support.  Together with `rootPairCountBoundM` this pins
`nCount n = 2 ^ (ω n - 1)` exactly. -/
theorem nCount_eq_two_pow {n : ℕ} (hsf : Squarefree n) (hn8 : n % 8 = 3)
    (hn1 : 1 < n) (hsupp : ∀ p ∈ n.primeFactors, p % 8 = 1 ∨ p % 8 = 3) :
    A343099.Orbit.nCount n = 2 ^ (n.primeFactors.card - 1) := by
  have hn0 : n ≠ 0 := hsf.ne_zero
  haveI : NeZero n := ⟨hn0⟩
  have hexact : (A343099.Root.rootSet n).card = 2 ^ n.primeFactors.card :=
    card_rootSet_eq_two_pow hsf hn8 hn1 hsupp
  have hdouble : 2 * A343099.Orbit.nCount n = (A343099.Root.rootSet n).card :=
    A343099Track.two_mul_nCount_eq_card_rootSet n hn8 hn1
  have homega : 1 ≤ n.primeFactors.card := by
    obtain ⟨q, hq, hqdvd⟩ := Nat.exists_prime_and_dvd (by omega : n ≠ 1)
    exact Finset.card_pos.mpr ⟨q, Nat.mem_primeFactors.mpr ⟨hq, hqdvd, hn0⟩⟩
  have hpow : 2 ^ n.primeFactors.card = 2 * 2 ^ (n.primeFactors.card - 1) := by
    obtain ⟨m, hm⟩ : ∃ m, n.primeFactors.card = m + 1 :=
      ⟨n.primeFactors.card - 1, by omega⟩
    rw [hm, show m + 1 - 1 = m by omega, pow_succ, Nat.mul_comm]
  rw [hpow] at hexact
  omega

/-- The same statement in the structural-interface vocabulary (`Root.nCountM`). -/
theorem nCountM_eq_two_pow {n : ℕ} (hsf : Squarefree n) (hn8 : n % 8 = 3)
    (hn1 : 1 < n) (hsupp : ∀ p ∈ n.primeFactors, p % 8 = 1 ∨ p % 8 = 3) :
    A343099.Root.nCountM n = 2 ^ (n.primeFactors.card - 1) :=
  nCount_eq_two_pow hsf hn8 hn1 hsupp

/-! ## §4. What this does to the archive's `SquarefreeGauss` -/

/-- **The bad branch of `SquarefreeGauss` is the native upper bound.**  For
squarefree `d ≡ 3 (mod 8)` with `3 < d` and prime support, the repeated-pair
count is exactly `2 ^ (ω d - 1)`, so the two inequalities

  `hPrim d ≤ nCount d`        (archive route B, bad branch)
  `hPrim d ≤ 2 ^ (ω d - 1)`   (native route C target)

are the same inequality. -/
theorem hPrim_le_nCount_iff_pow {d : ℕ} (hsf : Squarefree d) (hn8 : d % 8 = 3)
    (hd : 3 < d) (hsupp : ∀ p ∈ d.primeFactors, p % 8 = 1 ∨ p % 8 = 3) :
    (A343099.hPrim d ≤ A343099.Orbit.nCount d) ↔
      A343099.hPrim d ≤ 2 ^ (d.primeFactors.card - 1) := by
  rw [nCount_eq_two_pow hsf hn8 (by omega) hsupp]

/-- **Route C implies the bad branch of route B.**  The native bad upper bound,
plus the exact repeated-pair count, gives the archive's squarefree Gauss
inequality on the bad branch. -/
theorem hPrim_le_nCount_of_bad {d : ℕ} (hsf : Squarefree d) (hb : A343099.Bad d)
    (hd : 3 < d) (hsupp : ∀ p ∈ d.primeFactors, p % 8 = 1 ∨ p % 8 = 3)
    (hupper : A343099.hPrim d ≤ 2 ^ (d.primeFactors.card - 1)) :
    A343099.hPrim d ≤ A343099.Orbit.nCount d :=
  (hPrim_le_nCount_iff_pow hsf hb.1 hd hsupp).mpr hupper

/-- The doc's `S(n) ≤ G(n)`, reversed: under prime support the repeated-pair
count *is* the boundary count. -/
theorem two_pow_le_nCount {n : ℕ} (hsf : Squarefree n) (hn8 : n % 8 = 3)
    (hn1 : 1 < n) (hsupp : ∀ p ∈ n.primeFactors, p % 8 = 1 ∨ p % 8 = 3) :
    2 ^ (n.primeFactors.card - 1) ≤ A343099.Orbit.nCount n :=
  le_of_eq (nCount_eq_two_pow hsf hn8 hn1 hsupp).symm

/-! ## §4b. The prime-support hypothesis is automatic on the bad branch

`A343099Track.primeSupport_of_badHasSolution` derives `PrimeSupportObstruction`
from `BadHasSolution`, and `badHasSolution_of_three_squares` derives that from
Legendre's three-square theorem.  So on the bad branch no side condition on the
prime divisors is needed. -/

/-- Legendre's three-square theorem, as the isolated hypothesis the project uses. -/
def LegendreThreeSquares : Prop :=
  ∀ n : ℕ, n % 8 = 3 → ∃ p : ℤ × ℤ × ℤ,
    p.1 ^ 2 + p.2.1 ^ 2 + p.2.2 ^ 2 = (n : ℤ) ∧
      Int.gcd p.1 (Int.gcd p.2.1 p.2.2) = 1

/-- **Prime support on the bad branch** (from Legendre only). -/
theorem primeSupport_of_bad (hL : LegendreThreeSquares) {d p : ℕ} (hb : A343099.Bad d)
    (hp : p.Prime) (hpd : p ∣ d) : p % 8 = 1 ∨ p % 8 = 3 :=
  A343099Track.primeSupport_of_badHasSolution
    (A343099Track.badHasSolution_of_three_squares hL) hb hp hpd

/-- **The exact repeated-pair count for bad squarefree `d > 3`, unconditionally
in the prime divisors.**  Only Legendre's three-square theorem is used. -/
theorem nCount_eq_two_pow_of_bad (hL : LegendreThreeSquares) {d : ℕ}
    (hsf : Squarefree d) (hb : A343099.Bad d) (hd : 3 < d) :
    A343099.Orbit.nCount d = 2 ^ (d.primeFactors.card - 1) := by
  have hn0 : d ≠ 0 := by have h := hb.1; omega
  refine nCount_eq_two_pow hsf hb.1 (by omega) (fun p hp => ?_)
  obtain ⟨hpp, hpd, -⟩ := Nat.mem_primeFactors.mp hp
  exact primeSupport_of_bad hL hb hpp hpd

/-- **Route B's used branch ⟺ the native target**, with no side conditions beyond
Legendre's theorem: for bad squarefree `d > 3`,
`hPrim d ≤ nCount d` and `hPrim d ≤ 2 ^ (ω d - 1)` are the same proposition. -/
theorem hPrim_le_nCount_iff_pow_of_bad (hL : LegendreThreeSquares) {d : ℕ}
    (hsf : Squarefree d) (hb : A343099.Bad d) (hd : 3 < d) :
    (A343099.hPrim d ≤ A343099.Orbit.nCount d) ↔
      A343099.hPrim d ≤ 2 ^ (d.primeFactors.card - 1) :=
  hPrim_le_nCount_iff_pow hsf hb.1 hd (fun p hp => by
    obtain ⟨hpp, hpd, -⟩ := Nat.mem_primeFactors.mp hp
    exact primeSupport_of_bad hL hb hpp hpd)

/-- **One-sided Gauss' bad bound gives the archive's squarefree Gauss inequality
on the branch where the archive actually uses it.** -/
theorem hPrim_le_nCount_of_bad_unconditional (hL : LegendreThreeSquares)
    {d : ℕ} (hsf : Squarefree d) (hb : A343099.Bad d) (hd : 3 < d)
    (hupper : A343099.hPrim d ≤ 2 ^ (d.primeFactors.card - 1)) :
    A343099.hPrim d ≤ A343099.Orbit.nCount d :=
  (hPrim_le_nCount_iff_pow_of_bad hL hsf hb hd).mpr hupper

#print axioms A343099.RootLower.primeSupport_of_bad
#print axioms A343099.RootLower.nCount_eq_two_pow_of_bad
#print axioms A343099.RootLower.hPrim_le_nCount_iff_pow_of_bad
#print axioms A343099.RootLower.hPrim_le_nCount_of_bad_unconditional

/-! ## §4c. Capstone: on the bad branch the class number is pinned exactly -/

/-- **`H(d) = 2 ^ (ω d - 1) = #{2a²+b² = d}` on the bad branch.**  The lower bound
is `A343099.Boundary.boundaryFormLowerBound` (ambiguous forms), the upper bound is
the native target, and the middle equality is the exact repeated-pair count.  So
the native upper bound on a bad squarefree `d` is not an inequality but an
identity for `hPrim d`. -/
theorem hPrim_eq_two_pow_of_bad (hL : LegendreThreeSquares) {d : ℕ}
    (hsf : Squarefree d) (hb : A343099.Bad d) (hd : 3 < d)
    (hupper : A343099.hPrim d ≤ 2 ^ (d.primeFactors.card - 1)) :
    A343099.hPrim d = 2 ^ (d.primeFactors.card - 1) ∧
      A343099.hPrim d = A343099.Orbit.nCount d := by
  have hlow : 2 ^ (d.primeFactors.card - 1) ≤ A343099.hPrim d :=
    A343099.Boundary.boundaryFormLowerBound d hb.1 (by omega)
  have hexact : A343099.Orbit.nCount d = 2 ^ (d.primeFactors.card - 1) :=
    nCount_eq_two_pow_of_bad hL hsf hb hd
  exact ⟨le_antisymm hupper hlow, by rw [hexact]; exact le_antisymm hupper hlow⟩

#print axioms A343099.RootLower.hPrim_eq_two_pow_of_bad

/-! ## §4d. Route B implies the native bad upper bound -/

/-- The archive's `SquarefreeGauss` (`erdos-code/.../odproof-handoff/candidate/GaussCount.lean`),
transcribed into the project's own vocabulary.  The archive states it with its own
`r3` (all signed representations) and its own `Cutoff.h` (the boxed reduced-form
count); for squarefree `d ≡ 3 (mod 8)` those agree with `r3prim` and `hPrim`
(every representation of a squarefree `d` is primitive, and the class number is the
reduced primitive form count). -/
def SquarefreeGauss : Prop :=
  ∀ d : ℕ, Squarefree d → d % 8 = 3 → 3 < d →
    24 * A343099.hPrim d ≤ A343099.Orbit.r3prim d

/-- `SquarefreeGauss` is implied by `OneSidedGauss`: it is strictly weaker. -/
theorem squarefreeGauss_of_oneSidedGauss (h : A343099.OneSidedGauss) : SquarefreeGauss :=
  fun d _ h8 hd => h d h8 hd

/-- `Dset` is empty for bad `n`: a strictly increasing primitive representation is
a representation by three distinct positive odd squares. -/
theorem Dset_card_eq_zero_of_bad {n : ℕ} (hb : A343099.Bad n) :
    (A343099.Count.Dset n).card = 0 := by
  have hempty : A343099.Count.Dset n = ∅ := by
    rw [← Finset.not_nonempty_iff_eq_empty]
    intro hne
    obtain ⟨p, hp⟩ := hne
    obtain ⟨h0, h1, h2, hc, hs⟩ := A343099.Count.mem_Dset.mp hp
    obtain ⟨hox, hoy, hoz⟩ := A343099.Orbit.all_odd_of_sum_sq hs hb.1
    exact hb.2 (hs ▸ A343099.Orbit.repr_of_lt_odd hox hoy hoz h1 h2)
  rw [hempty]
  simp

/-- On the bad branch the primitive three-square count is at most
`24 · 2 ^ (ω d - 1)`: every representation has a repeated coordinate. -/
theorem r3prim_le_twentyfour_pow_of_bad (hL : LegendreThreeSquares) {d : ℕ}
    (hsf : Squarefree d) (hb : A343099.Bad d) (hd : 3 < d) :
    A343099.Orbit.r3prim d ≤ 24 * 2 ^ (d.primeFactors.card - 1) := by
  have h1 : A343099.Orbit.r3prim d ≤ 48 * (A343099.Count.Dset d).card +
      24 * (A343099.Count.Rset d).card := A343099.Count.r3prim_le_count hb.1
  have h2 : (A343099.Count.Dset d).card = 0 := Dset_card_eq_zero_of_bad hb
  have h3 : (A343099.Count.Rset d).card = A343099.Orbit.nCount d := rfl
  rw [h2, h3, nCount_eq_two_pow_of_bad hL hsf hb hd] at h1
  omega

/-- **Route B implies the native bad upper bound.**  The archive's squarefree Gauss
inequality, applied on the bad branch, yields `hPrim d ≤ 2 ^ (ω d - 1)` — the
native route's target.  Together with `squarefreeGauss_of_oneSidedGauss` and
`hPrim_le_nCount_iff_pow_of_bad` this pins the logical relation of the routes. -/
theorem badUpper_of_squarefreeGauss (hL : LegendreThreeSquares) (h : SquarefreeGauss) :
    ∀ d : ℕ, Squarefree d → A343099.Bad d → 3 < d →
      A343099.hPrim d ≤ 2 ^ (d.primeFactors.card - 1) := by
  intro d hsf hb hd
  have hg : 24 * A343099.hPrim d ≤ A343099.Orbit.r3prim d := h d hsf hb.1 hd
  have hb' := r3prim_le_twentyfour_pow_of_bad hL hsf hb hd
  exact Nat.le_of_mul_le_mul_left (le_trans hg hb') (by norm_num)

#print axioms A343099.RootLower.squarefreeGauss_of_oneSidedGauss
#print axioms A343099.RootLower.Dset_card_eq_zero_of_bad
#print axioms A343099.RootLower.r3prim_le_twentyfour_pow_of_bad
#print axioms A343099.RootLower.badUpper_of_squarefreeGauss

/-! ## §4e. Bridging the archive's literal definitions

`GaussCount.lean` states `SquarefreeGauss` with its own `r3` (all signed
representations in the `[-d,d]³` box, no primitivity) and its own `Cutoff.h`
(the boxed reduced-form count with the `-a < b` convention).  These are
restated here, and the two comparisons needed to transport the statement are
proved: every boxed representation of a squarefree `d` is primitive, and every
reduced primitive form satisfies the archive's predicate. -/

/-- The archive's `GaussCount.r3`: all signed ordered integer representations of
`d` inside the box `[-d,d]³`, with no primitivity condition. -/
def r3AllForms (d : ℕ) : Finset (ℤ × ℤ × ℤ) :=
  ((Finset.Icc (-(d : ℤ)) (d : ℤ)) ×ˢ ((Finset.Icc (-(d : ℤ)) (d : ℤ)) ×ˢ
      (Finset.Icc (-(d : ℤ)) (d : ℤ)))).filter
    (fun t : ℤ × ℤ × ℤ => t.1 ^ 2 + t.2.1 ^ 2 + t.2.2 ^ 2 = (d : ℤ))

/-- The archive's `GaussCount.r3` as a number. -/
def r3All (d : ℕ) : ℕ := (r3AllForms d).card

/-- The archive's `Cutoff.reducedForms`: the boxed reduced-form count with the
`-a < b` boundary convention. -/
def archiveForms (d : ℕ) : Finset (ℤ × ℤ × ℤ) :=
  ((Finset.Icc (1 : ℤ) (d : ℤ)) ×ˢ ((Finset.Icc (-(d : ℤ)) (d : ℤ)) ×ˢ
      (Finset.Icc (1 : ℤ) (d : ℤ)))).filter
    (fun f : ℤ × ℤ × ℤ => -f.1 < f.2.1 ∧ f.2.1 ≤ f.1 ∧ f.1 ≤ f.2.2 ∧
      (f.1 = f.2.2 → 0 ≤ f.2.1) ∧ 4 * f.1 * f.2.2 - f.2.1 ^ 2 = (d : ℤ) ∧
      Nat.gcd f.1.natAbs (Nat.gcd f.2.1.natAbs f.2.2.natAbs) = 1)

/-- The archive's `Cutoff.h` as a number. -/
def archiveH (d : ℕ) : ℕ := (archiveForms d).card

/-- A representation of a **squarefree** `d` by three squares is automatically
primitive: the common divisor would have square dividing `d`. -/
theorem gcd_eq_one_of_squarefree {d : ℕ} (hsf : Squarefree d) {a b c : ℤ}
    (h : a ^ 2 + b ^ 2 + c ^ 2 = (d : ℤ)) : Int.gcd a (Int.gcd b c) = 1 := by
  set g : ℕ := Int.gcd a (Int.gcd b c) with hg
  have h1 : (g : ℤ) ∣ a := by
    rw [hg]
    exact Int.gcd_dvd_left a (Int.gcd b c)
  have h2 : (g : ℤ) ∣ b := by
    rw [hg]
    exact dvd_trans (Int.gcd_dvd_right a (Int.gcd b c)) (Int.gcd_dvd_left b c)
  have h3 : (g : ℤ) ∣ c := by
    rw [hg]
    exact dvd_trans (Int.gcd_dvd_right a (Int.gcd b c)) (Int.gcd_dvd_right b c)
  have hsq : ((g : ℤ)) ^ 2 ∣ (d : ℤ) := by
    rw [← h]
    exact dvd_add (dvd_add (pow_dvd_pow_of_dvd h1 2) (pow_dvd_pow_of_dvd h2 2))
      (pow_dvd_pow_of_dvd h3 2)
  have hnat : g * g ∣ d := by
    have h' : ((g ^ 2 : ℕ) : ℤ) ∣ (d : ℤ) := by
      rw [show ((g ^ 2 : ℕ) : ℤ) = ((g : ℤ)) ^ 2 by push_cast; ring]
      exact hsq
    have h'' : g ^ 2 ∣ d := Int.ofNat_dvd.mp h'
    rwa [pow_two] at h''
  have hunit : IsUnit g := hsf g hnat
  have hone : g = 1 := Nat.isUnit_iff.mp hunit
  rw [hg] at hone
  exact hone

/-- Every boxed representation of a squarefree `d` is primitive, so the archive's
`r3` is bounded by the project's `r3prim`. -/
theorem r3AllForms_subset {d : ℕ} (hsf : Squarefree d) :
    r3AllForms d ⊆ A343099.Orbit.primRepTriples d := by
  intro t ht
  simp only [r3AllForms, A343099.Orbit.primRepTriples, Finset.mem_filter] at ht ⊢
  exact ⟨ht.1, ht.2, gcd_eq_one_of_squarefree hsf ht.2⟩

/-- Consequently `r3All d ≤ r3prim d` for squarefree `d`. -/
theorem r3All_le_r3prim {d : ℕ} (hsf : Squarefree d) :
    r3All d ≤ A343099.Orbit.r3prim d := by
  have := Finset.card_le_card (r3AllForms_subset hsf)
  simpa [r3All, A343099.Orbit.r3prim] using this

/-- Every reduced primitive form satisfies the archive's `-a < b` predicate. -/
theorem reducedPrimFormTriples_subset_archiveForms (d : ℕ) :
    A343099.reducedPrimFormTriples d ⊆ archiveForms d := by
  intro t ht
  simp only [A343099.reducedPrimFormTriples, archiveForms, Finset.mem_filter,
    Finset.mem_product, Finset.mem_Icc] at ht ⊢
  obtain ⟨hbox, h1, h2, h3, h4, h5, h6⟩ := ht
  obtain ⟨ha, hb, hc⟩ := hbox
  have ha1 : (1 : ℤ) ≤ t.1 := ha.1
  have hble : -t.1 ≤ t.2.1 ∧ t.2.1 ≤ t.1 := abs_le.mp h2
  have hlt : -t.1 < t.2.1 := by
    rcases lt_or_eq_of_le hble.1 with hlt | heq
    · exact hlt
    · exfalso
      have habs : t.1 = |t.2.1| := by rw [← heq, abs_neg, abs_of_nonneg]; linarith
      have hb0 : 0 ≤ t.2.1 := h4 habs
      linarith
  have hgcd : Nat.gcd t.1.natAbs (Nat.gcd t.2.1.natAbs t.2.2.natAbs) = 1 := by
    simpa [Int.gcd, Int.natAbs_natCast] using h6
  exact ⟨⟨ha, hb, hc⟩, hlt, hble.2, h3, h5, by linarith, hgcd⟩

/-- Consequently `hPrim d ≤ archiveH d`. -/
theorem hPrim_le_archiveH (d : ℕ) : A343099.hPrim d ≤ archiveH d := by
  have := Finset.card_le_card (reducedPrimFormTriples_subset_archiveForms d)
  simpa [A343099.hPrim, archiveH] using this

/-- **The archive's literal `SquarefreeGauss` implies the native bad upper bound.**
This is the same statement as `badUpper_of_squarefreeGauss`, now for the archive's
own `r3` and `Cutoff.h`. -/
theorem badUpper_of_archiveGauss (hL : LegendreThreeSquares)
    (h : ∀ d : ℕ, Squarefree d → d % 8 = 3 → 3 < d → 24 * archiveH d ≤ r3All d) :
    ∀ d : ℕ, Squarefree d → A343099.Bad d → 3 < d →
      A343099.hPrim d ≤ 2 ^ (d.primeFactors.card - 1) := by
  intro d hsf hb hd
  have hbridge : SquarefreeGauss := by
    intro e hesf he8 hed
    have h1 : 24 * A343099.hPrim e ≤ 24 * archiveH e :=
      Nat.mul_le_mul_left 24 (hPrim_le_archiveH e)
    have h2 : r3All e ≤ A343099.Orbit.r3prim e := r3All_le_r3prim hesf
    exact le_trans h1 (le_trans (h e hesf he8 hed) h2)
  exact badUpper_of_squarefreeGauss hL hbridge d hsf hb hd

/-- The other inclusion is trivial: `r3AllForms` imposes fewer conditions. -/
theorem primRepTriples_subset_r3AllForms (d : ℕ) :
    A343099.Orbit.primRepTriples d ⊆ r3AllForms d := by
  intro t ht
  simp only [A343099.Orbit.primRepTriples, r3AllForms, Finset.mem_filter] at ht ⊢
  exact ⟨ht.1, ht.2.1⟩

/-- For squarefree `d` the archive's `r3` is exactly the project's `r3prim`. -/
theorem r3All_eq_r3prim {d : ℕ} (hsf : Squarefree d) :
    r3All d = A343099.Orbit.r3prim d := by
  have h : r3AllForms d = A343099.Orbit.primRepTriples d :=
    Finset.Subset.antisymm (r3AllForms_subset hsf) (primRepTriples_subset_r3AllForms d)
  simpa [r3All, A343099.Orbit.r3prim] using congrArg Finset.card h

/-- Conversely, the archive's `-a < b` predicate is the project's reduced predicate. -/
theorem archiveForms_subset_reducedPrimFormTriples (d : ℕ) :
    archiveForms d ⊆ A343099.reducedPrimFormTriples d := by
  intro t ht
  simp only [archiveForms, A343099.reducedPrimFormTriples, Finset.mem_filter,
    Finset.mem_product, Finset.mem_Icc] at ht ⊢
  obtain ⟨hbox, h1, h2, h3, h4, h5, h6⟩ := ht
  obtain ⟨ha, hb, hc⟩ := hbox
  have hble : -t.1 ≤ t.2.1 := le_of_lt h1
  have habs : |t.2.1| ≤ t.1 := abs_le.mpr ⟨hble, h2⟩
  have hpos : t.1 = |t.2.1| → 0 ≤ t.2.1 := by
    intro he
    by_contra hneg
    push_neg at hneg
    have habs' : |t.2.1| = -t.2.1 := abs_of_neg hneg
    rw [habs'] at he
    linarith
  have hgcd : Int.gcd t.1 (Int.gcd t.2.1 t.2.2) = 1 := by
    simpa [Int.gcd, Int.natAbs_natCast] using h6
  exact ⟨⟨ha, hb, hc⟩, by linarith, habs, h3, hpos, h4, hgcd⟩

/-- The archive's `Cutoff.h` is exactly `hPrim`. -/
theorem archiveH_eq_hPrim (d : ℕ) : archiveH d = A343099.hPrim d := by
  have h : archiveForms d = A343099.reducedPrimFormTriples d :=
    Finset.Subset.antisymm (archiveForms_subset_reducedPrimFormTriples d)
      (reducedPrimFormTriples_subset_archiveForms d)
  simpa [archiveH, A343099.hPrim] using congrArg Finset.card h

/-- **The archive's literal `SquarefreeGauss` is implied by `OneSidedGauss`.**  So
Route B is exactly `OneSidedGauss` restricted to squarefree inputs. -/
theorem archiveGauss_of_oneSidedGauss (h : A343099.OneSidedGauss) :
    ∀ d : ℕ, Squarefree d → d % 8 = 3 → 3 < d → 24 * archiveH d ≤ r3All d := by
  intro d hsf h8 hd
  rw [archiveH_eq_hPrim, r3All_eq_r3prim hsf]
  exact h d h8 hd

#print axioms A343099.RootLower.primRepTriples_subset_r3AllForms
#print axioms A343099.RootLower.r3All_eq_r3prim
#print axioms A343099.RootLower.archiveForms_subset_reducedPrimFormTriples
#print axioms A343099.RootLower.archiveH_eq_hPrim
#print axioms A343099.RootLower.archiveGauss_of_oneSidedGauss
#print axioms A343099.RootLower.gcd_eq_one_of_squarefree
#print axioms A343099.RootLower.r3AllForms_subset
#print axioms A343099.RootLower.r3All_le_r3prim
#print axioms A343099.RootLower.reducedPrimFormTriples_subset_archiveForms
#print axioms A343099.RootLower.hPrim_le_archiveH
#print axioms A343099.RootLower.badUpper_of_archiveGauss

/-! ## §5. Axiom audit and kernel checks -/

/-- End-to-end application at `n = 11`: one repeated pair, matching `2 ^ (1-1)`. -/
theorem check_eleven : A343099.Root.nCountM 11 = 2 ^ ((11).primeFactors.card - 1) :=
  nCountM_eq_two_pow (by decide +kernel) (by decide +kernel) (by norm_num)
    (by decide +kernel)

/-- End-to-end application at `n = 627 = 3 · 11 · 19`: `2 ^ (3-1) = 4` pairs. -/
theorem check_627 : A343099.Root.nCountM 627 = 2 ^ 2 := by
  rw [nCountM_eq_two_pow (by decide +kernel) (by decide +kernel) (by norm_num)
    (by decide +kernel)]
  decide +kernel

#print axioms A343099.RootLower.card_rootSet_prime
#print axioms A343099.RootLower.card_rootSet_eq_two_pow
#print axioms A343099.RootLower.nCount_eq_two_pow
#print axioms A343099.RootLower.nCountM_eq_two_pow
#print axioms A343099.RootLower.two_pow_le_nCount
#print axioms A343099.RootLower.hPrim_le_nCount_iff_pow
#print axioms A343099.RootLower.hPrim_le_nCount_of_bad
#print axioms A343099.RootLower.check_eleven
#print axioms A343099.RootLower.check_627

end A343099.RootLower

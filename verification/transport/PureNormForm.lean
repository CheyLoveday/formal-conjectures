import Mathlib.Algebra.Quaternion
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Push
import Mathlib.Tactic.Linarith

/-!
# Pure-quaternion reduced-norm form layer (A343099 prime transport)

Facts about *pure* integral Hamilton quaternions used by
`source/prime-transport/PROOF.md` (PT2/PT3), and the obstruction that forces PT2
to use non-pure quaternions.

1. `re_eq_zero_iff_star_eq_neg`, `normSq_eq_three_squares` : purity is trace zero and
   the reduced norm of a pure element is a sum of three squares.
2. `no_pure_norm_of_mod_eight_seven` : no pure integral quaternion has reduced norm
   `≡ 7 (mod 8)`.  Hence the "integral *pure* `β` with `N β = p`" form of the
   norm-`p` lift is **false** for `p ≡ 7 (mod 8)`; PT2's `β` must be non-pure
   (its pigeonhole difference `B` and the normalised `B conj δ / 2`, `B conj δ / 3`
   are non-pure).  `counterexample_187_7` is the smallest transport instance.
3. `pure_coords_odd` : if a pure integral quaternion has norm `≡ 3 (mod 8)` then all
   three imaginary coordinates are odd, hence nonzero (PT3's parity claim for `α'`).
4. `pure_anticomm_iff`, `exists_pure_norm_two_anticommuting_of_repeated` : two pure
   quaternions anticommute iff their coordinate dot product vanishes; so a repeated
   absolute coordinate produces the pure integral norm-two `v` of PT3.
5. `dvd_normSq_of_eigen` : the divisibility heart of PT2 -- if `(α - r) B = p δ`
   with `α` pure and `p` coprime to `r`, then `p ∣ N B`.
-/

namespace A343099.PureNormForm

open Quaternion

/-! ### 1. Purity and the three-square norm form -/

/-- Purity (conjugate = negative) is exactly vanishing real/trace part. -/
theorem re_eq_zero_iff_star_eq_neg {q : Quaternion ℤ} : q.re = 0 ↔ star q = -q :=
  Quaternion.star_eq_neg.symm

/-- The reduced norm of a pure integral quaternion is a sum of three squares. -/
theorem normSq_eq_three_squares {q : Quaternion ℤ} (h : q.re = 0) :
    Quaternion.normSq q = q.imI ^ 2 + q.imJ ^ 2 + q.imK ^ 2 := by
  rw [Quaternion.normSq_def', h]
  ring

/-! ### 2. The mod-8 obstruction: no pure element of norm `≡ 7 (mod 8)` -/

/-- In `ZMod 8` a sum of three squares is never `7` (squares are `0, 1, 4`). -/
theorem zmod8_three_squares_ne_seven : ∀ a b c : ZMod 8, a ^ 2 + b ^ 2 + c ^ 2 ≠ 7 := by
  decide

/-- No integer is `7 mod 8` as a sum of three squares. -/
theorem not_three_squares_of_mod_eight_seven {x y z n : ℤ}
    (h : x ^ 2 + y ^ 2 + z ^ 2 = n) (hn : n % 8 = 7) : False := by
  have hmod : ((n % 8 : ℤ) : ZMod 8) = 7 := by
    rw [hn]
    norm_num
  have h7 : (n : ZMod 8) = 7 := (ZMod.intCast_mod n 8).symm.trans hmod
  have hZ : ((x ^ 2 + y ^ 2 + z ^ 2 : ℤ) : ZMod 8) = 7 := by
    rw [h, h7]
  push_cast at hZ
  exact zmod8_three_squares_ne_seven _ _ _ hZ

/-- A pure integral quaternion never has reduced norm `≡ 7 (mod 8)`. -/
theorem no_pure_normSq_mod_eight_seven {q : Quaternion ℤ} (h : q.re = 0)
    (hn : Quaternion.normSq q % 8 = 7) : False := by
  rw [normSq_eq_three_squares h] at hn
  exact not_three_squares_of_mod_eight_seven rfl hn

/-- No pure integral quaternion has reduced norm `p` when `p ≡ 7 (mod 8)`.

This is the correction the transport needs: PT2 of the proof must produce a
*non-pure* `β`. -/
theorem no_pure_norm_of_mod_eight_seven {p : ℤ} (hp : p % 8 = 7) :
    ¬ ∃ q : Quaternion ℤ, q.re = 0 ∧ Quaternion.normSq q = p := by
  rintro ⟨q, hq, hn⟩
  exact no_pure_normSq_mod_eight_seven hq (by rw [hn]; exact hp)

/-- No pure integral quaternion of reduced norm `7`. -/
theorem no_pure_normSq_seven (q : Quaternion ℤ) (h : q.re = 0) :
    Quaternion.normSq q ≠ 7 := by
  intro h7
  exact no_pure_normSq_mod_eight_seven h (by rw [h7]; norm_num)

/-- The smallest transport instance in which the **pure** norm-`p` lift fails:
`d = 187 = 2·3² + 13²` (squarefree, `≡ 3 (mod 8)`), `p = 7`, `r = 3` with
`r² ≡ -d (mod 7)`, and `3p² = 147 ≤ 187 = d`.  So the pure form of the core is
false exactly in the regime PT5 uses, and PT2's `β` has to be non-pure. -/
theorem counterexample_187_7 :
    (187 : ℤ) = 2 * 3 ^ 2 + 13 ^ 2 ∧ (3 : ℤ) ^ 2 % 7 = (-187) % 7 ∧ 3 * 7 ^ 2 ≤ 187 ∧
      ¬ ∃ q : Quaternion ℤ, q.re = 0 ∧ Quaternion.normSq q = 7 := by
  refine ⟨by norm_num, by norm_num, by norm_num, no_pure_norm_of_mod_eight_seven (by norm_num)⟩

/-! ### 2b. The Hurwitz (maximal) order is obstructed too -/

/-- In `ZMod 4`, three squares summing to `0` must each be `0`. -/
theorem zmod4_three_squares_eq_zero :
    ∀ a b c : ZMod 4, a ^ 2 + b ^ 2 + c ^ 2 = 0 → a ^ 2 = 0 ∧ b ^ 2 = 0 ∧ c ^ 2 = 0 := by
  decide

/-- In `ZMod 4`, an odd square is never `0`. -/
theorem zmod4_odd_sq_ne_zero : ∀ t : ZMod 4, (2 * t + 1) ^ 2 ≠ 0 := by
  decide

/-- An integer whose residue class mod 4 has square zero is even. -/
theorem two_dvd_of_zmod4_sq_eq_zero {a : ℤ} (h : ((a : ZMod 4)) ^ 2 = 0) : (2 : ℤ) ∣ a := by
  by_contra hodd
  rcases Int.even_or_odd' a with ⟨k, hk | hk⟩
  · exact hodd ⟨k, hk⟩
  · rw [hk] at h
    have hk' : ((2 * k + 1 : ℤ) : ZMod 4) = 2 * (k : ZMod 4) + 1 := by
      push_cast
      ring
    rw [hk'] at h
    exact zmod4_odd_sq_ne_zero (k : ZMod 4) h

/-- **All orders are obstructed.**  `4p` is not a sum of three squares when
`p ≡ 7 (mod 8)`.  Pure elements of the maximal (Hurwitz) order
`Z[1, i, j, (1+i+j+k)/2]` have reduced norm `(x²+y²+z²)/4` with `x, y, z` odd, so
this rules out a pure norm-`p` lift there as well; together with
`no_pure_norm_of_mod_eight_seven` (the Lipschitz lattice) *no* integral pure
quaternion of norm `p ≡ 7 (mod 8)` exists in any of the natural orders. -/
theorem not_three_squares_four_mul_of_mod_eight_seven {p : ℤ} (hp : p % 8 = 7) :
    ¬ ∃ x y z : ℤ, x ^ 2 + y ^ 2 + z ^ 2 = 4 * p := by
  rintro ⟨x, y, z, h⟩
  have hZ : ((x : ZMod 4)) ^ 2 + ((y : ZMod 4)) ^ 2 + ((z : ZMod 4)) ^ 2 = 0 := by
    have hc : ((4 * p : ℤ) : ZMod 4) = 0 := by
      rw [ZMod.intCast_zmod_eq_zero_iff_dvd]
      exact ⟨p, by ring⟩
    have hgoal : ((x ^ 2 + y ^ 2 + z ^ 2 : ℤ) : ZMod 4) = 0 := by rw [h]; exact hc
    push_cast at hgoal
    simpa using hgoal
  obtain ⟨hx, hy, hz⟩ := zmod4_three_squares_eq_zero _ _ _ hZ
  obtain ⟨x', rfl⟩ := two_dvd_of_zmod4_sq_eq_zero hx
  obtain ⟨y', rfl⟩ := two_dvd_of_zmod4_sq_eq_zero hy
  obtain ⟨z', rfl⟩ := two_dvd_of_zmod4_sq_eq_zero hz
  have h' : (2 * x') ^ 2 + (2 * y') ^ 2 + (2 * z') ^ 2 = 4 * p := h
  have e : (2 * x') ^ 2 + (2 * y') ^ 2 + (2 * z') ^ 2 = 4 * (x' ^ 2 + y' ^ 2 + z' ^ 2) := by
    ring
  rw [e] at h'
  have hp' : x' ^ 2 + y' ^ 2 + z' ^ 2 = p := by omega
  exact not_three_squares_of_mod_eight_seven hp' hp

/-! ### 3. Parity: norm `≡ 3 (mod 8)` forces odd, nonzero pure coordinates -/

/-- In `ZMod 8`, three squares summing to `3` must each be `1`. -/
theorem zmod8_three_squares_eq_three :
    ∀ a b c : ZMod 8, a ^ 2 + b ^ 2 + c ^ 2 = 3 → a ^ 2 = 1 ∧ b ^ 2 = 1 ∧ c ^ 2 = 1 := by
  decide

/-- In `ZMod 8` twice a square is never `1`. -/
theorem zmod8_two_mul_sq_ne_one : ∀ t : ZMod 8, (2 * t) ^ 2 ≠ 1 := by
  decide

/-- An integer whose residue class mod 8 has square one is odd. -/
theorem not_two_dvd_of_zmod8_sq_eq_one {a : ℤ} (h : ((a : ZMod 8)) ^ 2 = 1) :
    ¬ (2 : ℤ) ∣ a := by
  rintro ⟨k, rfl⟩
  have hk : ((2 * k : ℤ) : ZMod 8) = 2 * (k : ZMod 8) := by
    push_cast
    ring
  rw [hk] at h
  exact zmod8_two_mul_sq_ne_one (k : ZMod 8) h

/-- **PT3 parity.**  A pure integral quaternion of reduced norm `≡ 3 (mod 8)` has all
three imaginary coordinates odd. -/
theorem pure_coords_odd {q : Quaternion ℤ} (hq : q.re = 0)
    (h : Quaternion.normSq q % 8 = 3) :
    ¬ (2 : ℤ) ∣ q.imI ∧ ¬ (2 : ℤ) ∣ q.imJ ∧ ¬ (2 : ℤ) ∣ q.imK := by
  rw [normSq_eq_three_squares hq] at h
  have hZ : ((q.imI : ZMod 8)) ^ 2 + ((q.imJ : ZMod 8)) ^ 2 + ((q.imK : ZMod 8)) ^ 2 = 3 := by
    have hcast : (((q.imI ^ 2 + q.imJ ^ 2 + q.imK ^ 2 : ℤ)) : ZMod 8) = ((3 : ℤ) : ZMod 8) := by
      rw [ZMod.intCast_eq_intCast_iff']
      simpa using h
    push_cast at hcast
    simpa using hcast
  obtain ⟨h1, h2, h3⟩ := zmod8_three_squares_eq_three _ _ _ hZ
  exact ⟨not_two_dvd_of_zmod8_sq_eq_one h1, not_two_dvd_of_zmod8_sq_eq_one h2,
    not_two_dvd_of_zmod8_sq_eq_one h3⟩

/-- Consequently the three imaginary coordinates are nonzero. -/
theorem pure_coords_ne_zero {q : Quaternion ℤ} (hq : q.re = 0)
    (h : Quaternion.normSq q % 8 = 3) : q.imI ≠ 0 ∧ q.imJ ≠ 0 ∧ q.imK ≠ 0 := by
  obtain ⟨h1, h2, h3⟩ := pure_coords_odd hq h
  refine ⟨fun hz => h1 ?_, fun hz => h2 ?_, fun hz => h3 ?_⟩
  · rw [hz]; exact dvd_zero 2
  · rw [hz]; exact dvd_zero 2
  · rw [hz]; exact dvd_zero 2

/-! ### 4. Anticommutation of pure quaternions -/

/-- The real part of the anticommutator of two pure quaternions is minus twice their
dot product. -/
theorem pure_mul_add_swap_re {p r : Quaternion ℤ} (hp : p.re = 0) (hr : r.re = 0) :
    (p * r + r * p).re = -2 * (p.imI * r.imI + p.imJ * r.imJ + p.imK * r.imK) := by
  simp [Quaternion.re_mul, hp, hr] <;> ring

/-- The imaginary parts of the anticommutator of two pure quaternions vanish. -/
theorem pure_mul_add_swap_im {p r : Quaternion ℤ} (hp : p.re = 0) (hr : r.re = 0) :
    (p * r + r * p).imI = 0 ∧ (p * r + r * p).imJ = 0 ∧ (p * r + r * p).imK = 0 := by
  refine ⟨?_, ?_, ?_⟩
  · simp [Quaternion.imI_mul, hp, hr] <;> ring
  · simp [Quaternion.imJ_mul, hp, hr] <;> ring
  · simp [Quaternion.imK_mul, hp, hr] <;> ring

/-- Two pure quaternions anticommute iff their coordinate dot product vanishes. -/
theorem pure_anticomm_iff {p r : Quaternion ℤ} (hp : p.re = 0) (hr : r.re = 0) :
    p * r = -(r * p) ↔ p.imI * r.imI + p.imJ * r.imJ + p.imK * r.imK = 0 := by
  have hre := pure_mul_add_swap_re hp hr
  obtain ⟨himI, himJ, himK⟩ := pure_mul_add_swap_im hp hr
  constructor
  · intro h
    have h0 : p * r + r * p = 0 := by rw [h]; simp
    have h1 := congrArg (fun q : Quaternion ℤ => q.re) h0
    rw [hre] at h1
    simp only [Quaternion.re_zero] at h1
    omega
  · intro hdot
    have h0 : p * r + r * p = 0 := by
      ext <;> simp [hre, himI, himJ, himK, hdot]
    rw [eq_neg_iff_add_eq_zero]
    exact h0

/-- **PT3's norm-two `v`.**  If the first two imaginary coordinates of a pure
quaternion have equal squares (the "repeated absolute coordinate" of a bad `d`),
then there is a pure integral quaternion `v` of reduced norm two that anticommutes
with it. -/
theorem exists_pure_norm_two_anticommuting_ij {q : Quaternion ℤ} (hq : q.re = 0)
    (hrep : q.imI ^ 2 = q.imJ ^ 2) :
    ∃ v : Quaternion ℤ, v.re = 0 ∧ Quaternion.normSq v = 2 ∧ v * q = -(q * v) := by
  have hfac : (q.imI - q.imJ) * (q.imI + q.imJ) = 0 := by
    have : (q.imI - q.imJ) * (q.imI + q.imJ) = q.imI ^ 2 - q.imJ ^ 2 := by ring
    rw [this, hrep, sub_self]
  rcases mul_eq_zero.mp hfac with hdiff | hsum
  · have heq : q.imI = q.imJ := by omega
    refine ⟨⟨0, 1, -1, 0⟩, rfl, ?_, ?_⟩
    · rw [Quaternion.normSq_def']
      norm_num
    · rw [pure_anticomm_iff (p := ⟨0, 1, -1, 0⟩) (r := q) rfl hq]
      simp [heq]
  · have heq : q.imI = -q.imJ := by omega
    refine ⟨⟨0, 1, 1, 0⟩, rfl, ?_, ?_⟩
    · rw [Quaternion.normSq_def']
      norm_num
    · rw [pure_anticomm_iff (p := ⟨0, 1, 1, 0⟩) (r := q) rfl hq]
      simp [heq]

/-- Same, for any one of the three coordinate pairs. -/
theorem exists_pure_norm_two_anticommuting_of_repeated {q : Quaternion ℤ} (hq : q.re = 0)
    (hrep : q.imI ^ 2 = q.imJ ^ 2 ∨ q.imI ^ 2 = q.imK ^ 2 ∨ q.imJ ^ 2 = q.imK ^ 2) :
    ∃ v : Quaternion ℤ, v.re = 0 ∧ Quaternion.normSq v = 2 ∧ v * q = -(q * v) := by
  rcases hrep with h | h | h
  · exact exists_pure_norm_two_anticommuting_ij hq h
  · have hfac : (q.imI - q.imK) * (q.imI + q.imK) = 0 := by
      have : (q.imI - q.imK) * (q.imI + q.imK) = q.imI ^ 2 - q.imK ^ 2 := by ring
      rw [this, h, sub_self]
    rcases mul_eq_zero.mp hfac with hdiff | hsum
    · have heq : q.imI = q.imK := by omega
      refine ⟨⟨0, 1, 0, -1⟩, rfl, ?_, ?_⟩
      · rw [Quaternion.normSq_def']
        norm_num
      · rw [pure_anticomm_iff (p := ⟨0, 1, 0, -1⟩) (r := q) rfl hq]
        simp [heq]
    · have heq : q.imI = -q.imK := by omega
      refine ⟨⟨0, 1, 0, 1⟩, rfl, ?_, ?_⟩
      · rw [Quaternion.normSq_def']
        norm_num
      · rw [pure_anticomm_iff (p := ⟨0, 1, 0, 1⟩) (r := q) rfl hq]
        simp [heq]
  · have hfac : (q.imJ - q.imK) * (q.imJ + q.imK) = 0 := by
      have : (q.imJ - q.imK) * (q.imJ + q.imK) = q.imJ ^ 2 - q.imK ^ 2 := by ring
      rw [this, h, sub_self]
    rcases mul_eq_zero.mp hfac with hdiff | hsum
    · have heq : q.imJ = q.imK := by omega
      refine ⟨⟨0, 0, 1, -1⟩, rfl, ?_, ?_⟩
      · rw [Quaternion.normSq_def']
        norm_num
      · rw [pure_anticomm_iff (p := ⟨0, 0, 1, -1⟩) (r := q) rfl hq]
        simp [heq]
    · have heq : q.imJ = -q.imK := by omega
      refine ⟨⟨0, 0, 1, 1⟩, rfl, ?_, ?_⟩
      · rw [Quaternion.normSq_def']
        norm_num
      · rw [pure_anticomm_iff (p := ⟨0, 0, 1, 1⟩) (r := q) rfl hq]
        simp [heq]

/-- **PT3 interface, in the form the transport uses.**  If a pure integral
quaternion has three not-pairwise-distinct squared coordinates (which for a bad `d`
is exactly what `A343099.ThreeSquares.not_pairwise_distinct_squares_of_bad`
supplies for a primitive three-square representation), then the pure integral
norm-two anticommuting `v` exists. -/
theorem exists_pure_norm_two_anticommuting_of_not_pairwise {q : Quaternion ℤ}
    (hq : q.re = 0)
    (h : ¬ (q.imI ^ 2 ≠ q.imJ ^ 2 ∧ q.imI ^ 2 ≠ q.imK ^ 2 ∧ q.imJ ^ 2 ≠ q.imK ^ 2)) :
    ∃ v : Quaternion ℤ, v.re = 0 ∧ Quaternion.normSq v = 2 ∧ v * q = -(q * v) := by
  have hd : q.imI ^ 2 = q.imJ ^ 2 ∨ q.imI ^ 2 = q.imK ^ 2 ∨ q.imJ ^ 2 = q.imK ^ 2 := by
    by_contra hc
    push_neg at hc
    exact h hc
  exact exists_pure_norm_two_anticommuting_of_repeated hq hd

/-! ### 5. The divisibility heart of PT2 -/

/-- **PT2 divisibility.**  If `α` is pure, `(α - r) B = p δ` and `p` is coprime to `r`
(in the explicit form `∀ c, p ∣ r * c → p ∣ c`), then `p ∣ N B`.

`B` is *not* assumed pure: exactly as in PT2, `B` is a difference of two lattice
points in the eigenline congruence. -/
theorem dvd_normSq_of_eigen {α B δ : Quaternion ℤ} {r p : ℤ} (hα : α.re = 0)
    (h : (α - (r : Quaternion ℤ)) * B = (p : Quaternion ℤ) * δ)
    (hcop : ∀ c : ℤ, p ∣ r * c → p ∣ c) : p ∣ Quaternion.normSq B := by
  have h2 : (α - (r : Quaternion ℤ)) * (B * star B) = (p : Quaternion ℤ) * (δ * star B) := by
    rw [← mul_assoc, h, mul_assoc]
  rw [Quaternion.self_mul_star] at h2
  have h3 := congrArg (fun q : Quaternion ℤ => q.re) h2
  simp [Quaternion.re_mul, hα] at h3
  obtain ⟨c, hc⟩ : ∃ c : ℤ, -(r * Quaternion.normSq B) = p * c := ⟨_, h3⟩
  have hneg : p ∣ -(r * Quaternion.normSq B) := ⟨c, hc⟩
  exact hcop _ (dvd_neg.mp hneg)

/-- The arithmetic conclusion of PT2.2: a positive norm divisible by `p` and below
`4p` is `p`, `2p` or `3p`. -/
theorem eq_or_two_or_three_mul {N p : ℤ} (hp : 0 < p) (hdvd : p ∣ N) (h0 : 0 < N)
    (hlt : N < 4 * p) : N = p ∨ N = 2 * p ∨ N = 3 * p := by
  obtain ⟨k, rfl⟩ := hdvd
  have hk0 : 0 < k := by nlinarith
  have hk4 : k < 4 := by nlinarith
  have hk : k = 1 ∨ k = 2 ∨ k = 3 := by omega
  rcases hk with h | h | h
  · left; rw [h]; ring
  · right; left; rw [h]; ring
  · right; right; rw [h]; ring

/-! ### 5b. Adverse controls: badness is needed, and PrimeSupport on the bad list -/

/-- **Adverse control for `NoSmallSplit`.**  Without a badness hypothesis the bound
`4p^2 >= d` is false.  `d = 59` is squarefree, `= 3 (mod 8)`, `p = 3` is an odd
prime with `1^2 = -59 (mod 3)`, yet `4*3^2 = 36 < 59`; `59 = 1^2 + 3^2 + 7^2` has
three distinct odd squares (so `59` is *not* bad), and `[A,B,C] = [3,1,5]` is a
strictly interior reduced form of discriminant `-59`.  Any Lean statement of
`NoSmallSplit` must therefore carry `Bad d` (or the repeated-absolute-coordinate
hypothesis on `alpha'`). -/
theorem noSmallSplit_needs_bad :
    (1 : ℤ) ^ 2 % 3 = (-59) % 3 ∧ 4 * 3 ^ 2 < (59 : ℤ) ∧
      (59 : ℤ) = 1 ^ 2 + 3 ^ 2 + 7 ^ 2 ∧ (1 : ℤ) ^ 2 + 59 = 4 * 3 * 5 ∧
      -(3 : ℤ) < 1 ∧ (1 : ℤ) ≤ 3 ∧ (3 : ℤ) ≤ 5 ∧ 3 * 3 ^ 2 ≤ 59 := by
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num,
    by norm_num, by norm_num⟩

/-! ### 6. PT1's norm-two element and the PT2.2 conclusion -/

/-- The reduced norm of the PT1 seed `a·i + a·j + b·k` is `2a² + b²`. -/
theorem seed_normSq (a b : ℤ) :
    Quaternion.normSq (⟨0, a, a, b⟩ : Quaternion ℤ) = 2 * a ^ 2 + b ^ 2 := by
  rw [Quaternion.normSq_def']
  ring

/-- **PT1**: `u = i - j` is pure of norm two and anticommutes with every pure
`a·i + a·j + b·k`. -/
theorem ij_anticommutes (a b : ℤ) :
    (⟨0, 1, -1, 0⟩ : Quaternion ℤ) * (⟨0, a, a, b⟩ : Quaternion ℤ)
      = -((⟨0, a, a, b⟩ : Quaternion ℤ) * ⟨0, 1, -1, 0⟩) := by
  rw [pure_anticomm_iff (p := ⟨0, 1, -1, 0⟩) (r := ⟨0, a, a, b⟩) rfl rfl]
  simp

/-- **PT2.2 conclusion**: the eigenline difference `B` (nonzero, of norm below `4p`,
produced by the box pigeonhole) has reduced norm `p`, `2p` or `3p`. -/
theorem eigen_norm_eq_one_two_three {α B δ : Quaternion ℤ} {r p : ℤ}
    (hα : α.re = 0) (hp : 0 < p)
    (h : (α - (r : Quaternion ℤ)) * B = (p : Quaternion ℤ) * δ)
    (hcop : ∀ c : ℤ, p ∣ r * c → p ∣ c) (hB : B ≠ 0)
    (hbox : Quaternion.normSq B < 4 * p) :
    Quaternion.normSq B = p ∨ Quaternion.normSq B = 2 * p ∨ Quaternion.normSq B = 3 * p := by
  have hpos : 0 < Quaternion.normSq B := by
    rcases lt_trichotomy (Quaternion.normSq B) 0 with hlt | heq | hgt
    · exact absurd hlt (not_lt.mpr (Quaternion.normSq_nonneg))
    · exact absurd (Quaternion.normSq_eq_zero.mp heq) hB
    · exact hgt
  exact eq_or_two_or_three_mul hp (dvd_normSq_of_eigen hα h hcop) hpos hbox

#print axioms A343099.PureNormForm.noSmallSplit_needs_bad
#print axioms A343099.PureNormForm.ij_anticommutes
#print axioms A343099.PureNormForm.eigen_norm_eq_one_two_three
#print axioms A343099.PureNormForm.not_three_squares_four_mul_of_mod_eight_seven
#print axioms A343099.PureNormForm.no_pure_norm_of_mod_eight_seven
#print axioms A343099.PureNormForm.counterexample_187_7
#print axioms A343099.PureNormForm.pure_coords_odd
#print axioms A343099.PureNormForm.pure_anticomm_iff
#print axioms A343099.PureNormForm.exists_pure_norm_two_anticommuting_of_repeated
#print axioms A343099.PureNormForm.dvd_normSq_of_eigen

end A343099.PureNormForm

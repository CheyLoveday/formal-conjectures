/-
A343099 · prime transport, PT4.1: the nonzero centralizer coefficient `k ≠ 0`.

Lean 4.35.0 / Mathlib (same toolchain as `verification/transport/*`).  `import Mathlib`.
No `sorry`, no custom axioms, no `native_decide`.

The upstream PT4 step (`source/prime-transport/PROOF.md`, reproduced in
`verification/transport/Transport.lean` and `.ultramath/smx1yknwj/m4/PT4Centralizer.lean`)
produces an integral quaternion `G = conj(u)·β·v·conj(β)` commuting with the seed
`α = a·i + a·j + b·k`, of norm `4p²`, and concludes `∃ t k, t² + k²·d = 4p²` with
`d = 2a² + b²`.  The coefficient `k` is the coordinate of `G` on `α`; the consumer
that needs `d ≤ 4p²` must know `k ≠ 0` (PT4.1).  The prior run left exactly this
link open, with the two algebraic steps described but not compiled (`GAPS.md` §"PT4.1"):
`G = ↑t` with `t = ±2p` forces `β·v = ± u·β`, which contradicts the mod-`p` eigenline
condition `α·β ≡ r·β (mod p)` with `r ≢ 0`.

This file closes that link.  Contents:

* `alpha`, `u` and the seed identities (reproduced from the checked transport API).
* `star_mul_self_int`, `quat_int_smul_eq_zero`, `quat_int_cancel`: coercion-safe
  integrality lemmas over `ℤ` (`Quaternion ℤ` is an integral domain).
* `pt4_beta_mul_v`: **step A** — from `G = conj(u)βv conj(β) = ↑t`, `t = ±2p`,
  `N β = p ≠ 0`, obtains `β·v = u·β ∨ β·v = -(u·β)` integrally.
* `qmap`: the coefficient-reduction ring hom `Quaternion ℤ →+* Quaternion (ZMod p)`.
* `no_eigenvector_repeated`: **step B** — in the split algebra `Quaternion (ZMod p)`
  (`p` odd prime) there is no `β ≠ 0` with `α·β = r·β`, `r ≠ 0`, and `β·v = ± u·β`.
* `qmap_ne_zero_of_norm`: `β ≠ 0` mod `p` from the integral norm equation `N β = p`.
* `pt4_k_ne_zero`: PT4.1 — `k ≠ 0`.
* `pt4_relation_ne`, `pt4_bound`: the consumer forms `∃ t k, k ≠ 0 ∧ t² + k²d = 4p²`
  and `d ≤ 4p²`.
-/
import Mathlib

open scoped Quaternion

namespace A343099

/-! ## 0. The seed quaternion, `u = i - j`, and their identities -/

section Seed

variable {R : Type*} [CommRing R]

/-- The A343099 seed: the pure quaternion `α = a·i + a·j + b·k`. -/
def alpha (a b : R) : Quaternion R := ⟨0, a, a, b⟩

/-- The pure norm-two quaternion `u = i - j`. -/
def u : Quaternion R := ⟨0, 1, -1, 0⟩

theorem u_sq : (u : Quaternion R) * u = ⟨-2, 0, 0, 0⟩ := by
  ext <;> simp [u] <;> ring

theorem u_mul_alpha (a b : R) : (u : Quaternion R) * alpha a b = -(alpha a b * u) := by
  ext <;> simp [u, alpha] <;> ring

theorem alpha_mul_u (a b : R) : alpha a b * (u : Quaternion R) = -(u * alpha a b) := by
  rw [u_mul_alpha, neg_neg]

theorem alpha_sq (a b : R) : alpha a b * alpha a b = ⟨-(2 * a ^ 2 + b ^ 2), 0, 0, 0⟩ := by
  ext <;> simp [alpha] <;> ring

theorem star_u : star (u : Quaternion R) = -u := by ext <;> simp [u]

theorem star_alpha (a b : R) : star (alpha a b) = -(alpha a b) := by ext <;> simp [alpha]

theorem normSq_u : Quaternion.normSq (u : Quaternion R) = 2 := by
  rw [Quaternion.normSq_def']
  simp [u, one_add_one_eq_two]

theorem u_mul_star_u : (u : Quaternion R) * star u = ((2 : R) : Quaternion R) := by
  rw [Quaternion.self_mul_star, normSq_u]

theorem star_u_mul_u : star (u : Quaternion R) * u = ((2 : R) : Quaternion R) := by
  rw [Quaternion.star_mul_self, normSq_u]

theorem u_ne_zero [Nontrivial R] : (u : Quaternion R) ≠ 0 := by
  intro h
  have h' := congrArg (fun q : Quaternion R => q.imI) h
  simp [u] at h'

end Seed

/-! ## 1. Scalar action bookkeeping -/

section Scalar

variable {R : Type*} [CommRing R]

/-- `c • ·` commutes with left multiplication. -/
theorem smul_mul_coe (c : R) (x y : Quaternion R) : (c • x) * y = c • (x * y) :=
  smul_mul_assoc c x y

/-- Left multiplication by a scalar can be moved inside. -/
theorem mul_smul_coe (x : Quaternion R) (c : R) (y : Quaternion R) :
    x * (c • y) = c • (x * y) := by
  rw [← Quaternion.coe_mul_eq_smul c y, ← mul_assoc, Quaternion.mul_coe_eq_smul,
    smul_mul_assoc]

end Scalar

/-! ## 2. Integrality helpers over `ℤ` (`Quaternion ℤ` is an integral domain) -/

theorem star_mul_self_int (β : Quaternion ℤ) :
    star β * β = ((Quaternion.normSq β : ℤ) : Quaternion ℤ) := by
  rw [Quaternion.star_mul_self]
  ext <;> simp

theorem self_mul_star_int (β : Quaternion ℤ) :
    β * star β = ((Quaternion.normSq β : ℤ) : Quaternion ℤ) := by
  rw [Quaternion.self_mul_star]
  ext <;> simp

/-- A nonzero integer scalar cannot multiply an integral quaternion to zero. -/
theorem quat_int_smul_eq_zero {c : ℤ} (hc : c ≠ 0) {z : Quaternion ℤ}
    (h : c • z = 0) : z = 0 := by
  have hre : z.re = 0 := by
    have h1 := congrArg (fun q : Quaternion ℤ => q.re) h
    simp only [Quaternion.re_smul, Quaternion.re_zero] at h1
    exact (mul_eq_zero.mp (by simpa using h1)).resolve_left hc
  have hiI : z.imI = 0 := by
    have h1 := congrArg (fun q : Quaternion ℤ => q.imI) h
    simp only [Quaternion.imI_smul, Quaternion.imI_zero] at h1
    exact (mul_eq_zero.mp (by simpa using h1)).resolve_left hc
  have hiJ : z.imJ = 0 := by
    have h1 := congrArg (fun q : Quaternion ℤ => q.imJ) h
    simp only [Quaternion.imJ_smul, Quaternion.imJ_zero] at h1
    exact (mul_eq_zero.mp (by simpa using h1)).resolve_left hc
  have hiK : z.imK = 0 := by
    have h1 := congrArg (fun q : Quaternion ℤ => q.imK) h
    simp only [Quaternion.imK_smul, Quaternion.imK_zero] at h1
    exact (mul_eq_zero.mp (by simpa using h1)).resolve_left hc
  ext <;> assumption

/-- Cancellation of a nonzero integer scalar in `Quaternion ℤ`. -/
theorem quat_int_cancel {c : ℤ} (hc : c ≠ 0) {x y : Quaternion ℤ}
    (h : ((c : ℤ) : Quaternion ℤ) * x = ((c : ℤ) : Quaternion ℤ) * y) : x = y := by
  have hz : ((c : ℤ) : Quaternion ℤ) * (x - y) = 0 := by rw [mul_sub, h, sub_self]
  have hz' : c • (x - y) = 0 := by rw [← Quaternion.coe_mul_eq_smul]; exact hz
  exact sub_eq_zero.mp (quat_int_smul_eq_zero hc hz')

/-! ## 3. Step A: `G = ↑(±2p)` forces `β·v = ± u·β` -/

/-- **PT4.1, algebraic half.**  If `G = conj(u)·β·v·conj(β)` is the scalar quaternion
`↑t` with `t = ±2n` and `n = N β ≠ 0`, then `β·v = ± u·β` (integrally). -/
theorem pt4_beta_mul_v (β v : Quaternion ℤ) (n t : ℤ)
    (hNβ : star β * β = ((n : ℤ) : Quaternion ℤ))
    (hG : star u * β * v * star β = ((t : ℤ) : Quaternion ℤ))
    (ht : t = 2 * n ∨ t = -(2 * n)) (hn : n ≠ 0) :
    β * v = (u : Quaternion ℤ) * β ∨ β * v = -((u : Quaternion ℤ) * β) := by
  have huu : (u : Quaternion ℤ) * star u = ((2 : ℤ) : Quaternion ℤ) := u_mul_star_u
  have hn2 : (2 * n : ℤ) ≠ 0 := by
    intro h
    exact hn (by omega)
  have key : (((2 * n : ℤ)) : Quaternion ℤ) * (β * v)
      = ((t : ℤ) : Quaternion ℤ) * ((u : Quaternion ℤ) * β) := by
    have h := congrArg (fun x : Quaternion ℤ => (u : Quaternion ℤ) * x * β) hG
    have h1 : (u : Quaternion ℤ) * (star u * β * v * star β) * β
        = (((2 * n : ℤ)) : Quaternion ℤ) * (β * v) := by
      calc (u : Quaternion ℤ) * (star u * β * v * star β) * β
          = ((u : Quaternion ℤ) * star u) * β * v * (star β * β) := by noncomm_ring
        _ = ((2 : ℤ) : Quaternion ℤ) * β * v * ((n : ℤ) : Quaternion ℤ) := by
              rw [huu, hNβ]
        _ = (((2 * n : ℤ)) : Quaternion ℤ) * (β * v) := by ext <;> simp <;> ring
    have h2 : (u : Quaternion ℤ) * ((t : ℤ) : Quaternion ℤ) * β
        = ((t : ℤ) : Quaternion ℤ) * ((u : Quaternion ℤ) * β) := by
      ext <;> simp <;> ring
    rw [h1, h2] at h
    exact h
  have hneg : (((-(2 * n) : ℤ)) : Quaternion ℤ)
      = -((((2 * n : ℤ)) : Quaternion ℤ)) := by
    ext <;> simp
  rcases ht with h | h
  · left
    refine quat_int_cancel hn2 ?_
    rw [h] at key
    exact key
  · right
    refine quat_int_cancel hn2 ?_
    rw [h, hneg, neg_mul, ← mul_neg] at key
    exact key

/-! ## 4. Reduction of coefficients modulo `p` -/

/-- Coefficient reduction `Quaternion ℤ →+* Quaternion (ZMod p)`. -/
def qmap (p : ℕ) : Quaternion ℤ →+* Quaternion (ZMod p) where
  toFun x := ⟨(x.re : ZMod p), (x.imI : ZMod p), (x.imJ : ZMod p), (x.imK : ZMod p)⟩
  map_zero' := by ext <;> simp
  map_one' := by ext <;> simp
  map_add' := by intro x y; ext <;> simp
  map_mul' := by
    intro x y
    ext <;>
      simp [Quaternion.re_mul, Quaternion.imI_mul, Quaternion.imJ_mul, Quaternion.imK_mul] <;>
      push_cast <;> ring

theorem qmap_alpha (p : ℕ) (a b : ℤ) :
    qmap p (alpha a b) = alpha (a : ZMod p) (b : ZMod p) := by
  ext <;> simp [qmap, alpha]

theorem qmap_u (p : ℕ) :
    qmap p (u : Quaternion ℤ) = (u : Quaternion (ZMod p)) := by
  ext <;> simp [qmap, u]

/-! ## 5. Step B: the split-algebra obstruction over `ZMod p` -/

section Residue

variable (p : ℕ) [hpp : Fact p.Prime]

/-- `2 ≠ 0` in `ZMod p` for an odd prime `p`. -/
theorem two_ne_zero_zmod (h2 : p ≠ 2) : (2 : ZMod p) ≠ 0 := by
  intro h
  have h' : ((2 : ℤ) : ZMod p) = 0 := by push_cast; exact h
  have hdvd : (p : ℤ) ∣ 2 := (ZMod.intCast_zmod_eq_zero_iff_dvd 2 p).mp h'
  have hdvdn : p ∣ 2 := by exact_mod_cast hdvd
  rcases Nat.prime_two.eq_one_or_self_of_dvd (m := p) hdvdn with h1 | h1
  · exact hpp.out.ne_one h1
  · exact h2 h1

/-- A nonzero field scalar is injective on the quaternions. -/
theorem zmod_smul_eq_zero {c : ZMod p} (hc : c ≠ 0) {x : Quaternion (ZMod p)}
    (h : c • x = 0) : x = 0 := by
  have h2 : c⁻¹ • (c • x) = 0 := by rw [h, smul_zero]
  rwa [smul_smul, inv_mul_cancel₀ hc, one_smul] at h2

/-- **Step B.**  In `Quaternion (ZMod p)` with `p` an odd prime there is no nonzero `β`
that is simultaneously an `r`-eigenvector of `α = a·i + a·j + b·k` (`r ≠ 0`) and
satisfies `β·v = ± u·β`.  The algebra is *split* here (`α² + d ≡ 0` has the root `r`),
so no domain property of the quaternions may be used; the argument only uses that
`u` is a unit and that multiplication by a nonzero field scalar is injective. -/
theorem no_eigenvector_repeated (h2 : p ≠ 2) (a b r : ZMod p) (hr : r ≠ 0)
    (β v : Quaternion (ZMod p)) (hβ : β ≠ 0)
    (hcong : alpha a b * β = r • β)
    (hβv : β * v = (u : Quaternion (ZMod p)) * β ∨
      β * v = -((u : Quaternion (ZMod p)) * β)) : False := by
  have htwo : (2 : ZMod p) ≠ 0 := two_ne_zero_zmod p h2
  set w : Quaternion (ZMod p) := (u : Quaternion (ZMod p)) * β with hw
  have huβ : w ≠ 0 := by
    intro h
    have hzero : star (u : Quaternion (ZMod p)) * w = 0 := by
      rw [h, mul_zero]
    rw [hw, ← mul_assoc, star_u_mul_u] at hzero
    rw [Quaternion.coe_mul_eq_smul] at hzero
    exact hβ (zmod_smul_eq_zero p htwo hzero)
  have key1 : alpha a b * w = -(r • w) := by
    rw [hw, ← mul_assoc, alpha_mul_u, neg_mul, mul_assoc, hcong, mul_smul_coe]
  have key2 : alpha a b * (β * v) = r • (β * v) := by
    rw [← mul_assoc, hcong, smul_mul_coe]
  have key_step : r • w = -(r • w) → False := by
    intro hx
    have hxx : r • w + r • w = 0 := by
      nth_rewrite 2 [hx]
      exact add_neg_cancel _
    have hsum : ((r + r) • w : Quaternion (ZMod p)) = 0 := by
      rw [add_smul]
      exact hxx
    have hrr : r + r = 0 := by
      by_contra hc
      exact huβ (zmod_smul_eq_zero p hc hsum)
    have h2r : (2 : ZMod p) * r = 0 := by rw [two_mul]; exact hrr
    rcases mul_eq_zero.mp h2r with h' | h'
    · exact htwo h'
    · exact hr h'
  rcases hβv with h | h
  · have e2 : r • (β * v) = -(r • w) := by
      calc r • (β * v) = alpha a b * (β * v) := key2.symm
        _ = alpha a b * w := by rw [h]
        _ = -(r • w) := key1
    have e1 : r • (β * v) = r • w := by rw [h]
    rw [e1] at e2
    exact key_step e2
  · have e1 : r • (β * v) = -(r • w) := by rw [h, smul_neg]
    have e2 : r • (β * v) = r • w := by
      calc r • (β * v) = alpha a b * (β * v) := key2.symm
        _ = alpha a b * (-w) := by rw [h]
        _ = -(alpha a b * w) := by rw [mul_neg]
        _ = -(-(r • w)) := by rw [key1]
        _ = r • w := neg_neg _
    rw [e2] at e1
    exact key_step e1

/-- `β ≠ 0` in the residue algebra from the integral norm equation `N β = p`. -/
theorem qmap_ne_zero_of_norm (β : Quaternion ℤ)
    (hN : Quaternion.normSq β = (p : ℤ)) : qmap p β ≠ 0 := by
  intro h
  have hre : (β.re : ZMod p) = 0 := by
    have h1 := congrArg (fun q : Quaternion (ZMod p) => q.re) h
    simpa [qmap] using h1
  have hiI : (β.imI : ZMod p) = 0 := by
    have h1 := congrArg (fun q : Quaternion (ZMod p) => q.imI) h
    simpa [qmap] using h1
  have hiJ : (β.imJ : ZMod p) = 0 := by
    have h1 := congrArg (fun q : Quaternion (ZMod p) => q.imJ) h
    simpa [qmap] using h1
  have hiK : (β.imK : ZMod p) = 0 := by
    have h1 := congrArg (fun q : Quaternion (ZMod p) => q.imK) h
    simpa [qmap] using h1
  have d0 : (p : ℤ) ∣ β.re := (ZMod.intCast_zmod_eq_zero_iff_dvd β.re p).mp hre
  have d1 : (p : ℤ) ∣ β.imI := (ZMod.intCast_zmod_eq_zero_iff_dvd β.imI p).mp hiI
  have d2 : (p : ℤ) ∣ β.imJ := (ZMod.intCast_zmod_eq_zero_iff_dvd β.imJ p).mp hiJ
  have d3 : (p : ℤ) ∣ β.imK := (ZMod.intCast_zmod_eq_zero_iff_dvd β.imK p).mp hiK
  obtain ⟨b0, hb0⟩ := d0
  obtain ⟨b1, hb1⟩ := d1
  obtain ⟨b2, hb2⟩ := d2
  obtain ⟨b3, hb3⟩ := d3
  have hsum0 : (p : ℤ) ^ 2 * (b0 ^ 2 + b1 ^ 2 + b2 ^ 2 + b3 ^ 2) = (p : ℤ) := by
    rw [Quaternion.normSq_def'] at hN
    rw [hb0, hb1, hb2, hb3] at hN
    linear_combination hN
  have hp0 : (p : ℤ) ≠ 0 := by
    have := hpp.out.ne_zero
    exact_mod_cast this
  have h1 : (p : ℤ) * (b0 ^ 2 + b1 ^ 2 + b2 ^ 2 + b3 ^ 2) = 1 := by
    have hsum1 : (p : ℤ) * ((p : ℤ) * (b0 ^ 2 + b1 ^ 2 + b2 ^ 2 + b3 ^ 2)) = (p : ℤ) * 1 := by
      linear_combination hsum0
    exact mul_left_cancel₀ hp0 hsum1
  have hdvd : (p : ℤ) ∣ 1 := ⟨_, h1.symm⟩
  have hdvdn : p ∣ 1 := by exact_mod_cast hdvd
  have h1p : p = 1 := Nat.dvd_one.mp hdvdn
  have h2p : 2 ≤ p := hpp.out.two_le
  omega

end Residue


/-! ## 6. The integral centralizer (reproduced from the checked PT4 API)

`commute_alpha_coords`, `centralizer_int`, `normSq_alpha_form` and
`isCoprime_of_squarefree` are copied verbatim (same proofs) from
`.ultramath/smx1yknwj/m4/PT4Centralizer.lean`, which was already compiled and
axiom-checked in an earlier run.  They are restated here only so that this file
is a self-contained consumer chain for PT4.1. -/

section Centralizer

/-- The three non-trivial scalar equations equivalent to `x * α = α * x`. -/
theorem commute_alpha_coords {R : Type*} [CommRing R] (a b x0 x1 x2 x3 : R)
    (h : (⟨x0, x1, x2, x3⟩ : Quaternion R) * alpha a b
        = alpha a b * ⟨x0, x1, x2, x3⟩) :
    2 * (b * x2 - a * x3) = 0 ∧ 2 * (a * x3 - b * x1) = 0 ∧
      2 * (a * x1 - a * x2) = 0 := by
  simp only [alpha, QuaternionAlgebra.mk_mul_mk, QuaternionAlgebra.mk.injEq] at h
  obtain ⟨h0, h1, h2, h3⟩ := h
  exact ⟨by linear_combination h1, by linear_combination h2, by linear_combination h3⟩

/-- PT4 shape: an integral quaternion commuting with `α = a·i + a·j + b·k` is
`⟨t, ka, ka, kb⟩` whenever `gcd(a, b) = 1`. -/
theorem centralizer_int (a b x0 x1 x2 x3 : ℤ) (hcop : IsCoprime a b)
    (h : (⟨x0, x1, x2, x3⟩ : Quaternion ℤ) * alpha a b
        = alpha a b * ⟨x0, x1, x2, x3⟩) :
    ∃ t k : ℤ, (⟨x0, x1, x2, x3⟩ : Quaternion ℤ) = ⟨t, k * a, k * a, k * b⟩ := by
  obtain ⟨e1, e2, e3⟩ := commute_alpha_coords (R := ℤ) a b x0 x1 x2 x3 h
  have h1 : b * x2 = a * x3 := by linarith
  have h2 : a * x3 = b * x1 := by linarith
  have h3 : a * x1 = a * x2 := by linarith
  rcases eq_or_ne a 0 with ha0 | ha
  · subst ha0
    obtain ⟨v, w, hvw⟩ := hcop
    simp only [mul_zero, zero_add] at hvw
    have hunit : IsUnit b := IsUnit.of_mul_eq_one w (by rw [mul_comm]; exact hvw)
    have hbne : b ≠ 0 := hunit.ne_zero
    have hbb : b * b = 1 := by
      rcases Int.isUnit_eq_one_or hunit with hb | hb <;> rw [hb] <;> norm_num
    have hx1 : x1 = 0 := by
      have hb1 : b * x1 = 0 := by rw [← h2]; simp
      exact (mul_eq_zero.mp hb1).resolve_left hbne
    have hx2 : x2 = 0 := by
      have hb2 : b * x2 = 0 := by rw [h1]; simp
      exact (mul_eq_zero.mp hb2).resolve_left hbne
    refine ⟨x0, x3 * b, ?_⟩
    rw [hx1, hx2]
    ext <;> dsimp only <;> first | rfl | (rw [mul_assoc, hbb, mul_one]) | simp
  · have hx12 : x1 = x2 := by
      have hh : a * (x1 - x2) = 0 := by linarith
      have h0 : x1 - x2 = 0 := (mul_eq_zero.mp hh).resolve_left ha
      linarith
    have hdvd : a ∣ b * x1 := ⟨x3, h2.symm⟩
    obtain ⟨k, hk⟩ := hcop.dvd_of_dvd_mul_left hdvd
    have hx3 : x3 = b * k := by
      have hh : a * (x3 - b * k) = 0 := by
        rw [hk] at h2
        rw [mul_sub, h2]
        ring
      have h0 : x3 - b * k = 0 := (mul_eq_zero.mp hh).resolve_left ha
      linarith
    refine ⟨x0, k, ?_⟩
    rw [← hx12, hk, hx3]
    ext <;> ring

/-- The norm of the PT4 shape. -/
theorem normSq_alpha_form (t k a b : ℤ) :
    Quaternion.normSq (⟨t, k * a, k * a, k * b⟩ : Quaternion ℤ)
      = t ^ 2 + k ^ 2 * (2 * a ^ 2 + b ^ 2) := by
  rw [Quaternion.normSq_def']
  ring

/-- Squarefreeness of `d = 2a² + b²` forces `gcd(a, b) = 1`. -/
theorem isCoprime_of_squarefree {a b : ℤ} (hd : Squarefree (2 * a ^ 2 + b ^ 2)) :
    IsCoprime a b := by
  rw [← isRelPrime_iff_isCoprime]
  intro g hga hgb
  apply hd g
  have h1 : g * g ∣ a * a := mul_dvd_mul hga hga
  have h2 : g * g ∣ b * b := mul_dvd_mul hgb hgb
  have h3 : g * g ∣ a * a * 2 := dvd_mul_of_dvd_left h1 2
  have h4 : 2 * a ^ 2 + b ^ 2 = a * a * 2 + b * b := by ring
  rw [h4]
  exact dvd_add h3 h2

end Centralizer

/-! ## 7. PT4.1: the coefficient `k` of `G` on `α` is nonzero -/

section PT41

/-- **PT4.1.**  Let `p` be an odd prime, `β`, `v` integral with `N β = p`, and let
`G = conj(u)·β·v·conj(β)` have the PT4 centralizer shape `⟨t, ka, ka, kb⟩` and norm
`4p²`.  If `β` is an `r`-eigenvector of `α = a·i + a·j + b·k` modulo `p` with `r ≢ 0`,
then `k ≠ 0`. -/
theorem pt4_k_ne_zero (p : ℕ) [hpp : Fact p.Prime] (h2 : p ≠ 2)
    (a b r : ℤ) (hr : ¬ ((p : ℤ) ∣ r))
    (β v : Quaternion ℤ) (hNβ : Quaternion.normSq β = (p : ℤ))
    (hcong : qmap p (alpha a b) * qmap p β = ((r : ℤ) : ZMod p) • qmap p β)
    (t k : ℤ)
    (hshape : star u * β * v * star β = (⟨t, k * a, k * a, k * b⟩ : Quaternion ℤ))
    (hnormG : Quaternion.normSq (star u * β * v * star β) = 4 * (p : ℤ) ^ 2) :
    k ≠ 0 := by
  intro hk
  subst hk
  -- `G = ↑t`
  have hGt : star u * β * v * star β = ((t : ℤ) : Quaternion ℤ) := by
    rw [hshape]
    ext <;> simp
  have hnorm : Quaternion.normSq (star u * β * v * star β) = t ^ 2 := by
    rw [hGt, Quaternion.normSq_intCast]
    simp
  have ht2 : t ^ 2 = 4 * (p : ℤ) ^ 2 := by
    rw [← hnorm]
    exact hnormG
  have ht : t = 2 * (p : ℤ) ∨ t = -(2 * (p : ℤ)) := by
    have hfac : (t - 2 * (p : ℤ)) * (t + 2 * (p : ℤ)) = 0 := by nlinarith [ht2]
    rcases mul_eq_zero.mp hfac with h' | h'
    · left; linarith
    · right; linarith
  have hpne : (p : ℤ) ≠ 0 := by
    have := hpp.out.ne_zero
    exact_mod_cast this
  have hNβ' : star β * β = (((p : ℤ)) : Quaternion ℤ) := by
    rw [star_mul_self_int, hNβ]
  have hbv := pt4_beta_mul_v β v (p : ℤ) t hNβ' hGt ht hpne
  -- transport the integral identity to `ZMod p`
  have hbv' : qmap p β * qmap p v = (u : Quaternion (ZMod p)) * qmap p β ∨
      qmap p β * qmap p v = -((u : Quaternion (ZMod p)) * qmap p β) := by
    rcases hbv with h | h
    · left
      calc qmap p β * qmap p v = qmap p (β * v) := (map_mul (qmap p) β v).symm
        _ = qmap p ((u : Quaternion ℤ) * β) := by rw [h]
        _ = qmap p (u : Quaternion ℤ) * qmap p β := map_mul (qmap p) _ _
        _ = (u : Quaternion (ZMod p)) * qmap p β := by rw [qmap_u]
    · right
      calc qmap p β * qmap p v = qmap p (β * v) := (map_mul (qmap p) β v).symm
        _ = qmap p (-((u : Quaternion ℤ) * β)) := by rw [h]
        _ = -qmap p ((u : Quaternion ℤ) * β) := map_neg (qmap p) _
        _ = -(qmap p (u : Quaternion ℤ) * qmap p β) := by rw [map_mul]
        _ = -((u : Quaternion (ZMod p)) * qmap p β) := by rw [qmap_u]
  have hβ : qmap p β ≠ 0 := qmap_ne_zero_of_norm p β hNβ
  have hr' : ((r : ℤ) : ZMod p) ≠ 0 := by
    intro hzero
    exact hr ((ZMod.intCast_zmod_eq_zero_iff_dvd r p).mp hzero)
  have hcong' : alpha (a : ZMod p) (b : ZMod p) * qmap p β
      = ((r : ℤ) : ZMod p) • qmap p β := by
    rw [← qmap_alpha]
    exact hcong
  exact no_eigenvector_repeated p h2 (a : ZMod p) (b : ZMod p) ((r : ℤ) : ZMod p) hr'
    (qmap p β) (qmap p v) hβ hcong' hbv'

/-- **PT4.1, consumer form.**  Under the PT4 hypotheses (integral `G` commuting with `α`,
`G = conj(u)·β·v·conj(β)`, `N G = 4p²`, `N β = p`, `β` an `r`-eigenvector mod `p` with
`r ≢ 0`), there are `t k` with `k ≠ 0` and `t² + k²d = 4p²`. -/
theorem pt4_relation_ne (p : ℕ) [hpp : Fact p.Prime] (h2 : p ≠ 2)
    (a b : ℤ) (hcop : IsCoprime a b)
    (G : Quaternion ℤ) (hGα : G * alpha a b = alpha a b * G)
    (hnormG : Quaternion.normSq G = 4 * (p : ℤ) ^ 2)
    (β v : Quaternion ℤ) (hNβ : Quaternion.normSq β = (p : ℤ))
    (hform : G = star u * β * v * star β)
    (r : ℤ) (hr : ¬ ((p : ℤ) ∣ r))
    (hcong : qmap p (alpha a b) * qmap p β = ((r : ℤ) : ZMod p) • qmap p β) :
    ∃ t k : ℤ, k ≠ 0 ∧ t ^ 2 + k ^ 2 * (2 * a ^ 2 + b ^ 2) = 4 * (p : ℤ) ^ 2 := by
  have hGη : (⟨G.re, G.imI, G.imJ, G.imK⟩ : Quaternion ℤ) = G := by ext <;> simp
  obtain ⟨t, k, hk⟩ :=
    centralizer_int a b G.re G.imI G.imJ G.imK hcop (by rw [hGη]; exact hGα)
  refine ⟨t, k, ?_, ?_⟩
  · have hshape : star u * β * v * star β = (⟨t, k * a, k * a, k * b⟩ : Quaternion ℤ) := by
      calc star u * β * v * star β = G := hform.symm
        _ = (⟨G.re, G.imI, G.imJ, G.imK⟩ : Quaternion ℤ) := hGη.symm
        _ = ⟨t, k * a, k * a, k * b⟩ := hk
    have hnorm' : Quaternion.normSq (star u * β * v * star β) = 4 * (p : ℤ) ^ 2 := by
      rw [← hform]
      exact hnormG
    exact pt4_k_ne_zero p h2 a b r hr β v hNβ hcong t k hshape hnorm'
  · have hnorm : Quaternion.normSq (⟨t, k * a, k * a, k * b⟩ : Quaternion ℤ)
        = t ^ 2 + k ^ 2 * (2 * a ^ 2 + b ^ 2) := normSq_alpha_form t k a b
    rw [← hnorm, ← hk, hGη]
    exact hnormG

/-- **The bound PT4.1 feeds.**  `d = 2a² + b² ≤ 4p²`. -/
theorem pt4_bound (p : ℕ) [hpp : Fact p.Prime] (h2 : p ≠ 2)
    (a b : ℤ) (hcop : IsCoprime a b)
    (G : Quaternion ℤ) (hGα : G * alpha a b = alpha a b * G)
    (hnormG : Quaternion.normSq G = 4 * (p : ℤ) ^ 2)
    (β v : Quaternion ℤ) (hNβ : Quaternion.normSq β = (p : ℤ))
    (hform : G = star u * β * v * star β)
    (r : ℤ) (hr : ¬ ((p : ℤ) ∣ r))
    (hcong : qmap p (alpha a b) * qmap p β = ((r : ℤ) : ZMod p) • qmap p β) :
    2 * a ^ 2 + b ^ 2 ≤ 4 * (p : ℤ) ^ 2 := by
  obtain ⟨t, k, hk, hrel⟩ := pt4_relation_ne p h2 a b hcop G hGα hnormG β v hNβ hform r hr hcong
  have hk2 : 1 ≤ k ^ 2 := by
    rcases lt_trichotomy k 0 with h | h | h
    · have h1 : k ≤ -1 := by omega
      nlinarith
    · exact absurd h hk
    · have h1 : 1 ≤ k := by omega
      nlinarith
  have hpos : 0 ≤ 2 * a ^ 2 + b ^ 2 := by nlinarith [sq_nonneg a, sq_nonneg b]
  have hstep : (0 : ℤ) ≤ (k ^ 2 - 1) * (2 * a ^ 2 + b ^ 2) := mul_nonneg (by linarith) hpos
  nlinarith [hrel, hstep, sq_nonneg t]

/-- **PT4.1 with squarefreeness discharging coprimality.**  For squarefree
`d = 2a² + b²` the coprimality input of `pt4_bound` is automatic. -/
theorem pt4_bound_of_squarefree (p : ℕ) [hpp : Fact p.Prime] (h2 : p ≠ 2)
    (a b : ℤ) (hd : Squarefree (2 * a ^ 2 + b ^ 2))
    (G : Quaternion ℤ) (hGα : G * alpha a b = alpha a b * G)
    (hnormG : Quaternion.normSq G = 4 * (p : ℤ) ^ 2)
    (β v : Quaternion ℤ) (hNβ : Quaternion.normSq β = (p : ℤ))
    (hform : G = star u * β * v * star β)
    (r : ℤ) (hr : ¬ ((p : ℤ) ∣ r))
    (hcong : qmap p (alpha a b) * qmap p β = ((r : ℤ) : ZMod p) • qmap p β) :
    2 * a ^ 2 + b ^ 2 ≤ 4 * (p : ℤ) ^ 2 :=
  pt4_bound p h2 a b (isCoprime_of_squarefree hd) G hGα hnormG β v hNβ hform r hr hcong

end PT41

/-! ## 9. Concrete non-vacuity witness: `d = 187`, `p = 7`

The hypothesis bundle of `pt4_relation_ne` is satisfiable: with `a = 3`, `b = 13`
(`d = 2·9 + 169 = 187`), `p = 7`, `β = ⟨1,1,1,2⟩` (`N β = 7`, `αβ ≡ 3β (mod 7)`),
`v = ⟨0,0,1,-1⟩` (`N v = 2`, `v` anticommutes with `α' = conj(β)αβ/7 = ⟨0,5,9,9⟩`),
the PT4 element is `G = conj(u)·β·v·conj(β) = ⟨-3,3,3,13⟩ = -α`, of norm `196`,
with `k = 1 ≠ 0` and `t = -3`, and `t² + k²·187 = 9 + 187 = 196 = 4·7²`. -/

section Instance

/-- The full hypothesis bundle of `pt4_relation_ne` at `d = 187`, `p = 7`, `r = 3`:
`satisfiable`, hence the PT4.1 statement is not vacuous. -/
theorem pt4_hypotheses_187_7 :
    IsCoprime (3 : ℤ) 13 ∧
    Quaternion.normSq (⟨1, 1, 1, 2⟩ : Quaternion ℤ) = (7 : ℤ) ∧
    (⟨-3, 3, 3, 13⟩ : Quaternion ℤ) * alpha 3 13 = alpha 3 13 * ⟨-3, 3, 3, 13⟩ ∧
    Quaternion.normSq (⟨-3, 3, 3, 13⟩ : Quaternion ℤ) = 4 * (7 : ℤ) ^ 2 ∧
    ((⟨-3, 3, 3, 13⟩ : Quaternion ℤ)
      = star (u : Quaternion ℤ) * ⟨1, 1, 1, 2⟩ * ⟨0, 0, 1, -1⟩
          * star (⟨1, 1, 1, 2⟩ : Quaternion ℤ)) ∧
    ¬ ((7 : ℤ) ∣ 3) ∧
    (qmap 7 (alpha 3 13) * qmap 7 (⟨1, 1, 1, 2⟩ : Quaternion ℤ)
      = ((3 : ℤ) : ZMod 7) • qmap 7 (⟨1, 1, 1, 2⟩ : Quaternion ℤ)) := by
  refine ⟨⟨-4, 1, by norm_num⟩, by decide, ?_, by decide, ?_, by decide, ?_⟩
  · ext <;> decide +revert
  · ext <;> decide +revert
  · rw [show qmap 7 (alpha 3 13) = (⟨0, 3, 3, 6⟩ : Quaternion (ZMod 7)) from by
      ext <;> simp only [qmap, alpha] <;> decide +revert]
    rw [show qmap 7 (⟨1, 1, 1, 2⟩ : Quaternion ℤ) = (⟨1, 1, 1, 2⟩ : Quaternion (ZMod 7)) from by
      ext <;> simp only [qmap] <;> decide +revert]
    ext <;> decide +revert

/-- The PT4.1 consumer instantiated at `d = 187`, `p = 7` (`t = -3`, `k = 1`). -/
theorem pt4_instance_187_7 :
    ∃ t k : ℤ, k ≠ 0 ∧ t ^ 2 + k ^ 2 * (2 * 3 ^ 2 + 13 ^ 2) = 4 * (7 : ℤ) ^ 2 := by
  obtain ⟨hcop, hNβ, hGα, hnormG, hform, hr, hcong⟩ := pt4_hypotheses_187_7
  haveI : Fact (Nat.Prime 7) := ⟨by norm_num⟩
  exact pt4_relation_ne (p := 7) (by norm_num) 3 13 hcop ⟨-3, 3, 3, 13⟩ hGα hnormG
    ⟨1, 1, 1, 2⟩ ⟨0, 0, 1, -1⟩ hNβ hform 3 hr hcong

end Instance

/-! ## 8. Axiom audit -/

#print axioms A343099.pt4_beta_mul_v
#print axioms A343099.qmap_alpha
#print axioms A343099.qmap_u
#print axioms A343099.two_ne_zero_zmod
#print axioms A343099.zmod_smul_eq_zero
#print axioms A343099.no_eigenvector_repeated
#print axioms A343099.qmap_ne_zero_of_norm
#print axioms A343099.centralizer_int
#print axioms A343099.pt4_k_ne_zero
#print axioms A343099.pt4_relation_ne
#print axioms A343099.pt4_bound
#print axioms A343099.pt4_bound_of_squarefree
#print axioms A343099.pt4_hypotheses_187_7
#print axioms A343099.pt4_instance_187_7

end A343099

/-
  PureLiftObstruction.lean

  Machine-checked refutation of the *pure-integral* form of the norm-p eigenline lift
  stated in the A343099 work package:

    "for squarefree bad d = 3 mod 8 and an odd split prime p with r^2 = -d mod p
     there is an integral pure beta with N(beta) = p and alpha*beta = r*beta mod p",
    with alpha = a*i + a*j + b*k and d = 2a^2 + b^2.

  For d = 2a^2 + b^2 with d = 3 (mod 8) both a and b are odd.  The real part of
  alpha*beta is -<alpha,beta> = -(a(x+y)+b z), so the congruence forces
  p | a(x+y)+b z, while Cauchy-Schwarz gives |a(x+y)+b z| <= sqrt(d)*sqrt(p).
  Hence for p > d the orthogonality is exact; but exact orthogonality with a, b odd
  forces x^2+y^2+z^2 = N(beta) to be even, contradicting N(beta) = p odd.

  The quaternion-to-integer bridge (real part of alpha*beta = -(a(x+y)+b z)) is *not*
  compiled here; only the integer core is.  Axioms used: the standard three.
-/
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Push

namespace PureLiftObstruction

/-- Parity core.  If `a` and `b` are odd and `a*(x+y) + b*z = 0`, then
`x^2 + y^2 + z^2` is even.  (Reduction modulo 2: `a*(x+y)+b*z = (x+y)+z` and
`t^2 = t` in `ZMod 2`.) -/
theorem even_norm_of_orth {a b x y z : ℤ} (ha : Odd a) (hb : Odd b)
    (h : a * (x + y) + b * z = 0) : Even (x ^ 2 + y ^ 2 + z ^ 2) := by
  have hcast : ((x ^ 2 + y ^ 2 + z ^ 2 : ℤ) : ZMod 2) = 0 := by
    have ha' : (a : ZMod 2) = 1 := ZMod.intCast_eq_one_iff_odd.mpr ha
    have hb' : (b : ZMod 2) = 1 := ZMod.intCast_eq_one_iff_odd.mpr hb
    have hc : ((a * (x + y) + b * z : ℤ) : ZMod 2) = 0 := by rw [h]; exact Int.cast_zero
    push_cast at hc ⊢
    rw [ha', hb', one_mul, one_mul] at hc
    have sq : ∀ t : ZMod 2, t ^ 2 = t := by decide
    rw [sq x, sq y, sq z]
    linear_combination hc
  obtain ⟨k, hk⟩ := (ZMod.intCast_zmod_eq_zero_iff_dvd (x ^ 2 + y ^ 2 + z ^ 2) 2).mp hcast
  exact ⟨k, by omega⟩

/-- Lagrange identity in the form needed: the pairing is bounded by the product of norms.
`(2a^2+b^2)(x^2+y^2+z^2) - (a(x+y)+b z)^2 = a^2(x-y)^2 + (b x - a z)^2 + (b y - a z)^2`. -/
theorem sq_pairing_le (a b x y z : ℤ) :
    (a * x + a * y + b * z) ^ 2 ≤ (2 * a ^ 2 + b ^ 2) * (x ^ 2 + y ^ 2 + z ^ 2) := by
  nlinarith [sq_nonneg (a * (x - y)), sq_nonneg (b * x - a * z), sq_nonneg (b * y - a * z)]

/-- **No pure-integral norm-p eigenline lift when `p > d`.**

`p` odd, `a`, `b` odd, `d = 2a^2+b^2`, `d < p`; a pure integral `beta = (0,x,y,z)` with
`N(beta) = x^2+y^2+z^2 = p` and `p | <alpha,beta> = a(x+y)+b z` cannot exist. -/
theorem no_pure_lift {a b d p x y z : ℤ} (ha : Odd a) (hb : Odd b)
    (hd : d = 2 * a ^ 2 + b ^ 2) (hp : 1 < p) (hpodd : Odd p) (hpd : d < p)
    (hN : x ^ 2 + y ^ 2 + z ^ 2 = p) (hcong : p ∣ a * x + a * y + b * z) : False := by
  have hsq : (a * x + a * y + b * z) ^ 2 ≤ d * p := by
    rw [hd, ← hN]
    exact sq_pairing_le a b x y z
  have hlt : (a * x + a * y + b * z) ^ 2 < p ^ 2 := by
    have : d * p < p ^ 2 := by nlinarith
    linarith
  obtain ⟨k, hk⟩ := hcong
  have hs0 : a * x + a * y + b * z = 0 := by
    have h1 : (p * k) ^ 2 < p ^ 2 := by rw [← hk]; exact hlt
    have hp2 : (0 : ℤ) < p ^ 2 := by nlinarith
    have hk2 : k ^ 2 < 1 := by nlinarith [h1, hp2, sq_nonneg k]
    have hk0 : k = 0 := by nlinarith [sq_nonneg k]
    rw [hk0, mul_zero] at hk
    exact hk
  have hs0' : a * (x + y) + b * z = 0 := by linear_combination hs0
  have heven : Even p := by
    have h := even_norm_of_orth ha hb hs0'
    rwa [hN] at h
  obtain ⟨m, hm⟩ := heven
  obtain ⟨j, hj⟩ := hpodd
  omega

/-- Concrete instance: `d = 3 = 2*1^2 + 1^2` (a = b = 1, both odd, `d = 3 mod 8`) and
`p = 13 > d` (13 is split: `6^2 = 36 = -3 mod 13`).  No integral pure `beta` with
`N(beta) = 13` and `<alpha,beta> = x+y+z = 0 mod 13` exists. -/
theorem d3_p13_no_pure_lift :
    ¬ ∃ x y z : ℤ, x ^ 2 + y ^ 2 + z ^ 2 = 13 ∧ (13 : ℤ) ∣ x + y + z := by
  rintro ⟨x, y, z, hN, hcong⟩
  exact no_pure_lift (a := 1) (b := 1) (d := 3) (p := 13) (x := x) (y := y) (z := z)
    ⟨0, by ring⟩ ⟨0, by ring⟩ (by norm_num) (by norm_num) ⟨6, by norm_num⟩ (by norm_num)
    hN (by simpa using hcong)

end PureLiftObstruction

#print axioms PureLiftObstruction.d3_p13_no_pure_lift
#print axioms PureLiftObstruction.even_norm_of_orth
#print axioms PureLiftObstruction.sq_pairing_le
#print axioms PureLiftObstruction.no_pure_lift

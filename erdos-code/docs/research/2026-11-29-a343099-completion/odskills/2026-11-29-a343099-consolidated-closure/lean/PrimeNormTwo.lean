import Mathlib.Data.Fintype.Pigeonhole
import Mathlib.Data.Nat.Sqrt
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

namespace A343099.Consolidated.PrimeNormTwo

private theorem no_prime_square {p : ℕ} (hp : p.Prime) (x : ℕ) : x^2 ≠ p := by
  intro he
  have hd : x ∣ p := by rw [← he, pow_two]; exact dvd_mul_right _ _
  rcases (Nat.dvd_prime hp).1 hd with h | h
  · rw [h] at he
    exact hp.ne_one (by omega)
  · rw [h] at he
    nlinarith only [he, hp.two_le]

private theorem natAbs_sub_bound {a b m : ℕ} (ha : a ≤ m) (hb : b ≤ m) :
    ((a : ℤ) - (b : ℤ)).natAbs ≤ m := by
  have h : |(a : ℤ) - (b : ℤ)| ≤ (m : ℤ) := by
    rw [abs_le]
    omega
  rw [← Int.natCast_natAbs] at h
  exact_mod_cast h

/-- The norm-two supplier in the split prime lifting branch. -/
theorem prime_eq_sq_add_two_sq {p : ℕ} (hp : p.Prime) (hpodd : p % 2 = 1)
    (t : ZMod p) (ht : t^2 = -2) :
    ∃ x y : ℕ, 0 < x ∧ 0 < y ∧ p = x^2 + 2*y^2 := by
  have : NeZero p := ⟨hp.ne_zero⟩
  let m := p.sqrt
  let code : Fin (m+1) × Fin (m+1) → ZMod p :=
    fun u => (u.1.val : ZMod p) - t * (u.2.val : ZMod p)
  have hcard : Fintype.card (ZMod p) < Fintype.card (Fin (m+1) × Fin (m+1)) := by
    simpa only [ZMod.card, Fintype.card_prod, Fintype.card_fin] using Nat.lt_succ_sqrt p
  obtain ⟨u, v, huv, hcode⟩ := Fintype.exists_ne_map_eq_of_card_lt code hcard
  let X : ℤ := (u.1.val : ℤ) - (v.1.val : ℤ)
  let Y : ℤ := (u.2.val : ℤ) - (v.2.val : ℤ)
  let x := X.natAbs
  let y := Y.natAbs
  have hx : x ≤ m := natAbs_sub_bound (by omega) (by omega)
  have hy : y ≤ m := natAbs_sub_bound (by omega) (by omega)
  have msmall : m^2 < p :=
    lt_of_le_of_ne (Nat.sqrt_le' p) (no_prime_square hp m)
  have hsumSmall : x^2 + 2*y^2 < 3*p := by
    have hx2 := Nat.pow_le_pow_left hx 2
    have hy2 := Nat.pow_le_pow_left hy 2
    omega
  have hsumPos : 0 < x^2 + 2*y^2 := by
    by_contra! h
    have hzeroX : x = 0 := by
      by_contra! hx
      have : 0 < x^2 := by positivity
      omega
    have hzeroY : y = 0 := by
      by_contra! hy
      have : 0 < y^2 := by positivity
      omega
    change X.natAbs = 0 at hzeroX
    change Y.natAbs = 0 at hzeroY
    have heX := Int.natAbs_eq_zero.mp hzeroX
    have heY := Int.natAbs_eq_zero.mp hzeroY
    apply huv
    apply Prod.ext
    · apply Fin.ext
      dsimp [X] at heX
      omega
    · apply Fin.ext
      dsimp [Y] at heY
      omega
  have relation : (X : ZMod p) = t * (Y : ZMod p) := by
    dsimp [code] at hcode
    simp only [X, Y, Int.cast_sub, Int.cast_natCast]
    linear_combination hcode
  have hzero : ((X^2 + 2*Y^2 : ℤ) : ZMod p) = 0 := by
    push_cast
    rw [relation, mul_pow, ht]
    ring
  have hdivInt : (p : ℤ) ∣ X^2 + 2*Y^2 := (ZMod.intCast_zmod_eq_zero_iff_dvd _ _).1 hzero
  have hnorm : ((x^2 + 2*y^2 : ℕ) : ℤ) = X^2 + 2*Y^2 := by
    simp [x, y, sq_abs]
  have hdiv : p ∣ x^2 + 2*y^2 := by
    rw [← hnorm] at hdivInt
    exact_mod_cast hdivInt
  obtain ⟨k, hk⟩ := hdiv
  have kpos : 0 < k := by
    by_contra! hn
    have hk0 : k = 0 := by omega
    rw [hk, hk0, Nat.mul_zero] at hsumPos
    exact (Nat.lt_irrefl 0) hsumPos
  have ksmall : k < 3 := by
    by_contra! hk3
    have hle : 3*p ≤ x^2 + 2*y^2 := by
      rw [hk, Nat.mul_comm 3 p]
      exact Nat.mul_le_mul_left p hk3
    exact (not_le_of_gt hsumSmall) hle
  have hchoose (x y : ℕ) (he : p = x^2 + 2*y^2) : 0 < x ∧ 0 < y := by
    constructor
    · by_contra! h
      have hx0 : x = 0 := by omega
      simp [hx0] at he
      omega
    · by_contra! h
      have hy0 : y = 0 := by omega
      simp [hy0] at he
      exact no_prime_square hp x he.symm
  have kcases : k = 1 ∨ k = 2 := by omega
  rcases kcases with hk1 | hk2
  · have he : p = x^2 + 2*y^2 := by simpa [hk1] using hk.symm
    exact ⟨x, y, (hchoose x y he).1, (hchoose x y he).2, he⟩
  · have twoP : x^2 + 2*y^2 = p * 2 := by simpa [hk2] using hk
    have xsqEven : x^2 % 2 = 0 := by omega
    have xEven : x % 2 = 0 := by
      by_contra! hx
      have hx1 : x % 2 = 1 := by omega
      rw [Nat.pow_mod, hx1] at xsqEven
      omega
    let j := x / 2
    have hex : x = 2*j := by dsimp [j]; omega
    have he : p = y^2 + 2*j^2 := by
      rw [hex] at twoP
      nlinarith only [twoP]
    exact ⟨y, j, (hchoose y j he).1, (hchoose y j he).2, he⟩

#print axioms prime_eq_sq_add_two_sq

end A343099.Consolidated.PrimeNormTwo

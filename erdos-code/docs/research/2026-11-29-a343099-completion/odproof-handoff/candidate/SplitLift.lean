import PrimeNormTwo
import SignedRepresentation
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

namespace A343099.Consolidated.SplitLift

open OMA.S_oeis_a343099

private def U {R : Type*} [CommRing R] (a b x y : R) : R :=
  (x^2 + 2*y^2)*a + 2*x*y*b

private def V {R : Type*} [CommRing R] (a b x y : R) : R :=
  (x^2 + 2*y^2)*a - 2*x*y*b

private def W {R : Type*} [CommRing R] (b x y : R) : R :=
  (x^2 - 2*y^2)*b

private structure Row where
  d : ℕ
  a : ℕ
  b : ℕ
  q : ℕ
deriving DecidableEq

private def rows : List Row :=
  [⟨19,3,1,7⟩, ⟨43,3,5,5⟩, ⟨51,5,1,5⟩, ⟨67,3,7,7⟩, ⟨123,7,5,5⟩,
   ⟨163,9,1,11⟩, ⟨187,9,5,5⟩, ⟨267,11,5,5⟩, ⟨627,17,7,7⟩]

private abbrev valid (row : Row) : Prop :=
  0 < row.a ∧ 0 < row.b ∧ 1 < row.q ∧ row.d = 2*row.a^2 + row.b^2 ∧
    ∀ x y : Fin row.q,
      let a : ZMod row.q := row.a
      let b : ZMod row.q := row.b
      let X : ZMod row.q := x.val
      let Y : ZMod row.q := y.val
      (U a b X Y ^ 2 = W b X Y ^ 2 ∨ V a b X Y ^ 2 = W b X Y ^ 2) →
      x.val = 0 ∧ y.val = 0

private theorem all_valid : ∀ row ∈ rows, valid row := by
  have checked : rows.all (fun row => decide (valid row)) = true := by decide +kernel
  intro row h
  exact of_decide_eq_true (List.all_eq_true.mp checked row h)

private theorem rows_cover : ∀ d ∈ squarefreeCores, d ≠ 3 → d ≠ 11 →
    ∃ row ∈ rows, row.d = d := by decide +kernel

private theorem prime_eq_three {p : ℕ} (hp : p.Prime) (h : 3 ∣ p) : p = 3 := by
  rcases (Nat.dvd_prime hp).1 h with h1 | h3
  · omega
  · exact h3.symm

private theorem modulus_square_impossible {p q x y : ℕ} (hp : p.Prime)
    (hq : 1 < q) (hpxy : p = x^2 + 2*y^2) (hqx : q ∣ x) (hqy : q ∣ y) : False := by
  obtain ⟨k, hk⟩ := hqx
  obtain ⟨l, hl⟩ := hqy
  have hbig : q*q ∣ p := ⟨k^2 + 2*l^2, by rw [hpxy, hk, hl]; ring⟩
  have hqp : q ∣ p := dvd_trans (dvd_mul_right q q) hbig
  rcases (Nat.dvd_prime hp).1 hqp with h | h
  · omega
  · have bound := Nat.le_of_dvd hp.pos hbig
    nlinarith only [bound, h, hq]

private theorem row_forbids_collision {p x y : ℕ} (hp : p.Prime)
    (hpxy : p = x^2 + 2*y^2) {row : Row} (hrow : valid row) :
    ¬ (U (row.a : ℤ) row.b x y ^ 2 = W (row.b : ℤ) x y ^ 2 ∨
       V (row.a : ℤ) row.b x y ^ 2 = W (row.b : ℤ) x y ^ 2) := by
  intro collision
  obtain ⟨_, _, hq, _, hchecked⟩ := hrow
  have hqpos : 0 < row.q := by omega
  have hx : ((x % row.q : ℕ) : ZMod row.q) = (x : ZMod row.q) :=
    (ZMod.natCast_eq_natCast_iff' _ _ _).2 (Nat.mod_mod _ _)
  have hy : ((y % row.q : ℕ) : ZMod row.q) = (y : ZMod row.q) :=
    (ZMod.natCast_eq_natCast_iff' _ _ _).2 (Nat.mod_mod _ _)
  have hsmall := hchecked ⟨x % row.q, Nat.mod_lt _ hqpos⟩ ⟨y % row.q, Nat.mod_lt _ hqpos⟩
  have rootsZero : x % row.q = 0 ∧ y % row.q = 0 := by
    apply hsmall
    dsimp only
    rw [hx, hy]
    rcases collision with h | h
    · left
      simpa [U, W] using congrArg (fun z : ℤ => (z : ZMod row.q)) h
    · right
      simpa [V, W] using congrArg (fun z : ℤ => (z : ZMod row.q)) h
  exact modulus_square_impossible hp hq hpxy
    (Nat.dvd_of_mod_eq_zero rootsZero.1) (Nat.dvd_of_mod_eq_zero rootsZero.2)

private theorem special_three {p x y : ℕ} (hp : p.Prime) (hx : 0 < x) (hy : 0 < y)
    (hpxy : p = x^2 + 2*y^2) (collision :
      U (1 : ℤ) 1 x y ^ 2 = W (1 : ℤ) x y ^ 2 ∨
      V (1 : ℤ) 1 x y ^ 2 = W (1 : ℤ) x y ^ 2) : p = 3 := by
  have hx' : (0 : ℤ) < x := by exact_mod_cast hx
  have hy' : (0 : ℤ) < y := by exact_mod_cast hy
  rcases collision with he | he
  · rcases sq_eq_sq_iff_eq_or_eq_neg.mp he with h | h
    · unfold U W at h
      nlinarith only [h, mul_pos hx' hy', pow_pos hy' 2]
    · unfold U W at h
      nlinarith only [h, mul_pos hx' hy', pow_pos hx' 2]
  · apply prime_eq_three hp
    rcases sq_eq_sq_iff_eq_or_eq_neg.mp he with h | h
    · unfold V W at h
      have hfac : (2 * (y : ℤ)) * (2*y-x) = 0 := by linear_combination h
      have hrel : (2 : ℤ)*y - x = 0 := (mul_eq_zero.mp hfac).resolve_left (by positivity)
      have hxy : x = 2*y := by omega
      exact ⟨2*y^2, by rw [hpxy, hxy]; ring⟩
    · unfold V W at h
      have hfac : (2 * (x : ℤ)) * (x-y) = 0 := by linear_combination h
      have hrel : (x : ℤ)-y = 0 := (mul_eq_zero.mp hfac).resolve_left (by positivity)
      have hxy : x = y := by omega
      exact ⟨y^2, by rw [hpxy, hxy]; ring⟩

private theorem special_eleven {p x y : ℕ} (hp : p.Prime) (hpxy : p = x^2 + 2*y^2)
    (collision :
      U (1 : ℤ) 3 x y ^ 2 = W (3 : ℤ) x y ^ 2 ∨
      V (1 : ℤ) 3 x y ^ 2 = W (3 : ℤ) x y ^ 2) : p = 3 := by
  apply prime_eq_three hp
  have hP : (p : ℤ) = (x : ℤ)^2 + 2*(y : ℤ)^2 := by exact_mod_cast hpxy
  have hW : (3 : ℤ) ∣ W (3 : ℤ) x y := ⟨(x : ℤ)^2 - 2*(y : ℤ)^2, by unfold W; ring⟩
  have hshift : (3 : ℤ) ∣ 2*(x : ℤ)*y*3 := ⟨2*(x : ℤ)*y, by ring⟩
  have divisibility (v : ℤ) (h : v^2 = W (3 : ℤ) x y ^ 2) : (3 : ℤ) ∣ v := by
    rcases sq_eq_sq_iff_eq_or_eq_neg.mp h with he | he
    · rw [he]
      exact hW
    · rw [he]
      exact dvd_neg.mpr hW
  have hdvd : (3 : ℤ) ∣ (p : ℤ) := by
    rcases collision with h | h
    · have hdiff := dvd_sub (divisibility _ h) hshift
      convert hdiff using 1
      rw [hP]
      unfold U
      ring
    · have hsum := dvd_add (divisibility _ h) hshift
      convert hsum using 1
      rw [hP]
      unfold V
      ring
  exact_mod_cast hdvd

private theorem build_representation {d p a b x y : ℕ}
    (hd : d % 8 = 3) (ha : 0 < a) (hb : 0 < b) (hx : 0 < x) (hy : 0 < y)
    (hpodd : p % 2 = 1) (hpxy : p = x^2 + 2*y^2) (hcore : d = 2*a^2+b^2)
    (avoid : ¬ (U (a : ℤ) b x y ^ 2 = W (b : ℤ) x y ^ 2 ∨
                V (a : ℤ) b x y ^ 2 = W (b : ℤ) x y ^ 2)) :
    IsSumThreeDistinctOddSquares (d*p^2) := by
  have modEight : p^2 % 8 = 1 := by
    have h : p % 8 = 1 ∨ p % 8 = 3 ∨ p % 8 = 5 ∨ p % 8 = 7 := by omega
    rw [Nat.pow_mod]
    rcases h with h | h | h | h <;> rw [h]
  have hmod : (d*p^2) % 8 = 3 := by rw [Nat.mul_mod, hd, modEight]
  have norm : ((d*p^2 : ℕ) : ℤ) =
      U (a : ℤ) b x y ^ 2 + V (a : ℤ) b x y ^ 2 + W (b : ℤ) x y ^ 2 := by
    rw [hpxy, hcore]
    push_cast
    unfold U V W
    ring
  have aPos : (0 : ℤ) < a := by exact_mod_cast ha
  have bPos : (0 : ℤ) < b := by exact_mod_cast hb
  have xPos : (0 : ℤ) < x := by exact_mod_cast hx
  have yPos : (0 : ℤ) < y := by exact_mod_cast hy
  have diff : U (a : ℤ) b x y ^ 2 - V (a : ℤ) b x y ^ 2 =
      8*((x : ℤ)^2+2*(y : ℤ)^2)*a*x*y*b := by unfold U V; ring
  have positive : 0 < 8*((x : ℤ)^2+2*(y : ℤ)^2)*a*x*y*b := by positivity
  have huv : U (a : ℤ) b x y ^ 2 ≠ V (a : ℤ) b x y ^ 2 := by
    intro h
    rw [h, sub_self] at diff
    omega
  exact representation_of_signed_squares hmod norm huv
    (fun h => avoid (Or.inl h)) (fun h => avoid (Or.inr h))

/-- Exact split prime lifting for every core, except the two stated pairs. -/
theorem prime_lift_when_split {d p : ℕ} (hd : d ∈ squarefreeCores)
    (hp : p.Prime) (hpodd : p % 2 = 1) (t : ZMod p) (ht : t^2 = -2)
    (hnot : ¬ (p = 3 ∧ (d = 3 ∨ d = 11))) :
    IsSumThreeDistinctOddSquares (d*p^2) := by
  obtain ⟨x, y, hx, hy, hpxy⟩ := PrimeNormTwo.prime_eq_sq_add_two_sq hp hpodd t ht
  have coreMod : ∀ d ∈ squarefreeCores, d % 8 = 3 := by decide +kernel
  have hmod := coreMod d hd
  by_cases d3 : d = 3
  · subst d
    exact build_representation hmod (by decide) (by decide) hx hy hpodd hpxy
      (show 3 = 2*1^2+1^2 by decide)
      (fun h => hnot ⟨special_three hp hx hy hpxy h, Or.inl rfl⟩)
  by_cases d11 : d = 11
  · subst d
    exact build_representation hmod (by decide) (by decide) hx hy hpodd hpxy
      (show 11 = 2*1^2+3^2 by decide)
      (fun h => hnot ⟨special_eleven hp hpxy h, Or.inr rfl⟩)
  obtain ⟨row, hrow, he⟩ := rows_cover d hd d3 d11
  obtain ⟨ha, hb, _, hcore, _⟩ := all_valid row hrow
  exact build_representation hmod ha hb hx hy hpodd hpxy (he ▸ hcore)
    (row_forbids_collision hp hpxy (all_valid row hrow))

#print axioms prime_lift_when_split

end A343099.Consolidated.SplitLift

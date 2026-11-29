import SignedRepresentation
import Mathlib.Algebra.Field.ZMod
import Mathlib.NumberTheory.SumFourSquares
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

namespace A343099.Consolidated.NonsplitLift

open OMA.S_oeis_a343099

private def diagOne {R : Type*} [CommRing R] (w x y z : R) := w^2+x^2-y^2-z^2
private def diagTwo {R : Type*} [CommRing R] (w x y z : R) := w^2-x^2+y^2-z^2
private def diagThree {R : Type*} [CommRing R] (w x y z : R) := w^2-x^2-y^2+z^2

private def rotate {R : Type*} [CommRing R] (w x y z a b c : R) : R × R × R :=
  (diagOne w x y z*a + 2*(x*y-w*z)*b + 2*(x*z+w*y)*c,
   2*(x*y+w*z)*a + diagTwo w x y z*b + 2*(y*z-w*x)*c,
   2*(x*z-w*y)*a + 2*(y*z+w*x)*b + diagThree w x y z*c)

private theorem rotation_norm {R : Type*} [CommRing R] (w x y z a b c : R) :
    let v := rotate w x y z a b c
    v.1^2 + v.2.1^2 + v.2.2^2 = (w^2+x^2+y^2+z^2)^2 * (a^2+b^2+c^2) := by
  dsimp [rotate, diagOne, diagTwo, diagThree]
  ring

private theorem isotropic_collision {K : Type*} [Field K]
    (hnonsplit : ∀ r : K, r^2 ≠ -2) {a b c : K}
    (hnorm : a^2+b^2+c^2 = 0) (heq : a^2 = b^2) :
    a = 0 ∧ b = 0 ∧ c = 0 := by
  by_cases ha : a = 0
  · have hb : b = 0 := sq_eq_zero_iff.mp (by simpa [ha] using heq.symm)
    have hc : c = 0 := sq_eq_zero_iff.mp (by simpa [ha, hb] using hnorm)
    exact ⟨ha, hb, hc⟩
  · exfalso
    apply hnonsplit (c/a)
    rw [div_pow]
    apply (div_eq_iff (pow_ne_zero 2 ha)).2
    linear_combination hnorm + heq

private theorem diagonals_identify_zero {K : Type*} [Field K] (htwo : (2 : K) ≠ 0)
    {w x y z : K} (hnorm : w^2+x^2+y^2+z^2 = 0)
    (h1 : diagOne w x y z = 0) (h2 : diagTwo w x y z = 0) (h3 : diagThree w x y z = 0) :
    w = 0 ∧ x = 0 ∧ y = 0 ∧ z = 0 := by
  unfold diagOne at h1
  unfold diagTwo at h2
  unfold diagThree at h3
  have hw4 : (2 : K)^2*w^2 = 0 := by linear_combination h1 + h2 + h3 + hnorm
  have hw : w = 0 := sq_eq_zero_iff.mp ((mul_eq_zero.mp hw4).resolve_left (pow_ne_zero 2 htwo))
  have hx2 : (2 : K)*x^2 = 0 := by rw [hw] at h1 hnorm; linear_combination h1 + hnorm
  have hy2 : (2 : K)*y^2 = 0 := by rw [hw] at h2 hnorm; linear_combination h2 + hnorm
  have hz2 : (2 : K)*z^2 = 0 := by rw [hw] at h3 hnorm; linear_combination h3 + hnorm
  exact ⟨hw, sq_eq_zero_iff.mp ((mul_eq_zero.mp hx2).resolve_left htwo),
    sq_eq_zero_iff.mp ((mul_eq_zero.mp hy2).resolve_left htwo),
    sq_eq_zero_iff.mp ((mul_eq_zero.mp hz2).resolve_left htwo)⟩

private def seed : ℕ → ℕ × ℕ
  | 3 => (1,1)
  | 11 => (1,3)
  | 19 => (3,1)
  | 43 => (3,5)
  | 51 => (5,1)
  | 67 => (3,7)
  | 123 => (7,5)
  | 163 => (9,1)
  | 187 => (9,5)
  | 267 => (11,5)
  | 627 => (17,7)
  | _ => (0,0)

private theorem seed_ok : ∀ d ∈ squarefreeCores,
    d % 8 = 3 ∧ d = 2*(seed d).1^2+(seed d).2^2 ∧ (seed d).1.Coprime (seed d).2 := by
  decide +kernel

/-- The four-square rotation supplies a witness at every nonsplit odd prime. -/
theorem prime_lift_when_nonsplit {d p : ℕ} (hd : d ∈ squarefreeCores)
    (hp : p.Prime) (hpodd : p % 2 = 1) (hnonsplit : ∀ t : ZMod p, t^2 ≠ -2) :
    IsSumThreeDistinctOddSquares (d*p^2) := by
  have : Fact p.Prime := ⟨hp⟩
  have : NeZero p := ⟨hp.ne_zero⟩
  have htwo : (2 : ZMod p) ≠ 0 := by
    intro h
    have hdvd := (ZMod.natCast_eq_zero_iff 2 p).mp h
    have hle := Nat.le_of_dvd (by decide : 0 < 2) hdvd
    have hpge := hp.two_le
    omega
  obtain ⟨hdmod, hdSeed, hcop⟩ := seed_ok d hd
  let a := (seed d).1
  let b := (seed d).2
  have seedNorm : (a : ℤ)^2 + (a : ℤ)^2 + (b : ℤ)^2 = (d : ℤ) := by
    change d = 2*a^2+b^2 at hdSeed
    have h : a^2 + a^2 + b^2 = d := by omega
    exact_mod_cast h
  have nonzeroSeed : (a : ZMod p) ≠ 0 ∨ (b : ZMod p) ≠ 0 := by
    by_contra! h
    have hdiv := Nat.dvd_gcd ((ZMod.natCast_eq_zero_iff a p).mp h.1)
      ((ZMod.natCast_eq_zero_iff b p).mp h.2)
    change Nat.Coprime a b at hcop
    rw [hcop.gcd_eq_one] at hdiv
    exact hp.not_dvd_one hdiv
  obtain ⟨w, x, y, z, hprimeNorm⟩ := Nat.sum_four_squares p
  have normInt : (w : ℤ)^2 + (x : ℤ)^2 + (y : ℤ)^2 + (z : ℤ)^2 = p := by
    exact_mod_cast hprimeNorm
  have normMod : (w : ZMod p)^2 + (x : ZMod p)^2 + (y : ZMod p)^2 + (z : ZMod p)^2 = 0 := by
    simpa only [Nat.cast_pow, Nat.cast_add, ZMod.natCast_self] using congrArg (fun n : ℕ => (n : ZMod p)) hprimeNorm
  have hmod : (d*p^2) % 8 = 3 := by
    have h : p % 8 = 1 ∨ p % 8 = 3 ∨ p % 8 = 5 ∨ p % 8 = 7 := by omega
    rw [Nat.mul_mod, hdmod, Nat.pow_mod]
    rcases h with h | h | h | h <;> rw [h]
  by_contra bad
  have everyZero (r s t : ℤ) (he : r^2+s^2+t^2 = d) :
      rotate (w : ZMod p) x y z (r : ZMod p) s t = (0,0,0) := by
    have eqInt := rotation_norm (w : ℤ) x y z r s t
    dsimp only at eqInt
    rw [normInt, he] at eqInt
    let v := rotate (w : ℤ) x y z r s t
    have hiNorm : ((d*p^2 : ℕ) : ℤ) = v.1^2 + v.2.1^2 + v.2.2^2 := by
      push_cast
      rw [mul_comm]
      exact eqInt.symm
    have collide : v.1^2 = v.2.1^2 ∨ v.1^2 = v.2.2^2 ∨ v.2.1^2 = v.2.2^2 := by
      by_contra! h
      exact bad (representation_of_signed_squares hmod hiNorm h.1 h.2.1 h.2.2)
    let vf := rotate (w : ZMod p) x y z (r : ZMod p) s t
    have coe1 : (v.1 : ZMod p) = vf.1 := by simp [v, vf, rotate, diagOne]
    have coe2 : (v.2.1 : ZMod p) = vf.2.1 := by simp [v, vf, rotate, diagTwo]
    have coe3 : (v.2.2 : ZMod p) = vf.2.2 := by simp [v, vf, rotate, diagThree]
    have hfNorm : vf.1^2 + vf.2.1^2 + vf.2.2^2 = 0 := by
      have h := congrArg (fun u : ℤ => (u : ZMod p)) hiNorm
      push_cast at h
      rw [coe1, coe2, coe3, ZMod.natCast_self, zero_pow (by decide : 2 ≠ 0), mul_zero] at h
      exact h.symm
    have zeros : vf.1 = 0 ∧ vf.2.1 = 0 ∧ vf.2.2 = 0 := by
      rcases collide with h | h | h
      · have hi := congrArg (fun u : ℤ => (u : ZMod p)) h
        push_cast at hi
        rw [coe1, coe2] at hi
        exact isotropic_collision hnonsplit hfNorm hi
      · have hi := congrArg (fun u : ℤ => (u : ZMod p)) h
        push_cast at hi
        rw [coe1, coe3] at hi
        have result := isotropic_collision hnonsplit (by linear_combination hfNorm :
          vf.1^2 + vf.2.2^2 + vf.2.1^2 = 0) hi
        exact ⟨result.1, result.2.2, result.2.1⟩
      · have hi := congrArg (fun u : ℤ => (u : ZMod p)) h
        push_cast at hi
        rw [coe2, coe3] at hi
        have result := isotropic_collision hnonsplit (by linear_combination hfNorm :
          vf.2.1^2 + vf.2.2^2 + vf.1^2 = 0) hi
        exact ⟨result.2.2, result.1, result.2.1⟩
    exact Prod.ext zeros.1 (Prod.ext zeros.2.1 zeros.2.2)
  have coefficient_zero {c r : ZMod p} (hr : r ≠ 0) (h : 2*r*c = 0) : c = 0 :=
    (mul_eq_zero.mp h).resolve_left (mul_ne_zero htwo hr)
  have diagonalOne (r s t : ℤ) (h : r^2+s^2+t^2 = d)
      (hr : (r : ZMod p) ≠ 0) : diagOne (w : ZMod p) x y z = 0 := by
    have pos := congrArg Prod.fst (everyZero r s t h)
    have neg := congrArg Prod.fst (everyZero (-r) s t (by simpa only [neg_sq] using h))
    apply coefficient_zero hr
    dsimp [rotate] at pos neg
    push_cast at neg
    linear_combination pos - neg
  have diagonalTwo (r s t : ℤ) (h : r^2+s^2+t^2 = d)
      (hs : (s : ZMod p) ≠ 0) : diagTwo (w : ZMod p) x y z = 0 := by
    have pos := congrArg (fun v : ZMod p × ZMod p × ZMod p => v.2.1) (everyZero r s t h)
    have neg := congrArg (fun v : ZMod p × ZMod p × ZMod p => v.2.1)
      (everyZero r (-s) t (by simpa only [neg_sq] using h))
    apply coefficient_zero hs
    dsimp [rotate] at pos neg
    push_cast at neg
    linear_combination pos - neg
  have diagonalThree (r s t : ℤ) (h : r^2+s^2+t^2 = d)
      (ht : (t : ZMod p) ≠ 0) : diagThree (w : ZMod p) x y z = 0 := by
    have pos := congrArg (fun v : ZMod p × ZMod p × ZMod p => v.2.2) (everyZero r s t h)
    have neg := congrArg (fun v : ZMod p × ZMod p × ZMod p => v.2.2)
      (everyZero r s (-t) (by simpa only [neg_sq] using h))
    apply coefficient_zero ht
    dsimp [rotate] at pos neg
    push_cast at neg
    linear_combination pos - neg
  have diagonalZeros : diagOne (w : ZMod p) x y z = 0 ∧
      diagTwo (w : ZMod p) x y z = 0 ∧ diagThree (w : ZMod p) x y z = 0 := by
    rcases nonzeroSeed with ha | hb
    · have h : ((a : ℤ) : ZMod p) ≠ 0 := by exact_mod_cast ha
      exact ⟨diagonalOne a a b seedNorm h, diagonalTwo a a b seedNorm h,
        diagonalThree b a a (by linarith only [seedNorm]) h⟩
    · have h : ((b : ℤ) : ZMod p) ≠ 0 := by exact_mod_cast hb
      exact ⟨diagonalOne b a a (by linarith only [seedNorm]) h,
        diagonalTwo a b a (by linarith only [seedNorm]) h,
        diagonalThree a a b seedNorm h⟩
  obtain ⟨hw0, hx0, hy0, hz0⟩ :=
    diagonals_identify_zero htwo normMod diagonalZeros.1 diagonalZeros.2.1 diagonalZeros.2.2
  have zero_of_component (k : ℕ) (hk : k^2 ≤ p) (hzero : (k : ZMod p) = 0) : k = 0 := by
    by_contra! hk0
    have hdiv := (ZMod.natCast_eq_zero_iff k p).mp hzero
    have hle := Nat.le_of_dvd (by omega : 0 < k) hdiv
    have bound := Nat.pow_le_pow_left hle 2
    nlinarith only [hk, bound, hp.two_le]
  have hw := zero_of_component w (by omega) hw0
  have hx := zero_of_component x (by omega) hx0
  have hy := zero_of_component y (by omega) hy0
  have hz := zero_of_component z (by omega) hz0
  rw [hw, hx, hy, hz] at hprimeNorm
  have hp0 := hp.ne_zero
  norm_num at hprimeNorm
  exact hp0 hprimeNorm.symm

#print axioms prime_lift_when_nonsplit

end A343099.Consolidated.NonsplitLift

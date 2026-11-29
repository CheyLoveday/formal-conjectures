/-
A343099 prime transport, PT2.1 in the shape used by PT2.2, and the box collision.

`source/prime-transport/PROOF.md` PT2.2: the eigenline map `T = L_alpha - r` has
image of cardinality `p^2` (PT2.1, `PT21.card_neg_eigen_of_pure`), the integer box
`{0,...,m}^4` with `m = floor(sqrt p)` has `(m+1)^4 > p^2` points, so two distinct box
points collide; their difference `B` is a nonzero integral quaternion with
`(alpha - r) B = p * delta` and `N(B) <= 4 m^2 < 4p`.

This file instantiates PT2.1 at `F = ZMod p` for the PT1 seed `alpha = a i + a j + b k`
and produces the integral box difference `B` together with the exact eigenline
congruence, i.e. the complete hypothesis set that `A343099.PT2Support.exists_eigen_delta`
and `M6.transport_seed` (PT3) consume.

No `sorry`, no extra axioms, no `native_decide`.
-/
import Mathlib
import PT21
import PT2Support

namespace A343099.PT22

open Quaternion

theorem two_ne_zero_zmod {p : ℕ} [Fact p.Prime] (hp2 : p ≠ 2) : (2 : ZMod p) ≠ 0 := by
  intro h
  have hp : p.Prime := Fact.out
  have hdvd : p ∣ 2 := (ZMod.natCast_eq_zero_iff 2 p).mp h
  have hge : 2 ≤ p := hp.two_le
  rcases Nat.lt_or_ge 2 p with hlt | hge'
  · exact absurd hdvd (Nat.not_dvd_of_pos_of_lt (by norm_num) hlt)
  · exact hp2 (le_antisymm hge' hge)

/-- The PT1 seed `a i + a j + b k` over `ZMod p`. -/
def seed (p : ℕ) (a b : ℤ) : Quaternion (ZMod p) :=
  ⟨0, (a : ZMod p), (a : ZMod p), (b : ZMod p)⟩

theorem seed_re (p : ℕ) (a b : ℤ) : (seed p a b).re = 0 := rfl

theorem seed_star (p : ℕ) (a b : ℤ) : star (seed p a b) = -seed p a b := by
  ext <;> simp [seed]

theorem seed_normSq (p : ℕ) (a b : ℤ) :
    Quaternion.normSq (seed p a b) = (((2 * a ^ 2 + b ^ 2 : ℤ)) : ZMod p) := by
  rw [Quaternion.normSq_def']
  simp [seed]
  push_cast
  ring

theorem seed_sq (p : ℕ) (a b : ℤ) :
    seed p a b * seed p a b = -(((2 * a ^ 2 + b ^ 2 : ℤ)) : ZMod p) := by
  have h2 := Quaternion.star_mul_self (seed p a b)
  rw [seed_star, neg_mul, seed_normSq] at h2
  calc seed p a b * seed p a b = -(-(seed p a b * seed p a b)) := by rw [neg_neg]
    _ = -(((2 * a ^ 2 + b ^ 2 : ℤ)) : ZMod p) := by rw [h2]

/-- **PT2.1 over `ZMod p`**: the eigenline of the seed has exactly `p^2` elements. -/
theorem card_eigen_zmod (p : ℕ) [Fact p.Prime] (a b r : ℤ) (hp2 : p ≠ 2)
    (hroot : (r : ZMod p) * (r : ZMod p) = -(((2 * a ^ 2 + b ^ 2 : ℤ)) : ZMod p))
    (hr0 : (r : ZMod p) ≠ 0) :
    Fintype.card {x : Quaternion (ZMod p) // seed p a b * x = (r : ZMod p) * x} = p ^ 2 := by
  have hα := seed_sq p a b
  have hpure := seed_re p a b
  have hd : (((2 * a ^ 2 + b ^ 2 : ℤ)) : ZMod p) ≠ 0 := by
    intro h
    apply hr0
    have h' : (r : ZMod p) * (r : ZMod p) = 0 := by rw [hroot, h, neg_zero]
    exact mul_self_eq_zero.mp h'
  have hcard := PT21.card_eigen_of_pure (F := ZMod p) hα hroot hd hr0 (two_ne_zero_zmod hp2) hpure
  rwa [ZMod.card] at hcard

/-- **PT2.1 over `ZMod p`, image form**: the `(-r)`-eigenline (the image of `T`) has
exactly `p^2` elements.  This is the `hS` that `PT2Support.exists_box_collision` needs. -/
theorem card_neg_eigen_zmod (p : ℕ) [Fact p.Prime] (a b r : ℤ) (hp2 : p ≠ 2)
    (hroot : (r : ZMod p) * (r : ZMod p) = -(((2 * a ^ 2 + b ^ 2 : ℤ)) : ZMod p))
    (hr0 : (r : ZMod p) ≠ 0) :
    Fintype.card {x : Quaternion (ZMod p) // seed p a b * x = (-(r : ZMod p)) * x} = p ^ 2 := by
  have hα := seed_sq p a b
  have hpure := seed_re p a b
  have hd : (((2 * a ^ 2 + b ^ 2 : ℤ)) : ZMod p) ≠ 0 := by
    intro h
    apply hr0
    have h' : (r : ZMod p) * (r : ZMod p) = 0 := by rw [hroot, h, neg_zero]
    exact mul_self_eq_zero.mp h'
  have hcard := PT21.card_neg_eigen_of_pure (F := ZMod p) hα hroot hd hr0
    (two_ne_zero_zmod hp2) hpure
  rwa [ZMod.card] at hcard

/-- The box point as a quaternion over `ZMod p`. -/
def qbox (p m : ℕ) (v : Fin 4 → Fin (m + 1)) : Quaternion (ZMod p) :=
  ⟨((v 0 : ℕ) : ZMod p), ((v 1 : ℕ) : ZMod p), ((v 2 : ℕ) : ZMod p),
    ((v 3 : ℕ) : ZMod p)⟩

theorem sqrt_sq_lt {p : ℕ} (hp : 0 < p) : p ^ 2 < (Nat.sqrt p + 1) ^ 4 := by
  have hsqrt : p < (Nat.sqrt p + 1) ^ 2 := Nat.lt_succ_sqrt' p
  have hpos : 0 < p := hp
  have hmul : p * p < (Nat.sqrt p + 1) ^ 2 * (Nat.sqrt p + 1) ^ 2 :=
    mul_self_lt_mul_self (Nat.zero_le p) hsqrt
  calc p ^ 2 = p * p := by rw [pow_two]
    _ < (Nat.sqrt p + 1) ^ 2 * (Nat.sqrt p + 1) ^ 2 := hmul
    _ = (Nat.sqrt p + 1) ^ 4 := by ring

/-- For a prime `p`, `floor(sqrt p)^2 < p` (no prime is a perfect square). -/
theorem sqrt_sq_lt_prime {p : ℕ} (hp : p.Prime) : Nat.sqrt p ^ 2 < p := by
  have h1 : Nat.sqrt p ^ 2 ≤ p := Nat.sqrt_le' p
  rcases lt_or_eq_of_le h1 with h | h
  · exact h
  · exfalso
    have hdvd : Nat.sqrt p ∣ p := by
      refine ⟨Nat.sqrt p, ?_⟩
      rw [pow_two] at h
      exact h.symm
    rcases hp.eq_one_or_self_of_dvd (Nat.sqrt p) hdvd with h1 | h1
    · rw [h1] at h
      have := hp.two_le
      omega
    · rw [h1] at h
      have := hp.two_le
      nlinarith

/-- The PT1 seed as an *integral* quaternion. -/
def seedZ (a b : ℤ) : Quaternion ℤ := ⟨0, a, a, b⟩

theorem red_seedZ (p : ℕ) (a b : ℤ) :
    PT2Support.red p (seedZ a b) = seed p a b := by
  ext <;> simp [PT2Support.red, seedZ, seed]

theorem red_coe_sub (p : ℕ) (a b r : ℤ) :
    PT2Support.red p (seedZ a b - Quaternion.coe r) = seed p a b - (r : ZMod p) := by
  ext <;> simp [PT2Support.red, seedZ, seed]

theorem red_qbox (p m : ℕ) (v w : Fin 4 → Fin (m + 1)) :
    PT2Support.red p (PT2Support.boxDiff v w) = qbox p m v - qbox p m w := by
  ext <;> simp [PT2Support.red, PT2Support.boxDiff, qbox] <;> push_cast <;> ring

/-- **PT2.2, assembled.**  For an odd prime `p` with a nonzero root `r` of `-d` modulo `p`
(`d = 2a^2 + b^2` the norm of the PT1 seed), the box pigeonhole of `PT2Support` applied to
the `(-r)`-eigenline of cardinality `p^2` produces a *nonzero* integral box difference `B`
with

* `N(B) <= 4 * floor(sqrt p)^2`,
* the exact eigenline congruence `(alpha - r) * B = 0` modulo `p`.

This is precisely the hypothesis package that `PT2Support.exists_eigen_delta` turns into
`(alpha - r) * B = p * delta`. -/
theorem exists_box_eigen (p : ℕ) [Fact p.Prime] (a b r : ℤ) (hp2 : p ≠ 2)
    (hroot : (r : ZMod p) * (r : ZMod p) = -(((2 * a ^ 2 + b ^ 2 : ℤ)) : ZMod p))
    (hr0 : (r : ZMod p) ≠ 0) :
    ∃ v w : Fin 4 → Fin (Nat.sqrt p + 1), v ≠ w ∧
      PT2Support.boxDiff v w ≠ 0 ∧
      Quaternion.normSq (PT2Support.boxDiff v w) ≤ 4 * (Nat.sqrt p : ℤ) ^ 2 ∧
      PT2Support.red p ((seedZ a b - (r : Quaternion ℤ)) * PT2Support.boxDiff v w) = 0 := by
  have hp : p.Prime := Fact.out
  have hm : p ^ 2 < (Nat.sqrt p + 1) ^ 4 := sqrt_sq_lt (Nat.Prime.pos hp)
  have hS : Fintype.card {x : Quaternion (ZMod p) //
      seed p a b * x = (-(r : ZMod p)) * x} = p ^ 2 :=
    card_neg_eigen_zmod p a b r hp2 hroot hr0
  have hmem : ∀ v : Fin 4 → ZMod p,
      seed p a b * PT21.T (seed p a b) (r : ZMod p) ⟨v 0, v 1, v 2, v 3⟩ =
        (-(r : ZMod p)) * PT21.T (seed p a b) (r : ZMod p) ⟨v 0, v 1, v 2, v 3⟩ :=
    fun v => by
      simpa [PT21.T, sub_mul] using PT21.T_minus (seed_sq p a b) hroot
        (⟨v 0, v 1, v 2, v 3⟩ : Quaternion (ZMod p))
  obtain ⟨v, w, hne, heq⟩ :=
    PT2Support.exists_box_collision (p := p) (m := Nat.sqrt p) hS hm
      (fun v : Fin 4 → ZMod p =>
        (⟨PT21.T (seed p a b) (r : ZMod p) ⟨v 0, v 1, v 2, v 3⟩, hmem v⟩ :
          {x : Quaternion (ZMod p) // seed p a b * x = (-(r : ZMod p)) * x}))
  refine ⟨v, w, hne, PT2Support.boxDiff_ne_zero hne,
    PT2Support.normSq_boxDiff_le v w, ?_⟩
  have hkey : PT2Support.red p ((seedZ a b - (r : Quaternion ℤ)) * PT2Support.boxDiff v w) =
      (seed p a b - (r : ZMod p)) * (qbox p (Nat.sqrt p) v - qbox p (Nat.sqrt p) w) := by
    ext <;> simp [PT2Support.red, PT2Support.boxDiff, qbox, seedZ, seed, Quaternion.re_mul,
      Quaternion.imI_mul, Quaternion.imJ_mul, Quaternion.imK_mul] <;> push_cast <;> ring
  rw [hkey]
  have hcol : (seed p a b - (r : ZMod p)) * qbox p (Nat.sqrt p) v =
      (seed p a b - (r : ZMod p)) * qbox p (Nat.sqrt p) w := by
    have h2 := congrArg Subtype.val heq
    simpa [PT21.T, qbox] using h2
  have h3 : (seed p a b - (r : ZMod p)) * qbox p (Nat.sqrt p) v -
      (seed p a b - (r : ZMod p)) * qbox p (Nat.sqrt p) w = 0 := sub_eq_zero.mpr hcol
  rwa [← mul_sub] at h3

/-- **PT2.2 capstone.**  For an odd prime `p` with a nonzero root `r` of `-d` modulo `p`
(`d = 2a^2+b^2`), there is a nonzero integral quaternion `B` with

* `(alpha - r) * B = p * delta` for some integral `delta` (exact, no division), and
* `N(B) < 4 p`.

Together with `A343099.PureNormForm.eigen_norm_eq_one_two_three` this gives
`N(B) in {p, 2p, 3p}`, the norm-`p` eigenline lift of PT2 modulo only the PT2.3
normalisation (already in `M6.normalize_two` / `M6.normalize_three`). -/
theorem exists_eigen_B (p : ℕ) [Fact p.Prime] (a b r : ℤ) (hp2 : p ≠ 2)
    (hroot : (r : ZMod p) * (r : ZMod p) = -(((2 * a ^ 2 + b ^ 2 : ℤ)) : ZMod p))
    (hr0 : (r : ZMod p) ≠ 0) :
    ∃ B δ : Quaternion ℤ, B ≠ 0 ∧
      (seedZ a b - (r : Quaternion ℤ)) * B = (p : Quaternion ℤ) * δ ∧
      Quaternion.normSq B < 4 * (p : ℤ) := by
  obtain ⟨v, w, -, hBne, hbox, hred⟩ := exists_box_eigen p a b r hp2 hroot hr0
  obtain ⟨δ, hδ⟩ := PT2Support.exists_eigen_delta hred
  refine ⟨PT2Support.boxDiff v w, δ, hBne, hδ, ?_⟩
  have hp : p.Prime := Fact.out
  have hm2 : (Nat.sqrt p : ℤ) ^ 2 < (p : ℤ) := by
    have h := sqrt_sq_lt_prime hp
    exact_mod_cast h
  nlinarith

#print axioms A343099.PT22.seed_sq
#print axioms A343099.PT22.card_eigen_zmod
#print axioms A343099.PT22.card_neg_eigen_zmod
#print axioms A343099.PT22.exists_box_eigen
#print axioms A343099.PT22.exists_eigen_B

end A343099.PT22

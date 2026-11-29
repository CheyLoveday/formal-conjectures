/-
A343099 · swarm smx1yknwj · member m2 · direction d6 ("seed feasibility").

PT1 of `source/prime-transport/PROOF.md`, checked against the native definitions in
`A343099/Defs.lean` (Lean 4.35.0, Mathlib 56a005855ea1):

  * a squarefree bad `d` has a primitive seed `d = 2a^2 + b^2` with `a`, `b` odd and coprime;
  * the arithmetic obstruction behind it: an odd prime `q | 2a^2 + b^2` is `1` or `3` mod 8
    unless `q^2 | 2a^2 + b^2`; hence every prime divisor of a squarefree bad core is
    `1` or `3` mod 8 (`PrimeSupportObstruction`, squarefree form);
  * concrete audit: `35 = 2a^2 + b^2` is impossible (prime `5`, `5 % 8 = 5`), and `35`
    is indeed not `Bad` (`35 = 1^2 + 3^2 + 5^2`).  So the seed route and badness agree.
-/
import LegendreThreeSquares
import A343099.Defs
import Mathlib.NumberTheory.LegendreSymbol.QuadraticReciprocity
import Mathlib.Data.Nat.ModEq

set_option maxHeartbeats 2000000

namespace A343099.SeedAudit

open A343099

/-! ## 1. Three squares summing to `3 mod 8` are all odd -/

lemma odd_of_three_squares {n x y z : ℕ} (hn : n % 8 = 3) (h : x ^ 2 + y ^ 2 + z ^ 2 = n) :
    x % 2 = 1 ∧ y % 2 = 1 ∧ z % 2 = 1 := by
  have checked : ∀ u v w : Fin 8, (u.val ^ 2 + v.val ^ 2 + w.val ^ 2) % 8 = 3 →
      u.val % 2 = 1 ∧ v.val % 2 = 1 ∧ w.val % 2 = 1 := by decide +kernel
  have modEight (m : ℕ) : Nat.ModEq 8 (m % 8) m := by simp [Nat.ModEq]
  have hsum := (((modEight x).pow 2).add ((modEight y).pow 2)).add ((modEight z).pow 2)
  have hmod : ((x % 8) ^ 2 + (y % 8) ^ 2 + (z % 8) ^ 2) % 8 = 3 := by
    rw [show ((x % 8) ^ 2 + (y % 8) ^ 2 + (z % 8) ^ 2) % 8 = (x ^ 2 + y ^ 2 + z ^ 2) % 8
      from hsum, h, hn]
  have hres := checked ⟨x % 8, Nat.mod_lt _ (by decide)⟩ ⟨y % 8, Nat.mod_lt _ (by decide)⟩
    ⟨z % 8, Nat.mod_lt _ (by decide)⟩ hmod
  simpa only [Nat.mod_mod_of_dvd _ (by decide : 2 ∣ 8)] using hres

/-! ## 2. Three distinct odd squares give the registered predicate -/

lemma representable_of_indices {n a b c : ℕ} (hab : a < b) (hbc : b < c)
    (h : (2 * a + 1) ^ 2 + (2 * b + 1) ^ 2 + (2 * c + 1) ^ 2 = n) : Representable n :=
  ⟨a, b, c, hab, hbc, h.symm⟩

lemma representable_of_three_distinct_odd {n x y z : ℕ}
    (hx : x % 2 = 1) (hy : y % 2 = 1) (hz : z % 2 = 1)
    (hxy : x ≠ y) (hxz : x ≠ z) (hyz : y ≠ z)
    (h : x ^ 2 + y ^ 2 + z ^ 2 = n) : Representable n := by
  obtain ⟨a, rfl⟩ : ∃ a, x = 2 * a + 1 := ⟨x / 2, by omega⟩
  obtain ⟨b, rfl⟩ : ∃ b, y = 2 * b + 1 := ⟨y / 2, by omega⟩
  obtain ⟨c, rfl⟩ : ∃ c, z = 2 * c + 1 := ⟨z / 2, by omega⟩
  have key : ∀ p q r : ℕ, p < q → q < r →
      (2 * p + 1) ^ 2 + (2 * q + 1) ^ 2 + (2 * r + 1) ^ 2 = n → Representable n := by
    intro p q r hpq hqr he
    exact ⟨p, q, r, hpq, hqr, he.symm⟩
  rcases lt_or_gt_of_ne hxy with h1 | h1
  · rcases lt_or_gt_of_ne hyz with h2 | h2
    · exact key a b c (by omega) (by omega) h
    · rcases lt_or_gt_of_ne hxz with h3 | h3
      · exact key a c b (by omega) (by omega) (by rw [← h]; ring)
      · exact key c a b (by omega) (by omega) (by rw [← h]; ring)
  · rcases lt_or_gt_of_ne hxz with h3 | h3
    · exact key b a c (by omega) (by omega) (by rw [← h]; ring)
    · rcases lt_or_gt_of_ne hyz with h2 | h2
      · exact key b c a (by omega) (by omega) (by rw [← h]; ring)
      · exact key c b a (by omega) (by omega) (by rw [← h]; ring)

/-! ## 3. Primitivity of the seed -/

lemma coprime_of_seed {d a b : ℕ} (hsf : Squarefree d) (hd : d = 2 * a ^ 2 + b ^ 2) :
    a.Coprime b := by
  have hga : Nat.gcd a b * Nat.gcd a b ∣ a * a :=
    mul_dvd_mul (Nat.gcd_dvd_left a b) (Nat.gcd_dvd_left a b)
  have hgb : Nat.gcd a b * Nat.gcd a b ∣ b * b :=
    mul_dvd_mul (Nat.gcd_dvd_right a b) (Nat.gcd_dvd_right a b)
  have h2 : Nat.gcd a b * Nat.gcd a b ∣ d := by
    rw [hd]
    have h1 : Nat.gcd a b * Nat.gcd a b ∣ 2 * (a * a) := dvd_mul_of_dvd_right hga 2
    have h3 : Nat.gcd a b * Nat.gcd a b ∣ 2 * (a * a) + b * b := dvd_add h1 hgb
    convert h3 using 2 <;> ring
  exact Nat.isUnit_iff.mp (hsf (Nat.gcd a b) h2)

/-! ## 4. The primitive seed of a squarefree bad core (PT1) -/

theorem seed_of_bad {d : ℕ} (hsf : Squarefree d) (hbad : Bad d) :
    ∃ a b : ℕ, a % 2 = 1 ∧ b % 2 = 1 ∧ a.Coprime b ∧ d = 2 * a ^ 2 + b ^ 2 := by
  have hlast : ¬ ∃ a b : ℕ, d = 4 ^ a * (8 * b + 7) := by
    rintro ⟨a, b, hd⟩
    subst hd
    rcases a with _ | a
    · have h3 : (8 * b + 7) % 8 = 3 := by simpa using hbad.1
      omega
    · have h4 : 4 ∣ 4 ^ (a + 1) * (8 * b + 7) :=
        dvd_mul_of_dvd_left (dvd_pow_self 4 (Nat.succ_ne_zero a)) _
      have h0 : (4 ^ (a + 1) * (8 * b + 7)) % 4 = 0 := Nat.mod_eq_zero_of_dvd h4
      have h8 : (4 ^ (a + 1) * (8 * b + 7)) % 8 = 3 := hbad.1
      omega
  obtain ⟨x, y, z, hsum⟩ := (ThreeSquares.sum_three_squares_nat_iff d).2 hlast
  obtain ⟨hx, hy, hz⟩ := odd_of_three_squares hbad.1 hsum
  have hsome : x = y ∨ x = z ∨ y = z := by
    by_contra hall
    push Not at hall
    exact hbad.2 (representable_of_three_distinct_odd hx hy hz hall.1 hall.2.1 hall.2.2 hsum)
  rcases hsome with hxy | hxz | hyz
  · have hd : d = 2 * x ^ 2 + z ^ 2 := by rw [← hsum, hxy]; ring
    exact ⟨x, z, hx, hz, coprime_of_seed hsf hd, hd⟩
  · have hd : d = 2 * x ^ 2 + y ^ 2 := by rw [← hsum, hxz]; ring
    exact ⟨x, y, hx, hy, coprime_of_seed hsf hd, hd⟩
  · have hd : d = 2 * y ^ 2 + x ^ 2 := by rw [← hsum, hyz]; ring
    exact ⟨y, x, hy, hx, coprime_of_seed hsf hd, hd⟩

/-! ## 5. The arithmetic obstruction: `q | 2a^2 + b^2`, `q` odd, `q^2` not dividing -/

theorem prime_support_of_seed {q a b : ℕ} (hq : q.Prime) (hq2 : q ≠ 2)
    (h : q ∣ 2 * a ^ 2 + b ^ 2) (hsq : ¬ q ^ 2 ∣ 2 * a ^ 2 + b ^ 2) :
    q % 8 = 1 ∨ q % 8 = 3 := by
  have : Fact q.Prime := ⟨hq⟩
  simp only [pow_two] at h hsq
  by_cases hqa : q ∣ a
  · exfalso
    apply hsq
    have ha0 : (a : ZMod q) = 0 := (ZMod.natCast_eq_zero_iff a q).mpr hqa
    have hsumZ : 2 * ((a : ZMod q) * (a : ZMod q)) + (b : ZMod q) * (b : ZMod q) = 0 := by
      have hc : ((2 * (a * a) + b * b : ℕ) : ZMod q) = 0 :=
        (ZMod.natCast_eq_zero_iff _ q).mpr h
      push_cast at hc
      exact hc
    have hb2 : (b : ZMod q) * (b : ZMod q) = 0 := by
      rw [ha0] at hsumZ
      simpa using hsumZ
    have hb0 : (b : ZMod q) = 0 := mul_self_eq_zero.mp hb2
    have hqb : q ∣ b := (ZMod.natCast_eq_zero_iff b q).mp hb0
    obtain ⟨a', rfl⟩ := hqa
    obtain ⟨b', rfl⟩ := hqb
    exact ⟨2 * a' ^ 2 + b' ^ 2, by ring⟩
  · have ha0 : (a : ZMod q) ≠ 0 := fun hcon => hqa ((ZMod.natCast_eq_zero_iff a q).mp hcon)
    have hsumZ : 2 * (a : ZMod q) ^ 2 + (b : ZMod q) ^ 2 = 0 := by
      have hc : ((2 * (a * a) + b * b : ℕ) : ZMod q) = 0 :=
        (ZMod.natCast_eq_zero_iff _ q).mpr h
      push_cast at hc
      simpa only [pow_two] using hc
    refine (ZMod.exists_sq_eq_neg_two_iff (p := q) hq2).mp ⟨(b : ZMod q) / (a : ZMod q), ?_⟩
    rw [← pow_two, div_pow, eq_comm, div_eq_iff (pow_ne_zero _ ha0)]
    linear_combination hsumZ

/-! ## 6. Prime support of a squarefree bad core (`PrimeSupportObstruction`) -/

theorem support_of_bad {d : ℕ} (hsf : Squarefree d) (hbad : Bad d) :
    ∀ p : ℕ, p.Prime → p ∣ d → p % 8 = 1 ∨ p % 8 = 3 := by
  obtain ⟨a, b, _haodd, _hbodd, _hcop, hd⟩ := seed_of_bad hsf hbad
  intro p hp hpd
  have hp2 : p ≠ 2 := by
    rintro rfl
    have h2 : d % 2 = 0 := Nat.mod_eq_zero_of_dvd hpd
    have h3 : d % 8 = 3 := hbad.1
    omega
  refine prime_support_of_seed (a := a) (b := b) hp hp2 ?_ ?_
  · rw [hd] at hpd
    exact hpd
  · intro hsq
    have hpd2 : p * p ∣ d := by
      rw [hd, ← pow_two]
      exact hsq
    have hunit : IsUnit p := hsf p hpd2
    exact hp.ne_one (Nat.isUnit_iff.mp hunit)

/-- The native interface form, with the squarefree hypothesis made explicit. -/
theorem primeSupportObstruction_of_squarefree {d p : ℕ} (hsf : Squarefree d) (hbad : Bad d)
    (hp : p.Prime) (hpd : p ∣ d) : p % 8 = 1 ∨ p % 8 = 3 :=
  support_of_bad hsf hbad p hp hpd

/-! ## 7. Audit consequences -/

/-- A squarefree bad core has no prime factor `5` or `7` mod 8. -/
theorem no_prime_factor_five_seven {d : ℕ} (hsf : Squarefree d) (hbad : Bad d) :
    ¬ ∃ q : ℕ, q.Prime ∧ q ∣ d ∧ (q % 8 = 5 ∨ q % 8 = 7) := by
  rintro ⟨q, hq, hqd, hq8⟩
  have h := support_of_bad hsf hbad q hq hqd
  omega

/-- `35` is not of the shape `2a^2 + b^2`: `5 | 35` and `5^2 ∤ 35`. -/
theorem no_seed_35 : ¬ ∃ a b : ℕ, 35 = 2 * a ^ 2 + b ^ 2 := by
  rintro ⟨a, b, hd⟩
  have hdiv : 5 ∣ 2 * a ^ 2 + b ^ 2 := by rw [← hd]; norm_num
  have hsq : ¬ 5 ^ 2 ∣ 2 * a ^ 2 + b ^ 2 := by rw [← hd]; norm_num
  have h := prime_support_of_seed (q := 5) (by norm_num) (by norm_num) hdiv hsq
  norm_num at h

/-- `35 = 1^2 + 3^2 + 5^2` has three distinct odd squares, so it is not bad. -/
theorem representable_35 : Representable 35 := ⟨0, 1, 2, by decide, by decide, by norm_num⟩

theorem not_bad_35 : ¬ Bad 35 := fun h => h.2 representable_35

#print axioms A343099.SeedAudit.odd_of_three_squares
#print axioms A343099.SeedAudit.representable_of_three_distinct_odd
#print axioms A343099.SeedAudit.coprime_of_seed
#print axioms A343099.SeedAudit.seed_of_bad
#print axioms A343099.SeedAudit.prime_support_of_seed
#print axioms A343099.SeedAudit.support_of_bad
#print axioms A343099.SeedAudit.no_prime_factor_five_seven
#print axioms A343099.SeedAudit.no_seed_35
#print axioms A343099.SeedAudit.not_bad_35

/-! ## 8. Guards the norm-p lift needs: nonzero roots and unit seeds -/

/-- If `p ∣ d` then `-d` has no nonzero square root in `ZMod p`.  Contrapositive: a nonzero
root `r^2 = -d` (the split hypothesis of PT2) forces `p ∤ d`. -/
theorem not_isSquare_neg_of_dvd {p d : ℕ} (hp : p.Prime) (hpd : p ∣ d) :
    ¬ ∃ r : ZMod p, r ≠ 0 ∧ r * r = -(d : ZMod p) := by
  have : Fact p.Prime := ⟨hp⟩
  rintro ⟨r, hr0, hr2⟩
  have hd0 : (d : ZMod p) = 0 := (ZMod.natCast_eq_zero_iff d p).mpr hpd
  rw [hd0, neg_zero] at hr2
  exact hr0 (mul_self_eq_zero.mp hr2)

/-- Nonzero-root guard: `r ≢ 0` with `r^2 ≡ -d (mod p)` implies `p ∤ d`. -/
theorem not_dvd_of_nonzero_root {p d : ℕ} (hp : p.Prime)
    (r : ZMod p) (hr0 : r ≠ 0) (hr : r * r = -(d : ZMod p)) : ¬ p ∣ d :=
  fun hpd => not_isSquare_neg_of_dvd hp hpd ⟨r, hr0, hr⟩

/-- A seed at a prime divisor of `d` has `p ∤ a` (`a` is a unit mod `p`, as PT1/PT2 use). -/
theorem seed_unit_of_dvd {d a b p : ℕ} (hcop : a.Coprime b) (hd : d = 2 * a ^ 2 + b ^ 2)
    (hp : p.Prime) (hpd : p ∣ d) : ¬ p ∣ a := by
  intro hpa
  have : Fact p.Prime := ⟨hp⟩
  have ha0 : (a : ZMod p) = 0 := (ZMod.natCast_eq_zero_iff a p).mpr hpa
  have hsumZ : 2 * (a : ZMod p) ^ 2 + (b : ZMod p) ^ 2 = 0 := by
    have hc : ((2 * a ^ 2 + b ^ 2 : ℕ) : ZMod p) = 0 := by
      rw [← hd]
      exact (ZMod.natCast_eq_zero_iff d p).mpr hpd
    push_cast at hc
    exact hc
  have hb0 : (b : ZMod p) = 0 := by
    rw [ha0] at hsumZ
    simpa using hsumZ
  have hpb : p ∣ b := (ZMod.natCast_eq_zero_iff b p).mp hb0
  have hg : Nat.gcd a b = 1 := hcop
  exact absurd (Nat.dvd_gcd hpa hpb) (by rw [hg]; exact hp.not_dvd_one)

/-- The complete input the transport route takes from PT1. -/
theorem route_inputs {d : ℕ} (hsf : Squarefree d) (hbad : Bad d) :
    ∃ a b : ℕ, a % 2 = 1 ∧ b % 2 = 1 ∧ a.Coprime b ∧ d = 2 * a ^ 2 + b ^ 2 ∧
      (∀ p : ℕ, p.Prime → p ∣ d → (p % 8 = 1 ∨ p % 8 = 3) ∧ ¬ p ∣ a) := by
  obtain ⟨a, b, haodd, hbodd, hcop, hd⟩ := seed_of_bad hsf hbad
  refine ⟨a, b, haodd, hbodd, hcop, hd, ?_⟩
  intro p hp hpd
  exact ⟨support_of_bad hsf hbad p hp hpd, seed_unit_of_dvd hcop hd hp hpd⟩

#print axioms A343099.SeedAudit.not_isSquare_neg_of_dvd
#print axioms A343099.SeedAudit.not_dvd_of_nonzero_root
#print axioms A343099.SeedAudit.seed_unit_of_dvd
/-- PT1 without the squarefree hypothesis: a bad `n` already has the repeated-coordinate
shape `n = 2a^2 + b^2` with `a`, `b` odd.  Coprimality is *not* available here; that is
exactly what squarefreeness adds (see `seed_of_bad`). -/
theorem seed_of_bad' {n : ℕ} (hbad : Bad n) :
    ∃ a b : ℕ, a % 2 = 1 ∧ b % 2 = 1 ∧ n = 2 * a ^ 2 + b ^ 2 := by
  have hlast : ¬ ∃ a b : ℕ, n = 4 ^ a * (8 * b + 7) := by
    rintro ⟨a, b, hd⟩
    subst hd
    rcases a with _ | a
    · have h3 : (8 * b + 7) % 8 = 3 := by simpa using hbad.1
      omega
    · have h4 : 4 ∣ 4 ^ (a + 1) * (8 * b + 7) :=
        dvd_mul_of_dvd_left (dvd_pow_self 4 (Nat.succ_ne_zero a)) _
      have h0 : (4 ^ (a + 1) * (8 * b + 7)) % 4 = 0 := Nat.mod_eq_zero_of_dvd h4
      have h8 : (4 ^ (a + 1) * (8 * b + 7)) % 8 = 3 := hbad.1
      omega
  obtain ⟨x, y, z, hsum⟩ := (ThreeSquares.sum_three_squares_nat_iff n).2 hlast
  obtain ⟨hx, hy, hz⟩ := odd_of_three_squares hbad.1 hsum
  have hsome : x = y ∨ x = z ∨ y = z := by
    by_contra hall
    push Not at hall
    exact hbad.2 (representable_of_three_distinct_odd hx hy hz hall.1 hall.2.1 hall.2.2 hsum)
  rcases hsome with hxy | hxz | hyz
  · exact ⟨x, z, hx, hz, by rw [← hsum, hxy]; ring⟩
  · exact ⟨x, y, hx, hy, by rw [← hsum, hxz]; ring⟩
  · exact ⟨y, x, hy, hx, by rw [← hsum, hyz]; ring⟩

#print axioms A343099.SeedAudit.seed_of_bad'

end A343099.SeedAudit

/-
# `RootCRT`: the CRT / local-root-count layer for the A343099 root density

This is a reconstruction on the native definitions, not an archived replay.
The supplied `odskills` URLs returned HTTP 404, so no literal archived proof
text is asserted here. The merged repository carries the native definitions in
`erdos-code/docs/research/2026-11-29-a343099-completion/odproof-handoff/candidate/RootDensity.lean`,
and that layer stops at the *additive* decomposition

  `roots_card_eq : (roots d X).card = ∑ g ≤ X, ∑ m ≤ X/g², (residues d m).card`

with only three local facts about `residues` (`ramified_residues`, `no_root_at_two`,
`no_root_at_ramified_square`). The requested identity
`((roots d X).card : ℤ) = partialCoeff (chi d) X` additionally needs local
multiplicativity, prime-power lifting, and comparison with the Jacobi divisor
coefficients. This file supplies the CRT/ramified component, not that identity.

This file supplies exactly the missing multiplicative layer, on the native definitions
(`roots`, `residues` are not redefined; `poly` below is definitionally the private `polynomial` of
`RootDensity.lean`, witnessed by the `rfl` theorems `residues_def` and `roots_def`):

* `residues_card_mul` : `(residues d (m*n)).card = (residues d m).card * (residues d n).card`
  for coprime `m`, `n` — the `RootCRT` step;
* `residues_card_prod_primeFactors` : for squarefree `m` the count is the product of the local
  counts at the primes of `m`;
* `residues_eq_empty_of_two_dvd`, `residues_eq_empty_of_ramified_sq`,
  `residues_ramified_prime_pow`, `residues_card_primeFactors_dvd` : the `LocalRootCounts` step.
-/
import RootDensity
import Mathlib.Data.Nat.ChineseRemainder
import Mathlib.Data.Nat.Factorization.Basic

namespace A343099.RootDensity

open scoped BigOperators

/-! ### The quadratic, publicly -/

/-- `poly d r = r ^ 2 + r + (d + 1) / 4`.  Definitionally the private `polynomial` of
`RootDensity.lean`; the two proofs below are `rfl`, which is what licenses every later
statement about the native `residues`. -/
def poly (d r : ℕ) : ℕ := r ^ 2 + r + (d + 1) / 4

theorem residues_def (d m : ℕ) :
    residues d m = (Finset.range m).filter (fun r => m ∣ poly d r) := rfl

theorem roots_def (d X : ℕ) :
    roots d X = ((Finset.Icc 1 X) ×ˢ (Finset.Icc 1 X ×ˢ Finset.range X)).filter
      (fun t => t.1 ^ 2 * t.2.1 ≤ X ∧ t.2.2 < t.2.1 ∧ t.2.1 ∣ poly d t.2.2) := rfl

theorem mem_residues {d m r : ℕ} : r ∈ residues d m ↔ r < m ∧ m ∣ poly d r := by
  rw [residues_def, Finset.mem_filter, Finset.mem_range]

theorem residues_one (d : ℕ) : residues d 1 = {0} := by
  rw [residues_def]
  simp [poly]

theorem residues_zero (d : ℕ) : residues d 0 = ∅ := by
  rw [residues_def]
  simp

/-! ### Congruence invariance of the quadratic

`poly d ·` is an integer polynomial, so its divisibility by `m` only depends on the argument
modulo `m`.  This is the only arithmetic input to the CRT bijection. -/

theorem poly_modEq (d m r : ℕ) : poly d (r % m) ≡ poly d r [MOD m] := by
  unfold poly
  exact Nat.ModEq.add
    (Nat.ModEq.add (Nat.ModEq.pow 2 (Nat.mod_modEq r m)) (Nat.mod_modEq r m))
    (Nat.ModEq.refl ((d + 1) / 4))

theorem dvd_poly_iff_dvd_poly_mod {d m r : ℕ} :
    m ∣ poly d (r % m) ↔ m ∣ poly d r :=
  (poly_modEq d m r).dvd_iff dvd_rfl

/-- `4 * poly d r = (2r+1)² + d` when `d % 8 = 3`; this is the identity behind every local count
(`ramified_residues`, `no_root_at_ramified_square`). -/
theorem four_mul_poly {d r : ℕ} (hd : d % 8 = 3) : 4 * poly d r = (2 * r + 1) ^ 2 + d := by
  have h4 : 4 * ((d + 1) / 4) = d + 1 := by omega
  unfold poly
  nlinarith only [h4]

/-! ### The CRT bijection on residues -/

/-- Chinese-remainder witness: a representative `k < m * n` of the pair of residues
`(a mod m, b mod n)`.  (The orientation of `Nat.chineseRemainder` is fixed once here: for
`hcop : m.Coprime n` it returns `k ≡ b [MOD n]` first and `k ≡ a [MOD m]` second.) -/
theorem exists_crt_witness {m n : ℕ} (hcop : Nat.Coprime m n) (a b : ℕ) (hm : m ≠ 0)
    (hn : n ≠ 0) : ∃ k, k < m * n ∧ k ≡ a [MOD m] ∧ k ≡ b [MOD n] := by
  have hlt := Nat.chineseRemainder_lt_mul hcop.symm b a hn hm
  rw [Nat.mul_comm] at hlt
  exact ⟨Nat.chineseRemainder hcop.symm b a, hlt,
    (Nat.chineseRemainder hcop.symm b a).2.2, (Nat.chineseRemainder hcop.symm b a).2.1⟩

/-- **The `RootCRT` step.**  The number of roots of `X² + X + (d+1)/4` modulo a product of
coprime moduli is the product of the numbers of roots modulo the factors. -/
theorem residues_card_mul {d m n : ℕ} (hcop : Nat.Coprime m n) (hm : 0 < m) (hn : 0 < n) :
    (residues d (m * n)).card = (residues d m).card * (residues d n).card := by
  classical
  have key : (residues d (m * n)).card = ((residues d m) ×ˢ (residues d n)).card := by
    refine Finset.card_bij (fun r _ => (r % m, r % n)) ?_ ?_ ?_
    · -- a root mod `m*n` reduces to a pair of roots
      rintro r hr
      obtain ⟨-, hdiv⟩ := mem_residues.mp hr
      rw [Finset.mem_product, mem_residues, mem_residues]
      exact ⟨⟨Nat.mod_lt r hm, dvd_poly_iff_dvd_poly_mod.mpr ((dvd_mul_right m n).trans hdiv)⟩,
        ⟨Nat.mod_lt r hn, dvd_poly_iff_dvd_poly_mod.mpr ((dvd_mul_left n m).trans hdiv)⟩⟩
    · -- reduction is injective below `m * n`
      rintro r hr r' hr' heq
      have h1 : r ≡ r' [MOD m] := congrArg Prod.fst heq
      have h2 : r ≡ r' [MOD n] := congrArg Prod.snd heq
      exact Nat.ModEq.eq_of_lt_of_lt
        ((Nat.modEq_and_modEq_iff_modEq_mul hcop).mp ⟨h1, h2⟩)
        (mem_residues.mp hr).1 (mem_residues.mp hr').1
    · -- and it is surjective by the Chinese remainder theorem
      rintro ⟨a, b⟩ hmem
      rw [Finset.mem_product] at hmem
      obtain ⟨ha, hb⟩ := hmem
      obtain ⟨ha1, ha2⟩ := mem_residues.mp ha
      obtain ⟨hb1, hb2⟩ := mem_residues.mp hb
      obtain ⟨k, hklt, hka, hkb⟩ := exists_crt_witness hcop a b hm.ne' hn.ne'
      have hkm : k % m = a := by rw [hka, Nat.mod_eq_of_lt ha1]
      have hkn : k % n = b := by rw [hkb, Nat.mod_eq_of_lt hb1]
      refine ⟨k, mem_residues.mpr ⟨hklt, hcop.mul_dvd_of_dvd_of_dvd ?_ ?_⟩, ?_⟩
      · exact dvd_poly_iff_dvd_poly_mod.mp (hkm ▸ ha2)
      · exact dvd_poly_iff_dvd_poly_mod.mp (hkn ▸ hb2)
      · show (k % m, k % n) = (a, b)
        rw [hkm, hkn]
  rw [key, Finset.card_product]

/-! ### Local root counts -/

/-- No modulus divisible by `2` has a root when `d % 8 = 3` (the quadratic always takes odd
values).  This spreads the native `no_root_at_two` to arbitrary moduli. -/
theorem residues_eq_empty_of_two_dvd {d m : ℕ} (hd : d % 8 = 3) (h2 : 2 ∣ m) :
    residues d m = ∅ := by
  refine Finset.not_nonempty_iff_eq_empty.mp ?_
  rintro ⟨r, hr⟩
  exact no_root_at_two hd r (h2.trans (mem_residues.mp hr).2)

/-- A ramified prime square kills every root: the native `no_root_at_ramified_square` spread to
arbitrary moduli. -/
theorem residues_eq_empty_of_ramified_sq {d p m : ℕ} (hsf : Squarefree d) (hd : d % 8 = 3)
    (hp : p.Prime) (hpd : p ∣ d) (hp2 : p ^ 2 ∣ m) : residues d m = ∅ := by
  refine Finset.not_nonempty_iff_eq_empty.mp ?_
  rintro ⟨r, hr⟩
  exact no_root_at_ramified_square hsf hd hp hpd r (hp2.trans (mem_residues.mp hr).2)

/-- **Local count at a ramified prime.**  For `p ∣ d` the congruence has exactly one root mod `p`
(namely `(p-1)/2`) and none mod `p^k` for `k ≥ 2`. -/
theorem residues_ramified_prime_pow {d p k : ℕ} (hsf : Squarefree d) (hd : d % 8 = 3)
    (hp : p.Prime) (hpd : p ∣ d) (hk : 0 < k) :
    residues d (p ^ k) = if k = 1 then {(p - 1) / 2} else ∅ := by
  rcases hp.eq_two_or_odd with h2 | hodd
  · -- `p = 2` is impossible because `d % 8 = 3` is odd and `2 ∣ d`
    exact absurd (h2 ▸ hpd : 2 ∣ d) (by omega)
  · split
    · rename_i hk1
      rw [hk1, pow_one]
      exact ramified_residues hd hp hodd hpd
    · rename_i hk1
      have h2k : 2 ≤ k := by
        rcases Nat.eq_or_lt_of_le (Nat.one_le_iff_ne_zero.mpr hk.ne') with h1 | h1
        · exact absurd h1.symm hk1
        · omega
      exact residues_eq_empty_of_ramified_sq hsf hd hp hpd
        (pow_dvd_pow_of_dvd (dvd_refl p) 2 |>.trans (pow_dvd_pow p h2k))

/-! ### Multiplicativity along a set of primes -/

/-- The count over a product of pairwise distinct primes is the product of the local counts. -/
theorem residues_card_prod_primes {d : ℕ} {s : Finset ℕ} (hprime : ∀ p ∈ s, p.Prime) :
    (residues d (∏ p ∈ s, p)).card = ∏ p ∈ s, (residues d p).card := by
  classical
  induction s using Finset.induction_on with
  | empty => simp [residues_one]
  | insert a t ha ih =>
    have ha' : a.Prime := hprime a (Finset.mem_insert_self a t)
    have ht : ∀ p ∈ t, p.Prime := fun p hp => hprime p (Finset.mem_insert_of_mem hp)
    have hcop : Nat.Coprime a (∏ p ∈ t, p) := by
      refine Nat.Coprime.prod_right (fun p hp => ?_)
      rw [Nat.coprime_primes ha' (ht p hp)]
      exact fun h => ha (h ▸ hp)
    have hpos : 0 < ∏ p ∈ t, p := Finset.prod_pos (fun p hp => (ht p hp).pos)
    rw [Finset.prod_insert ha, Finset.prod_insert ha,
      residues_card_mul hcop ha'.pos hpos, ih ht]

/-- **Local counts multiply: squarefree version.**  For squarefree `m` the number of roots mod `m`
is the product of the local counts at the primes of `m`. -/
theorem residues_card_prod_primeFactors {d m : ℕ} (hsf : Squarefree m) :
    (residues d m).card = ∏ p ∈ m.primeFactors, (residues d p).card := by
  classical
  have h := residues_card_prod_primes (d := d) (s := m.primeFactors)
    (fun p hp => Nat.prime_of_mem_primeFactors hp)
  rwa [Nat.prod_primeFactors_of_squarefree hsf] at h

/-- **Local counts multiply: the ramified case.**  If every prime of the squarefree odd `m`
divides `d`, every local count is `1`, so the number of roots mod `m` is `1`. -/
theorem residues_card_primeFactors_dvd {d m : ℕ} (hd : d % 8 = 3)
    (hmsf : Squarefree m) (hodd : ¬ 2 ∣ m) (hmd : m ∣ d) : (residues d m).card = 1 := by
  classical
  rw [residues_card_prod_primeFactors hmsf]
  have hone : ∀ p ∈ m.primeFactors, (residues d p).card = 1 := by
    intro p hp
    have hpP : p.Prime := Nat.prime_of_mem_primeFactors hp
    have hpm : p ∣ m := Nat.dvd_of_mem_primeFactors hp
    have hpd : p ∣ d := hpm.trans hmd
    have hodd' : p % 2 = 1 := by
      rcases hpP.eq_two_or_odd with h2 | h
      · exact absurd (h2 ▸ hpm : 2 ∣ m) hodd
      · exact h
    rw [ramified_residues hd hpP hodd' hpd, Finset.card_singleton]
  rw [Finset.prod_congr rfl hone, Finset.prod_const_one]

#print axioms residues_card_mul
#print axioms residues_card_prod_primeFactors
#print axioms residues_card_primeFactors_dvd
#print axioms residues_ramified_prime_pow
#print axioms residues_eq_empty_of_two_dvd
#print axioms residues_eq_empty_of_ramified_sq

end A343099.RootDensity

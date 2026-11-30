/-
A343099 · swarm smx2js8ff · member m8 · direction d4 (attack card 5,
ATK-GAUSS-EMBEDDING-01 "boundary and seed mechanisms").

Bounded control result: the bad-indexed quaternion transport chain
(PrimeTransportSeed -> PT2 -> PT4 -> QuaternionTarget.transport_at_root,
banked at verification/transport/) cannot be de-restricted from bad inputs
to general squarefree inputs.

Concretely, at d = 59, q = 3, r = 1:

* 59 % 8 = 3 and 59 is squarefree;
* q = 3 is an odd prime, r = 1 is a nonzero root of -59 modulo 3
  (3 | 1 ^ 2 + 59);
* the full conclusion of the seed lemma (a, b odd, coprime,
  d = 2 a ^ 2 + b ^ 2) holds with a = 5, b = 3;
* but the conclusion of transport_at_root
  (exists t k : Int, k != 0 and t ^ 2 + k ^ 2 * d = 4 * q ^ 2) is false.

So every hypothesis of transport_at_root except Bad d is satisfied at 59,
while its conclusion fails there: Bad enters essentially (through
repeated_seed and through not_distinct_of_bad/transport_bad'), and the chain
is a bad-indexed obstruction, not a source of representation lower bounds at
general squarefree forms.

11 is bad and satisfies the same seed data, so the seed condition is
compatible with both badness and non-badness and carries no information about
the existence of a distinct-coordinate representation.

No sorry, no custom axiom, no native_decide; only A343099.Defs and
A343099.ThreeSquares are imported.
-/
import A343099.Defs
import A343099.ThreeSquares

namespace A343099.Card5

open A343099

/-! ## 1. The bad witness `11` and the seed data -/

/-- `11` is not a sum of three distinct positive odd squares: any three-square
representation of `11` has largest square at most `9`, so `c ≤ 1`, which
contradicts `a < b < c`. -/
theorem not_representable_eleven : ¬ Representable 11 := by
  rintro ⟨a, b, c, hab, hbc, hsum⟩
  have hc : 2 ≤ c := by omega
  have h5 : 5 ≤ 2 * c + 1 := by omega
  have hsq : 25 ≤ (2 * c + 1) ^ 2 := by nlinarith
  have ha1 : 1 ≤ (2 * a + 1) ^ 2 := by nlinarith
  have hb1 : 1 ≤ (2 * b + 1) ^ 2 := by nlinarith
  nlinarith

/-- `A343099.Bad 11`. -/
theorem bad_eleven : Bad 11 := ⟨by decide, not_representable_eleven⟩

/-- The exact conclusion shape of `A343099.PrimeTransport.repeated_seed` holds
at the bad `11`. -/
theorem seed_eleven :
    ∃ a b : ℕ, a % 2 = 1 ∧ b % 2 = 1 ∧ a.Coprime b ∧ 11 = 2 * a ^ 2 + b ^ 2 :=
  ⟨1, 3, by decide, by decide, by decide, by norm_num⟩

/-! ## 2. The non-bad witness `59` with the same seed data -/

/-- `59 = 1 ^ 2 + 3 ^ 2 + 7 ^ 2`, three distinct positive odd squares. -/
theorem representable_fiftynine : Representable 59 :=
  ⟨0, 1, 3, by decide, by decide, by norm_num⟩

/-- `A343099.Bad 59` is false. -/
theorem not_bad_fiftynine : ¬ Bad 59 := fun h => h.2 representable_fiftynine

/-- The same seed conclusion holds at `59`, with `a = 5`, `b = 3`. -/
theorem seed_fiftynine :
    ∃ a b : ℕ, a % 2 = 1 ∧ b % 2 = 1 ∧ a.Coprime b ∧ 59 = 2 * a ^ 2 + b ^ 2 :=
  ⟨5, 3, by decide, by decide, by decide, by norm_num⟩

/-! ## 3. The transport conclusion fails at `59`, `q = 3` -/

/-- The exact conclusion of `A343099.QuaternionTarget.transport_at_root` is
false at `d = 59`, `q = 3`. -/
theorem no_transport_fiftynine :
    ¬ ∃ t k : ℤ, k ≠ 0 ∧ t ^ 2 + k ^ 2 * (59 : ℤ) = 4 * (3 : ℤ) ^ 2 := by
  rintro ⟨t, k, hk, hrel⟩
  have hk1 : (1 : ℤ) ≤ k ^ 2 := by
    rcases lt_or_gt_of_ne hk with h | h
    · have h' : k ≤ -1 := by omega
      nlinarith
    · have h' : 1 ≤ k := by omega
      nlinarith
  have ht : t ^ 2 = 36 - 59 * k ^ 2 := by linarith
  nlinarith [sq_nonneg t]

/-! ## 4. The compiled obstruction -/

/-- **The transport chain cannot be de-restricted to general squarefree
forms.**  There is a squarefree `d ≡ 3 (mod 8)`, an odd prime `q` with a
nonzero root `r` of `-d` mod `q`, and a full seed decomposition
`d = 2 a ^ 2 + b ^ 2` with `a`, `b` odd and coprime — i.e. every hypothesis of
`A343099.QuaternionTarget.transport_at_root` other than `Bad d` — while the
transport conclusion `∃ t k, k ≠ 0 ∧ t ^ 2 + k ^ 2 * d = 4 * q ^ 2` fails. -/
theorem transport_data_does_not_imply_conclusion :
    ∃ d q r : ℕ,
      d % 8 = 3 ∧ Squarefree d ∧ Nat.Prime q ∧ q % 2 = 1 ∧
      ¬ q ∣ r ∧ q ∣ r ^ 2 + d ∧
      (∃ a b : ℕ, a % 2 = 1 ∧ b % 2 = 1 ∧ a.Coprime b ∧ d = 2 * a ^ 2 + b ^ 2) ∧
      ¬ ∃ t k : ℤ, k ≠ 0 ∧ t ^ 2 + k ^ 2 * (d : ℤ) = 4 * (q : ℤ) ^ 2 := by
  refine ⟨59, 3, 1, by decide, (by decide : Nat.Prime 59).squarefree, by decide,
    by decide, by decide, by norm_num, seed_fiftynine, no_transport_fiftynine⟩

/-- **The seed data does not distinguish bad from non-bad.**  The same
`a`, `b` parity/coprimality/seed conditions hold at the bad `11` and at the
non-bad `59`. -/
theorem seed_data_is_badness_blind :
    (∃ a b : ℕ, a % 2 = 1 ∧ b % 2 = 1 ∧ a.Coprime b ∧ 11 = 2 * a ^ 2 + b ^ 2) ∧
    (∃ a b : ℕ, a % 2 = 1 ∧ b % 2 = 1 ∧ a.Coprime b ∧ 59 = 2 * a ^ 2 + b ^ 2) ∧
    Bad 11 ∧ ¬ Bad 59 :=
  ⟨seed_eleven, seed_fiftynine, bad_eleven, not_bad_fiftynine⟩

#print axioms A343099.Card5.not_representable_eleven
#print axioms A343099.Card5.bad_eleven
#print axioms A343099.Card5.not_bad_fiftynine
#print axioms A343099.Card5.no_transport_fiftynine
#print axioms A343099.Card5.transport_data_does_not_imply_conclusion
#print axioms A343099.Card5.seed_data_is_badness_blind

end A343099.Card5

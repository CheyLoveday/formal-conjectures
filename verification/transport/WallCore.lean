/-
A343099 — the PT5 "wall equation" adapter (swarm smx23gemu, member m2, direction d1)

Context.  The hybrid structural route (ATK-02, `research/closure-routes.md`)
records one external arithmetic supplier: Shallit's
`primitive_norm_equation_of_bad_split`, which is reported to produce, at every
odd split prime `q` of `-d` (`d ≡ 3 (mod 8)` squarefree), integers `b, k, c`
with

    b ^ 2 + d * k ^ 2 = c * q ^ 2,      c ∈ {1, 2, 4},   k ≠ 0,   q ∤ k.

This file proves, unconditionally and with no external input, that this
dichotomy is *exactly* PT4's transport relation

    ∃ t k, k ≠ 0 ∧ t ^ 2 + k ^ 2 * d = 4 * q ^ 2,

which is the hypothesis that the already checked PT5 arithmetic
(`A343099.PT5.Transport`, see `PT5Arith.lean`) consumes.  Concretely:

* `c = 2` is impossible: modulo `4` the left side of `d k² + b²` is `0`, `1` or
  `3` (`d` is odd, so `d k² ≡ 0` or `3`; `b² ≡ 0` or `1`), whereas `2 q² ≡ 2`
  for odd `q` (`c_ne_two`).
* `c = 1` doubles (`t = 2b`, `k' = 2k`): `d (2k)² + (2b)² = 4q²`.
* `c = 4` is already the transport relation (`t = b`, `k' = k`).

Hence `WallRel d ↔ TransportRel d` for `d ≡ 3 (mod 8)` (`wallRel_iff_transportRel`):
the reported wall equation is neither stronger nor weaker than PT4's output, so
the whole remaining content of the hybrid route is the *source theorem itself*
(and its proof).  Nothing here assumes, restates or replaces that theorem: the
wall relation enters only as an explicit hypothesis.

The `q ∤ k` side condition of the source is genuinely unused
(`wallRel_of_wall`), so a source statement that omits it suffices.

Adverse control: `¬ WallRel 59` (`wallRel_false_fiftynine`).  `59` is
squarefree and `≡ 3 (mod 8)` but not bad, `q = 3` splits `-59` (`1² + 59 = 60`),
and `59 k² + b² = c · 9` has no solution with `k ≠ 0`, `c ≤ 4`; the hypothesis
fails exactly where the PT5 boundary conclusion fails (`[3, ±1, 5]` are strictly
interior reduced forms of discriminant `-59`).
-/
import Mathlib

namespace A343099.WallEq

/-! ## 1. The wall equation, in the shape the source reports it -/

/-- **Per-prime wall equation with the full source side conditions.**
`b² + d k² = c q²` for some `c ∈ {1,2,4}`, with `k ≠ 0` and `q ∤ k`. -/
def WallAt (d q : ℕ) : Prop :=
  ∃ b k c : ℕ, k ≠ 0 ∧ ¬ q ∣ k ∧ (c = 1 ∨ c = 2 ∨ c = 4) ∧
    d * k ^ 2 + b ^ 2 = c * q ^ 2

/-- The same without the source's `q ∤ k` side condition. -/
def WallRelAt (d q : ℕ) : Prop :=
  ∃ b k c : ℕ, k ≠ 0 ∧ (c = 1 ∨ c = 2 ∨ c = 4) ∧
    d * k ^ 2 + b ^ 2 = c * q ^ 2

/-- `Wall d`: the wall equation at every odd prime `q` that splits `-d`.
This is the exact hypothesis list of PT5's `Transport d`, so the two interfaces
line up without any translation of premises. -/
def Wall (d : ℕ) : Prop :=
  ∀ (q r : ℕ), q.Prime → q % 2 = 1 → ¬ q ∣ r → q ∣ r ^ 2 + d → WallAt d q

/-- `Wall d` without the `q ∤ k` side condition. -/
def WallRel (d : ℕ) : Prop :=
  ∀ (q r : ℕ), q.Prime → q % 2 = 1 → ¬ q ∣ r → q ∣ r ^ 2 + d → WallRelAt d q

/-- Byte copy of `A343099.PT5.Transport` (PT4's transport relation).  Kept here
so that the arithmetic below is independent of the PT5 file, and identified with
it definitionally in `WallPT5.lean`. -/
def TransportRel (d : ℕ) : Prop :=
  ∀ (q r : ℕ), q.Prime → q % 2 = 1 → ¬ q ∣ r → q ∣ r ^ 2 + d →
    ∃ t k : ℕ, k ≠ 0 ∧ t ^ 2 + k ^ 2 * d = 4 * q ^ 2

lemma wallRel_of_wall {d : ℕ} (H : Wall d) : WallRel d := by
  intro q r hq hqo hqr hroot
  obtain ⟨b, k, c, hk, _hnk, hc, hrel⟩ := H q r hq hqo hqr hroot
  exact ⟨b, k, c, hk, hc, hrel⟩

/-! ## 2. `c = 2` is impossible when `d ≡ 3 (mod 8)` -/

/-- Squares modulo `4` are `0` or `1`. -/
lemma sq_mod_four (k : ℕ) : k ^ 2 % 4 = 0 ∨ k ^ 2 % 4 = 1 := by
  have h : k ^ 2 % 4 = (k % 4) ^ 2 % 4 := by rw [Nat.pow_mod]
  rw [h]
  have hlt : k % 4 = 0 ∨ k % 4 = 1 ∨ k % 4 = 2 ∨ k % 4 = 3 := by omega
  rcases hlt with h | h | h | h <;> rw [h] <;> norm_num

/-- For odd `q`, `2 q² ≡ 2 (mod 4)`. -/
lemma two_mul_sq_mod_four {q : ℕ} (hq : q % 2 = 1) : (2 * q ^ 2) % 4 = 2 := by
  have h2 : q ^ 2 % 2 = 1 := by
    have hsq : q ^ 2 = q * q := by ring
    rw [hsq, Nat.mul_mod, hq]
  rcases sq_mod_four q with h | h
  · omega
  · rw [Nat.mul_mod, h]

/-- **Residue obstruction.**  For odd `d` (`d % 8 = 3` suffices) and odd `q`
there is no solution of `d k² + b² = 2 q²`. -/
theorem c_ne_two {d q b k : ℕ} (hd8 : d % 8 = 3) (hq : q % 2 = 1)
    (h : d * k ^ 2 + b ^ 2 = 2 * q ^ 2) : False := by
  have hd4 : d % 4 = 3 := by omega
  have hq2 : (2 * q ^ 2) % 4 = 2 := two_mul_sq_mod_four hq
  have hmod : (d * k ^ 2 + b ^ 2) % 4 = 2 := by rw [h, hq2]
  rw [Nat.add_mod, Nat.mul_mod, hd4] at hmod
  rcases sq_mod_four k with hk | hk <;> rcases sq_mod_four b with hb | hb <;>
    rw [hk, hb] at hmod <;> omega

/-! ## 3. The wall equation implies the transport relation -/

/-- **PT4 from the wall equation.**  `WallRelAt` at a split prime, together with
`d ≡ 3 (mod 8)` and `q` odd, produces witnesses `t, k` for `t² + k² d = 4q²`.
The three cases are `c = 1` (double), `c = 2` (impossible) and `c = 4` (no-op). -/
lemma transport_witnesses_of_wallRelAt {d q : ℕ} (hd8 : d % 8 = 3) (hq : q % 2 = 1)
    (h : WallRelAt d q) :
    ∃ t k : ℕ, k ≠ 0 ∧ t ^ 2 + k ^ 2 * d = 4 * q ^ 2 := by
  obtain ⟨b, k, c, hk, hc, hrel⟩ := h
  rcases hc with rfl | rfl | rfl
  · -- `c = 1`: replace `(k, b)` by `(2k, 2b)`.
    refine ⟨2 * b, 2 * k, by omega, ?_⟩
    nlinarith [hrel]
  · -- `c = 2`: impossible.
    exact absurd hrel (fun hh => c_ne_two hd8 hq hh)
  · -- `c = 4`: already the transport relation.
    exact ⟨b, k, hk, by nlinarith [hrel]⟩

/-- The transport relation holds at every odd split prime. -/
theorem transportRel_of_wallRel {d : ℕ} (hd8 : d % 8 = 3) (H : WallRel d) :
    TransportRel d := by
  intro q r hq hqo hqr hroot
  exact transport_witnesses_of_wallRelAt hd8 hqo (H q r hq hqo hqr hroot)

/-- The full source form (with `q ∤ k`) also gives the transport relation. -/
theorem transportRel_of_wall {d : ℕ} (hd8 : d % 8 = 3) (H : Wall d) : TransportRel d :=
  transportRel_of_wallRel hd8 (wallRel_of_wall H)

/-! ## 4. The adapter loses nothing: the converse -/

/-- Conversely, the transport relation is the `c = 4` instance of the wall
equation.  So the reported trichotomy carries exactly the same arithmetic
content as PT4's conclusion. -/
theorem wallRel_of_transportRel {d : ℕ} (H : TransportRel d) : WallRel d := by
  intro q r hq hqo hqr hroot
  obtain ⟨t, k, hk, hrel⟩ := H q r hq hqo hqr hroot
  exact ⟨t, k, 4, hk, Or.inr (Or.inr rfl), by nlinarith [hrel]⟩

/-- **Exact equivalence.**  For `d ≡ 3 (mod 8)`, the source's `c ∈ {1,2,4}`
trichotomy is *equivalent* to PT4's transport relation: the residue case `c = 2`
is empty and `c = 1` rescales to `c = 4`. -/
theorem wallRel_iff_transportRel {d : ℕ} (hd8 : d % 8 = 3) :
    WallRel d ↔ TransportRel d :=
  ⟨transportRel_of_wallRel hd8, wallRel_of_transportRel⟩

/-! ## 5. Adverse controls: the hypothesis is falsifiable exactly off the bad set -/

/-- `59 k² + b² = c · 9` has no solution with `k ≠ 0` and `c ∈ {1,2,4}`. -/
theorem wallRelAt_false_fiftynine : ¬ WallRelAt 59 3 := by
  rintro ⟨b, k, c, hk, hc, h⟩
  have hk1 : 1 ≤ k := Nat.pos_of_ne_zero hk
  have hk2 : 59 ≤ 59 * k ^ 2 := by nlinarith
  rcases hc with rfl | rfl | rfl <;> nlinarith

/-- `59` is squarefree and `≡ 3 (mod 8)`, `q = 3` splits `-59` (`1² + 59 = 60`),
and the wall equation fails there: the supplier's hypothesis is not vacuous. -/
theorem wallRel_false_fiftynine : ¬ WallRel 59 := by
  intro H
  exact wallRelAt_false_fiftynine
    (H 3 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num))

/-- Likewise for the source-side form with `q ∤ k` (the set of witnesses is
smaller, so the failure is inherited). -/
theorem wall_false_fiftynine : ¬ Wall 59 := fun H => wallRel_false_fiftynine (wallRel_of_wall H)

/-! ## 6. Axiom audit -/

#print axioms A343099.WallEq.wallRel_of_wall
#print axioms A343099.WallEq.sq_mod_four
#print axioms A343099.WallEq.two_mul_sq_mod_four
#print axioms A343099.WallEq.c_ne_two
#print axioms A343099.WallEq.transport_witnesses_of_wallRelAt
#print axioms A343099.WallEq.transportRel_of_wallRel
#print axioms A343099.WallEq.transportRel_of_wall
#print axioms A343099.WallEq.wallRel_of_transportRel
#print axioms A343099.WallEq.wallRel_iff_transportRel
#print axioms A343099.WallEq.wallRelAt_false_fiftynine
#print axioms A343099.WallEq.wallRel_false_fiftynine
#print axioms A343099.WallEq.wall_false_fiftynine

/-! ## 7. The sharp-interval form and the source's exact hypothesis shape -/

/-- The wall equation restricted to the sharp interval `3 q² ≤ d` (the only
instances PT5 uses; see `A343099.PT5.TransportSharp`). -/
def WallSharp (d : ℕ) : Prop :=
  ∀ (q r : ℕ), q.Prime → q % 2 = 1 → ¬ q ∣ r → q ∣ r ^ 2 + d → 3 * q ^ 2 ≤ d →
    WallAt d q

/-- Copy of `A343099.PT5.TransportSharp`. -/
def TransportSharpRel (d : ℕ) : Prop :=
  ∀ (q r : ℕ), q.Prime → q % 2 = 1 → ¬ q ∣ r → q ∣ r ^ 2 + d → 3 * q ^ 2 ≤ d →
    ∃ t k : ℕ, k ≠ 0 ∧ t ^ 2 + k ^ 2 * d = 4 * q ^ 2

theorem transportSharpRel_of_wallSharp {d : ℕ} (hd8 : d % 8 = 3) (H : WallSharp d) :
    TransportSharpRel d := by
  intro q r hq hqo hqr hroot h3
  obtain ⟨b, k, c, hk, _hnk, hc, hrel⟩ := H q r hq hqo hqr hroot h3
  exact transport_witnesses_of_wallRelAt hd8 hqo ⟨b, k, c, hk, hc, hrel⟩

/-! ### The `ℤ`-valued form of the source equation

The reported supplier states the relation in the integral (quaternion-coordinate)
language; these two lemmas transfer a `ℤ`-valued witness to the `ℕ`-valued
predicate above by taking absolute values, so the adapter applies to either
rendering of the source statement. -/

/-- The wall equation with integer witnesses. -/
def WallAtZ (d q : ℕ) : Prop :=
  ∃ b k : ℤ, k ≠ 0 ∧ ¬ (q : ℤ) ∣ k ∧ ∃ c : ℤ, (c = 1 ∨ c = 2 ∨ c = 4) ∧
    (d : ℤ) * k ^ 2 + b ^ 2 = c * (q : ℤ) ^ 2

/-- The same, `∀`-quantified over odd split primes. -/
def WallZ (d : ℕ) : Prop :=
  ∀ (q r : ℕ), q.Prime → q % 2 = 1 → ¬ q ∣ r → q ∣ r ^ 2 + d → WallAtZ d q

lemma natAbs_nat_mul_sq (c q : ℕ) : ((c : ℤ) * (q : ℤ) ^ 2).natAbs = c * q ^ 2 := by
  rw [Int.natAbs_mul, Int.natAbs_pow, Int.natAbs_natCast, Int.natAbs_natCast]

/-- Absolute values of a `ℤ`-valued wall witness give the `ℕ`-valued one. -/
lemma wallRelAt_of_wallAtZ {d q : ℕ} (h : WallAtZ d q) : WallRelAt d q := by
  obtain ⟨b, k, hk, _hnk, c, hc, hrel⟩ := h
  have hkabs : k.natAbs ≠ 0 := by
    intro h0
    exact hk (Int.natAbs_eq_zero.mp h0)
  have hL : (0 : ℤ) ≤ (d : ℤ) * k ^ 2 + b ^ 2 := by positivity
  have hn : ((d * k.natAbs ^ 2 + b.natAbs ^ 2 : ℕ) : ℤ) = (d : ℤ) * k ^ 2 + b ^ 2 := by
    push_cast
    rw [sq_abs b, sq_abs k]
  have hnat : d * k.natAbs ^ 2 + b.natAbs ^ 2 = ((d : ℤ) * k ^ 2 + b ^ 2).natAbs := by
    rw [← hn, Int.natAbs_natCast]
  refine ⟨b.natAbs, k.natAbs, c.natAbs, hkabs, ?_, ?_⟩
  · rcases hc with rfl | rfl | rfl
    · exact Or.inl rfl
    · exact Or.inr (Or.inl rfl)
    · exact Or.inr (Or.inr rfl)
  · rw [hnat, hrel]
    rcases hc with rfl | rfl | rfl
    · exact natAbs_nat_mul_sq 1 q
    · exact natAbs_nat_mul_sq 2 q
    · exact natAbs_nat_mul_sq 4 q

theorem wallRel_of_wallZ {d : ℕ} (H : WallZ d) : WallRel d := by
  intro q r hq hqo hqr hroot
  exact wallRelAt_of_wallAtZ (H q r hq hqo hqr hroot)

theorem transportRel_of_wallZ {d : ℕ} (hd8 : d % 8 = 3) (H : WallZ d) : TransportRel d :=
  transportRel_of_wallRel hd8 (wallRel_of_wallZ H)

#print axioms A343099.WallEq.transportSharpRel_of_wallSharp
#print axioms A343099.WallEq.wallRelAt_of_wallAtZ
#print axioms A343099.WallEq.wallRel_of_wallZ
#print axioms A343099.WallEq.transportRel_of_wallZ

end A343099.WallEq

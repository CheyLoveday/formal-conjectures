/-
A343099 — ATK-WALL-QUALIFY-01 / semantic controls
swarm `smx2js8ff`, member `m1`, direction `d1`.

## What this file is

It is the **complete semantic qualification of the wall domain**: it reduces
the local wall obligation `A343099.WallEq.WallZ d` (the interface consumed by
`PT5WallAdapter.WallEquation`) to *exactly one* named external theorem,

    A004432Neighbors.primitive_norm_equation_of_bad_split

of `lefttosolve2/open-math-agents`, path `proofs/oeis-a004432.lean`, pinned
revision `f819bc658afbbdf8af8329decacc6335d1f13c9d` (local byte copy of that
revision: `<repo>/.scratch/a343099-scope/a004432-main.lean`, theorem at
lines 6507–6514, provenance in `research/a343099/PROOF_MAP.md` §2).

The external theorem's hypothesis list, transcribed from that pin, is recorded
below as `ExternalWallSupplier`.  This file proves

    ExternalWallSupplier → d % 8 = 3 → ¬ Representable d → WallZ d

and nothing else is left open: every premise of the external theorem that the
local domain can supply (`0 < d`, `¬ 4 ∣ d`, `IsSumOfThreeSquares d`,
`¬ IsSumOfThreeDistinctNonzeroSquares d`, `p.Prime`, `2 < p`, the nonzero
`ZMod` root) is *derived*, and the conclusion is translated back
(`(k : ZMod q) ≠ 0 ↦ ¬ (q : ℤ) ∣ k`, `k ≠ 0`, `c ∈ {1,2,4}`).

External theorem, verbatim shape at the pin (variables renamed `p ↦ q`,
`n ↦ d` in the adapter):

    {p n : ℕ} (hn : 0 < n) (h4 : ¬ 4 ∣ n)
      (hsum : OMA.S_oeis_a004432.IsSumOfThreeSquares n)
      (hbad : ¬ OMA.S_oeis_a004432.IsSumOfThreeDistinctNonzeroSquares n)
      (hp : p.Prime) (ho : 2 < p) (t : ZMod p) (ht : t ≠ 0)
      (htn : t ^ 2 + (n : ZMod p) = 0) :
      ∃ k b : ℤ, (k : ZMod p) ≠ 0 ∧
        (k^2 * (n:ℤ) + b^2 = (p:ℤ)^2 ∨
         k^2 * (n:ℤ) + b^2 = 2*(p:ℤ)^2 ∨
         k^2 * (n:ℤ) + b^2 = 4*(p:ℤ)^2)

## What this file is *not*

It does **not** prove the external theorem, does not prove `WallZ d` for any
`d`, and says nothing about `LOneLower`, `OddIntervalSign`, Gauss counts or
quaternion transport.  `ExternalWallSupplier` is a `def` (a stated interface),
never an axiom; the only inhabitant is external and is not replayed here.
Nothing below is derived from it except under that hypothesis.

Source files this file depends on (all byte copies, SHA-256 in `CHECKSUMS.txt`):

* `Defs.lean`            ← `<repo>/A343099/Defs.lean` (native `Representable`, `Bad`)
* `LegendreThreeSquares.lean` ←
  `<repo>/erdos-code/docs/research/2026-11-29-a343099-completion/odproof-handoff/candidate/LegendreThreeSquares.lean`
* `WallCore.lean`        ← `<repo>/verification/transport/WallCore.lean`
  (the real `A343099.WallEq.WallZ`, not a lookalike)
-/
import Mathlib
import A343099.Defs
import LegendreThreeSquares
import WallCore

set_option autoImplicit false

namespace A343099.WallQualify

/-! ## 1. The pinned statement predicates

`statements/oeis-a004432.lean` at revision `f819bc65…`, namespace
`OMA.S_oeis_a004432`; the two definitions below are those two definitions, text
for text.  (The pinned statement file was fetched and read during this run; its
`main` is `by sorry` and is not used anywhere.) -/

namespace Src

/-- `OMA.S_oeis_a004432.IsSumOfThreeSquares`: zeros allowed, order irrelevant. -/
def IsSumOfThreeSquares (n : ℕ) : Prop := ∃ a b c : ℕ, n = a ^ 2 + b ^ 2 + c ^ 2

/-- `OMA.S_oeis_a004432.IsSumOfThreeDistinctNonzeroSquares`. -/
def IsSumOfThreeDistinctNonzeroSquares (n : ℕ) : Prop :=
  ∃ a b c : ℕ, 0 < a ∧ a < b ∧ b < c ∧ n = a ^ 2 + b ^ 2 + c ^ 2

theorem isSumOfThreeSquares_iff (n : ℕ) :
    IsSumOfThreeSquares n ↔ ∃ a b c : ℕ, n = a ^ 2 + b ^ 2 + c ^ 2 := Iff.rfl

theorem isSumOfThreeDistinctNonzeroSquares_iff (n : ℕ) :
    IsSumOfThreeDistinctNonzeroSquares n ↔
      ∃ a b c : ℕ, 0 < a ∧ a < b ∧ b < c ∧ n = a ^ 2 + b ^ 2 + c ^ 2 := Iff.rfl

end Src

/-! ## 2. The external supplier, as a stated interface -/

set_option linter.unusedVariables false in
/-- **The exact statement of the pinned external theorem**
`A004432Neighbors.primitive_norm_equation_of_bad_split`, closed under `∀`.

The two predicate occurrences are the pinned statement-module definitions
(`Src.*` above); the conclusion is the pin's disjunction with the pin's
`ℤ`-witnesses `k b`, its `(k : ZMod p) ≠ 0`, and `c ∈ {1,2,4}` spelled out as
the three alternatives. -/
def ExternalWallSupplier : Prop :=
  ∀ {p n : ℕ} (hn : 0 < n) (h4 : ¬ 4 ∣ n)
    (hsum : Src.IsSumOfThreeSquares n)
    (hbad : ¬ Src.IsSumOfThreeDistinctNonzeroSquares n)
    (hp : p.Prime) (ho : 2 < p) (t : ZMod p), t ≠ 0 →
    t ^ 2 + (n : ZMod p) = 0 →
    ∃ k b : ℤ, (k : ZMod p) ≠ 0 ∧
      (k ^ 2 * (n : ℤ) + b ^ 2 = (p : ℤ) ^ 2 ∨
       k ^ 2 * (n : ℤ) + b ^ 2 = 2 * (p : ℤ) ^ 2 ∨
       k ^ 2 * (n : ℤ) + b ^ 2 = 4 * (p : ℤ) ^ 2)

/-! ## 3. `d % 8 = 3` supplies the external arithmetic premises

`0 < d`, `¬ 4 ∣ d` and `IsSumOfThreeSquares d`.  The last is Legendre's
three-square theorem at the local supplier
`ThreeSquares.sum_three_squares_nat_iff`: a number `≡ 3 (mod 8)` is never of
the excluded shape `4 ^ a * (8 * b + 7)`. -/

lemma pos_of_mod_eight_three {d : ℕ} (h : d % 8 = 3) : 0 < d := by omega

lemma not_four_dvd_of_mod_eight_three {d : ℕ} (h : d % 8 = 3) : ¬ 4 ∣ d := by
  intro h4
  have h4' : d % 4 = 3 := by omega
  obtain ⟨k, rfl⟩ := h4
  omega

lemma not_four_pow_mul_seven {d : ℕ} (h : d % 8 = 3) :
    ¬ ∃ a b : ℕ, d = 4 ^ a * (8 * b + 7) := by
  rintro ⟨a, b, hd⟩
  rcases Nat.eq_zero_or_pos a with ha | ha
  · subst ha
    simp only [pow_zero, one_mul] at hd
    omega
  · have h4 : 4 ∣ d := by
      rw [hd]
      refine dvd_mul_of_dvd_left ?_ _
      obtain ⟨c, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : a ≠ 0)
      exact ⟨4 ^ c, by rw [pow_succ]; ring⟩
    exact not_four_dvd_of_mod_eight_three h h4

/-- **`hsum` is automatic on the native domain.**  This is where the local
independent Legendre proof enters; no external input is used. -/
theorem isSumOfThreeSquares_of_mod_eight_three {d : ℕ} (h : d % 8 = 3) :
    Src.IsSumOfThreeSquares d := by
  obtain ⟨x, y, z, hsum⟩ :=
    (ThreeSquares.sum_three_squares_nat_iff d).2 (not_four_pow_mul_seven h)
  exact ⟨x, y, z, hsum.symm⟩

/-! ## 4. `Representable` versus `IsSumOfThreeDistinctNonzeroSquares`

The native predicate uses three *odd* squares with increasing indices; the
external one uses three distinct nonzero natural squares.  On `n % 8 = 3` they
agree, and that is the only congruence class used by the target.

Outside that class they genuinely differ (`21 = 1 + 4 + 16` is a sum of three
distinct nonzero squares but `¬ Representable 21`), which is why `Bad` has to
carry `n % 8 = 3`. -/

/-- Odd squares are `1` mod `8`. -/
lemma sq_mod_eight_of_odd {a : ℕ} (h : a % 2 = 1) : a ^ 2 % 8 = 1 := by
  have h' : a ^ 2 % 8 = (a % 8) ^ 2 % 8 := by rw [Nat.pow_mod]
  rw [h']
  have h8 : a % 8 = 1 ∨ a % 8 = 3 ∨ a % 8 = 5 ∨ a % 8 = 7 := by omega
  rcases h8 with h8 | h8 | h8 | h8 <;> rw [h8] <;> norm_num

lemma odd_of_sq_mod_four {a : ℕ} (h : a ^ 2 % 4 = 1) : a % 2 = 1 := by
  rcases Nat.even_or_odd a with ⟨k, hk⟩ | ⟨k, hk⟩
  · exfalso
    subst hk
    have h4 : (k + k) ^ 2 = 4 * k ^ 2 := by ring
    rw [h4, Nat.mul_mod] at h
    simp at h
  · subst hk
    omega

/-- A sum of three squares congruent to `3` mod `8` has three odd summands:
modulo `4` every square is `0` or `1`, and `3 = 1 + 1 + 1`. -/
lemma odd_of_sum_three_sq {n a b c : ℕ} (hn : n % 8 = 3)
    (h : n = a ^ 2 + b ^ 2 + c ^ 2) : a % 2 = 1 ∧ b % 2 = 1 ∧ c % 2 = 1 := by
  have hn4 : n % 4 = 3 := by omega
  have h4 : (a ^ 2 + b ^ 2 + c ^ 2) % 4 = 3 := by rw [← h]; exact hn4
  have h4' : (a ^ 2 % 4 + b ^ 2 % 4 + c ^ 2 % 4) % 4 = 3 := by omega
  have ha := A343099.WallEq.sq_mod_four a
  have hb := A343099.WallEq.sq_mod_four b
  have hc := A343099.WallEq.sq_mod_four c
  have key : a ^ 2 % 4 = 1 ∧ b ^ 2 % 4 = 1 ∧ c ^ 2 % 4 = 1 := by
    rcases ha with ha | ha <;> rcases hb with hb | hb <;> rcases hc with hc | hc <;>
      rw [ha, hb, hc] at h4'
    all_goals try norm_num at h4'
    exact ⟨ha, hb, hc⟩
  exact ⟨odd_of_sq_mod_four key.1, odd_of_sq_mod_four key.2.1,
    odd_of_sq_mod_four key.2.2⟩

/-- Every sum of three distinct positive odd squares is a sum of three distinct
nonzero squares (no congruence hypothesis needed). -/
theorem isSumOfThreeDistinctNonzeroSquares_of_representable {n : ℕ}
    (h : A343099.Representable n) : Src.IsSumOfThreeDistinctNonzeroSquares n := by
  obtain ⟨a, b, c, hab, hbc, hn⟩ := h
  exact ⟨2 * a + 1, 2 * b + 1, 2 * c + 1, by omega, by omega, by omega, hn⟩

/-- On `n % 8 = 3`, three distinct nonzero squares are necessarily three
distinct positive odd squares. -/
theorem representable_of_isSumOfThreeDistinctNonzeroSquares {n : ℕ} (hn : n % 8 = 3)
    (h : Src.IsSumOfThreeDistinctNonzeroSquares n) : A343099.Representable n := by
  obtain ⟨a, b, c, ha, hab, hbc, hsum⟩ := h
  obtain ⟨ha2, hb2, hc2⟩ := odd_of_sum_three_sq hn hsum
  obtain ⟨a', rfl⟩ : ∃ a', a = 2 * a' + 1 := ⟨a / 2, by omega⟩
  obtain ⟨b', rfl⟩ : ∃ b', b = 2 * b' + 1 := ⟨b / 2, by omega⟩
  obtain ⟨c', rfl⟩ : ∃ c', c = 2 * c' + 1 := ⟨c / 2, by omega⟩
  exact ⟨a', b', c', by omega, by omega, by linarith⟩

/-- **The two "bad" predicates agree exactly on the native domain.** -/
theorem representable_iff_isSumOfThreeDistinctNonzeroSquares {n : ℕ} (hn : n % 8 = 3) :
    A343099.Representable n ↔ Src.IsSumOfThreeDistinctNonzeroSquares n :=
  ⟨isSumOfThreeDistinctNonzeroSquares_of_representable,
    representable_of_isSumOfThreeDistinctNonzeroSquares hn⟩

/-- Every native representation forces `n % 8 = 3` (three odd squares), so
`Representable` really lives in the target's congruence class. -/
theorem mod_eight_three_of_representable {n : ℕ} (h : A343099.Representable n) :
    n % 8 = 3 := by
  obtain ⟨a, b, c, -, -, hn⟩ := h
  have ha : (2 * a + 1) ^ 2 % 8 = 1 := sq_mod_eight_of_odd (by omega)
  have hb : (2 * b + 1) ^ 2 % 8 = 1 := sq_mod_eight_of_odd (by omega)
  have hc : (2 * c + 1) ^ 2 % 8 = 1 := sq_mod_eight_of_odd (by omega)
  rw [hn]
  omega

/-! ## 5. Root and divisibility translations

`¬ q ∣ r` is exactly `(r : ZMod q) ≠ 0`, and `q ∣ r ^ 2 + d` is exactly the
root equation `(r : ZMod q)^2 + (d : ZMod q) = 0`; the source's
`(k : ZMod q) ≠ 0` is exactly `¬ (q : ℤ) ∣ k`. -/

theorem zmod_natCast_ne_zero_iff {q r : ℕ} : ((r : ZMod q) ≠ 0) ↔ ¬ q ∣ r := by
  rw [Ne, ZMod.natCast_eq_zero_iff]

theorem zmod_intCast_ne_zero_iff {q : ℕ} {k : ℤ} :
    ((k : ZMod q) ≠ 0) ↔ ¬ (q : ℤ) ∣ k := by
  rw [Ne, ZMod.intCast_zmod_eq_zero_iff_dvd]

theorem zmod_root_iff {d q r : ℕ} :
    ((r : ZMod q) ^ 2 + (d : ZMod q) = 0) ↔ q ∣ r ^ 2 + d := by
  rw [← Nat.cast_pow, ← Nat.cast_add, ZMod.natCast_eq_zero_iff]

lemma int_ne_zero_of_not_dvd {q : ℕ} {k : ℤ} (h : ¬ (q : ℤ) ∣ k) : k ≠ 0 := by
  intro h0
  exact h (by rw [h0]; exact dvd_zero _)

/-- The source's `2 < p` is the local `q % 2 = 1` plus primality. -/
theorem two_lt_of_prime_odd {q : ℕ} (hq : q.Prime) (h2 : q % 2 = 1) : 2 < q := by
  have h2le := hq.two_le
  have hqne : q ≠ 2 := by
    intro h; rw [h] at h2; norm_num at h2
  omega

/-- **The root quantifiers agree exactly.**  The source quantifies over
`t : ZMod q` with `t ≠ 0`; `WallZ` quantifies over `r : ℕ` with `¬ q ∣ r`.
Every nonzero residue class has such a natural representative, so the two
`∀`-domains are the same set (this is the converse of
`zmod_natCast_ne_zero_iff`). -/
theorem exists_nat_root_of_zmod {q : ℕ} [NeZero q] {t : ZMod q} (ht : t ≠ 0) :
    ∃ r : ℕ, ¬ q ∣ r ∧ (r : ZMod q) = t := by
  refine ⟨t.val, ?_, ?_⟩
  · intro hdvd
    apply ht
    rw [← ZMod.natCast_zmod_val t, ZMod.natCast_eq_zero_iff]
    exact hdvd
  · exact ZMod.natCast_zmod_val t

/-! ## 6. The adapter: `ExternalWallSupplier → WallZ d` -/

/-- **The wall adapter.**  On the native domain (`d % 8 = 3`, `d` not a sum of
three distinct odd squares) the pinned external split-prime theorem gives
`A343099.WallEq.WallZ d` — the exact interface `PT5WallAdapter.WallEquation`
consumes.

No squarefreeness is needed: `d % 8 = 3` already gives `0 < d` and `¬ 4 ∣ d`,
and it also gives `IsSumOfThreeSquares d` by the local Legendre theorem.  The
only non-native input is `H`. -/
theorem wallZ_of_external (H : ExternalWallSupplier) {d : ℕ} (hd8 : d % 8 = 3)
    (hbad : ¬ A343099.Representable d) : A343099.WallEq.WallZ d := by
  intro q r hq hqodd hqr hroot
  -- `q % 2 = 1` and `q` prime give the source's `2 < p`
  have hq2 : 2 < q := two_lt_of_prime_odd hq hqodd
  -- the external theorem's numeric premises
  have hn : 0 < d := pos_of_mod_eight_three hd8
  have h4 : ¬ 4 ∣ d := not_four_dvd_of_mod_eight_three hd8
  have hsum : Src.IsSumOfThreeSquares d := isSumOfThreeSquares_of_mod_eight_three hd8
  have hbad' : ¬ Src.IsSumOfThreeDistinctNonzeroSquares d :=
    fun h => hbad ((representable_iff_isSumOfThreeDistinctNonzeroSquares hd8).2 h)
  -- the split root as a nonzero `ZMod q` point
  have ht : ((r : ZMod q)) ≠ 0 := zmod_natCast_ne_zero_iff.2 hqr
  have htn : ((r : ZMod q)) ^ 2 + (d : ZMod q) = 0 := zmod_root_iff.2 hroot
  obtain ⟨k, b, hk, hdisj⟩ :=
    H hn h4 hsum hbad' hq hq2 (r : ZMod q) ht htn
  have hkdvd : ¬ (q : ℤ) ∣ k := zmod_intCast_ne_zero_iff.1 hk
  have hk0 : k ≠ 0 := int_ne_zero_of_not_dvd hkdvd
  refine ⟨b, k, hk0, hkdvd, ?_⟩
  rcases hdisj with h | h | h
  · exact ⟨1, Or.inl rfl, by linear_combination h⟩
  · exact ⟨2, Or.inr (Or.inl rfl), by linear_combination h⟩
  · exact ⟨4, Or.inr (Or.inr rfl), by linear_combination h⟩

/-- The native `Bad` form: `Bad d` already contains `d % 8 = 3`. -/
theorem wallZ_of_external_bad (H : ExternalWallSupplier) {d : ℕ} (hbad : A343099.Bad d) :
    A343099.WallEq.WallZ d :=
  wallZ_of_external H hbad.1 hbad.2

/-! ## 7. Controls

### 7.1 The `hbad` premise is indispensable — `d = 59`

`59` is prime (hence squarefree) and `59 % 8 = 3`.  It satisfies *every*
premise of the external theorem at `p = 3`, `t = 1` — `0 < 59`, `¬ 4 ∣ 59`,
`59 = 1 + 9 + 49` is a sum of three squares, `3` is prime and `> 2`,
`1 ≠ 0` in `ZMod 3`, `1 + 59 = 60 ≡ 0 (mod 3)` — *except* `hbad`, and `59` is
in fact a sum of three distinct nonzero squares, so `hbad` is false.  The
conclusion of the wall relation is false at `59` (`WallCore`).  Hence no
adapter can drop `hbad`; the domain of the reduction is exactly `Bad`. -/

theorem control_fiftynine_sumSq : Src.IsSumOfThreeSquares 59 := ⟨1, 3, 7, by norm_num⟩

theorem control_fiftynine_representable : A343099.Representable 59 :=
  ⟨0, 1, 3, by norm_num, by norm_num, by norm_num⟩

theorem control_fiftynine_distinct : Src.IsSumOfThreeDistinctNonzeroSquares 59 :=
  ⟨1, 3, 7, by norm_num, by norm_num, by norm_num, by norm_num⟩

/-- `59` is squarefree and `≡ 3 (mod 8)` but not bad. -/
theorem control_fiftynine_squarefree_not_bad :
    Squarefree 59 ∧ 59 % 8 = 3 ∧ ¬ A343099.Bad 59 := by
  refine ⟨(by norm_num : Nat.Prime 59).squarefree, by norm_num, ?_⟩
  exact fun h => h.2 control_fiftynine_representable

/-- Every remaining hypothesis of the external theorem holds at `n = 59`,
`p = 3`, `t = 1`. -/
theorem control_fiftynine_other_premises :
    (0 < 59) ∧ (¬ 4 ∣ 59) ∧ Nat.Prime 3 ∧ 2 < 3 ∧
      ((1 : ZMod 3) ≠ 0) ∧ ((1 : ZMod 3) ^ 2 + (59 : ZMod 3) = 0) :=
  ⟨by norm_num, by norm_num, by norm_num, by norm_num, by decide, by decide⟩

/-- The wall relation fails at `59`, although `59` is squarefree, `59 % 8 = 3`,
and every external arithmetic premise except `hbad` holds there. -/
theorem control_fiftynine_not_wallZ : ¬ A343099.WallEq.WallZ 59 :=
  fun H => A343099.WallEq.wallRel_false_fiftynine (A343099.WallEq.wallRel_of_wallZ H)

/-! ### 7.2 The `n % 8 = 3` restriction is indispensable for the predicate match

`21 = 1 ^ 2 + 2 ^ 2 + 4 ^ 2` is a sum of three distinct nonzero squares, but
`¬ Representable 21` (any native representation forces `21 % 8 = 3`).  So the
identification proved in §4 is exactly a statement about the target's
congruence class, not a global identity of the two upstream predicates. -/
theorem control_twentyone :
    Src.IsSumOfThreeDistinctNonzeroSquares 21 ∧ ¬ A343099.Representable 21 := by
  refine ⟨⟨1, 2, 4, by norm_num, by norm_num, by norm_num, by norm_num⟩, ?_⟩
  intro h
  have := mod_eight_three_of_representable h
  norm_num at this

/-! ### 7.3 `c = 2` never occurs on the domain, and the witness shape is exact

`WallCore.c_ne_two` shows that the middle alternative of the external
disjunction is vacuous for `d % 8 = 3`.  `control_wallAtZ_shape` below records
that `WallAtZ` is *literally* the external conclusion shape (with the source's
`(k : ZMod q) ≠ 0` replaced by the equivalent `¬ (q : ℤ) ∣ k`, §5), not a
weakening of it. -/
theorem control_c_two_vacuous {d q b k : ℕ} (hd8 : d % 8 = 3) (hq : q % 2 = 1)
    (h : d * k ^ 2 + b ^ 2 = 2 * q ^ 2) : False :=
  A343099.WallEq.c_ne_two hd8 hq h

/-- `WallAtZ`, written with the **source's exact expression order**
`k ^ 2 * (n : ℤ) + b ^ 2`, is the source's conclusion shape. -/
theorem control_wallAtZ_shape {d q : ℕ} :
    A343099.WallEq.WallAtZ d q ↔
      ∃ b k : ℤ, k ≠ 0 ∧ ¬ (q : ℤ) ∣ k ∧
        (k ^ 2 * (d : ℤ) + b ^ 2 = (q : ℤ) ^ 2 ∨
         k ^ 2 * (d : ℤ) + b ^ 2 = 2 * (q : ℤ) ^ 2 ∨
         k ^ 2 * (d : ℤ) + b ^ 2 = 4 * (q : ℤ) ^ 2) := by
  unfold A343099.WallEq.WallAtZ
  constructor
  · rintro ⟨b, k, hk, hkd, c, hc, heq⟩
    refine ⟨b, k, hk, hkd, ?_⟩
    rcases hc with rfl | rfl | rfl
    · simpa [mul_comm] using Or.inl heq
    · simpa [mul_comm] using Or.inr (Or.inl heq)
    · simpa [mul_comm] using Or.inr (Or.inr heq)
  · rintro ⟨b, k, hk, hkd, h | h | h⟩
    · exact ⟨b, k, hk, hkd, 1, Or.inl rfl, by simpa [mul_comm] using h⟩
    · exact ⟨b, k, hk, hkd, 2, Or.inr (Or.inl rfl), by simpa [mul_comm] using h⟩
    · exact ⟨b, k, hk, hkd, 4, Or.inr (Or.inr rfl), by simpa [mul_comm] using h⟩

/-! ### 7.4 The wall witness is independent of the root representative

The recorded rejected route (`research/a343099/PROOF_MAP.md` §8 ⟨2⟩1) tied the
integral coordinate `b` to the modular root `r`; that is false at
`d = 11, q = 3, r = 7`, where the root exists (`3 ∣ 7² + 11 = 60`) but no
`k ≠ 0` solves the root-tied equation, while the genuine witness is
`k = 1, b = 5`.  The adapter above therefore keeps the source's independent
witnesses; the `r ↦ (r : ZMod q)` translation never identifies `b` with `r`. -/
theorem control_eleven_root_tied_fails :
    ¬ ∃ k : ℕ, k ≠ 0 ∧
      (11 * k ^ 2 + 7 ^ 2 = 9 ∨ 11 * k ^ 2 + 7 ^ 2 = 18 ∨ 11 * k ^ 2 + 7 ^ 2 = 36) := by
  rintro ⟨k, hk, h | h | h⟩ <;> nlinarith [Nat.one_le_iff_ne_zero.mpr hk]

theorem control_eleven_root_exists : 3 ∣ 7 ^ 2 + 11 := by norm_num

theorem control_eleven_independent_witness :
    (11 * 1 ^ 2 + 5 ^ 2 : ℕ) = 4 * 3 ^ 2 := by norm_num

/-! ## 8. Axiom audit -/

#print axioms A343099.WallQualify.isSumOfThreeSquares_of_mod_eight_three
#print axioms A343099.WallQualify.representable_iff_isSumOfThreeDistinctNonzeroSquares
#print axioms A343099.WallQualify.mod_eight_three_of_representable
#print axioms A343099.WallQualify.zmod_intCast_ne_zero_iff
#print axioms A343099.WallQualify.zmod_root_iff
#print axioms A343099.WallQualify.two_lt_of_prime_odd
#print axioms A343099.WallQualify.exists_nat_root_of_zmod
#print axioms A343099.WallQualify.wallZ_of_external
#print axioms A343099.WallQualify.wallZ_of_external_bad
#print axioms A343099.WallQualify.control_fiftynine_squarefree_not_bad
#print axioms A343099.WallQualify.control_fiftynine_not_wallZ
#print axioms A343099.WallQualify.control_twentyone
#print axioms A343099.WallQualify.control_wallAtZ_shape
#print axioms A343099.WallQualify.control_eleven_root_tied_fails
#print axioms A343099.WallQualify.control_eleven_independent_witness

end A343099.WallQualify

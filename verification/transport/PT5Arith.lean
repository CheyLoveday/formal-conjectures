/-
A343099 — PT5 arithmetic core (swarm member m5, direction d2)

This file formalises the *purely arithmetic* content of the erdos-code
`source/prime-transport/PROOF.md` derivation (PT4–PT6), with the quaternion
input isolated into one explicit hypothesis `TransportInt`.

Sources (repo, commit f8e009c...):
* `erdos-code/docs/research/2026-11-29-a343099-completion/source/prime-transport/PROOF.md`
  sections PT4 (integral centralizer relation `t² + k²d = 4p²`, `k ≠ 0`),
  PT5 (sharp interval, reduced-form boundary `B = A` or `A = C`), PT6 (count).
* `.../odproof-handoff/candidate/A343099/Target.lean` for `Split`, `NoSmallSplit`.
* `.../odproof-handoff/candidate/FormReduction.lean` for `D a b c = 4ac - b²`
  and `Canonical a b c = 0 < a ∧ -a < b ∧ b ≤ a ∧ a ≤ c`.

What is *assumed*: `TransportInt d`, which is exactly the conclusion PT4 derives
from the integral quaternion construction of PT2–PT3 (norm-p lift β, transport
α' = conj β · α · β / p, G = conj u · β · v · conj β, `k` integral and `k ≠ 0`).
That construction is NOT formalised here and is not claimed.

What is *proved* here, axiom-free (`#print axioms` at the end):
1. `le_four_sq`, `k_sq_eq_one`, `t_sq_eq`, `t_lt`: the arithmetic consequences of
   `t² + k²d = 4p²`, `k ≠ 0`, including the sharp interval `t² + d = 4p²` and
   `|t| < p` when `3p² ≤ d` (squarefree `d`).
2. `noSmallSplit_of_transport`: the relation alone gives
   `A343099.NoSmallSplit d` — no squarefreeness, no reduced forms, no count.
3. `odd_mid`, `odd_left`: parity of `b` and `a` for `b² + d = 4ac`, `d ≡ 3 mod 8`.
4. `boundary_of_transport`: **every** reduced form `[A,B,C]` of discriminant
   `-d` (`0 < A`, `B ≤ A ≤ C`, `B² + d = 4AC`) is on the boundary,
   `B = A ∨ A = C`, for squarefree `d ≡ 3 (mod 8)` — the PT5 conclusion, and
   hence absence of strictly interior reduced forms.
5. `canonical_boundary`: the same in the exact `ℤ`-valued `Canonical`/`D`
   language of `FormReduction.lean`; `reducedForms_boundary` and
   `no_interior_reducedForms`: the same over copies of `FormReduction.reducedForms`
   — literally the hypothesis of `SquarefreeBoundary.upper_count_forces_no_interior`.
6. `transportSharp_iff_sq`: in the sharp interval the relation is *equivalent* to
   "`4q² - d` is a square", so the whole quaternion input collapses to a square test.
7. `transportInt_false_fiftynine`: compiled adverse control (`d = 59` is squarefree
   and `≡ 3 (mod 8)` but not bad, and `TransportInt 59` is false).
-/
import Mathlib

namespace A343099.PT5

/-! ## 0. Target predicates, copied verbatim from `A343099/Target.lean` -/

/-- Copy of `A343099.Split` (`erdos-code` candidate `A343099/Target.lean`):
`-n` is a nonzero square modulo `q`. -/
def Split (n q : ℕ) : Prop := ∃ r : ℕ, ¬ q ∣ r ∧ q ∣ r ^ 2 + n

/-- Copy of `A343099.NoSmallSplit`: no odd prime `q` with `4q² < n` splits `-n`. -/
def NoSmallSplit (n : ℕ) : Prop :=
  ∀ q : ℕ, q.Prime → q % 2 = 1 → 4 * q ^ 2 < n → ¬ Split n q

/-! ## 1. The quaternion transport hypothesis (PT4 output) -/

/-- PT4's conclusion in the shape integral quaternion coordinates produce it:
for every odd prime `q` and every nonzero root `r` of `-d` mod `q` there are
integers `t, k` with `k ≠ 0` and `t² + k²d = 4q²`. -/
def TransportInt (d : ℕ) : Prop :=
  ∀ (q r : ℕ), q.Prime → q % 2 = 1 → ¬ q ∣ r → q ∣ r ^ 2 + d →
    ∃ t k : ℤ, k ≠ 0 ∧ t ^ 2 + k ^ 2 * (d : ℤ) = 4 * (q : ℤ) ^ 2

/-- The same hypothesis with the two integer coordinates replaced by their
absolute values (all later arithmetic is in `ℕ`). -/
def Transport (d : ℕ) : Prop :=
  ∀ (q r : ℕ), q.Prime → q % 2 = 1 → ¬ q ∣ r → q ∣ r ^ 2 + d →
    ∃ t k : ℕ, k ≠ 0 ∧ t ^ 2 + k ^ 2 * d = 4 * q ^ 2

lemma natAbs_cast_sq (z : ℤ) : ((z.natAbs : ℕ) : ℤ) ^ 2 = z ^ 2 := by
  have h : (z ^ 2).natAbs = z.natAbs ^ 2 := Int.natAbs_pow z 2
  have h2 : (((z ^ 2).natAbs : ℕ) : ℤ) = z ^ 2 := Int.natAbs_of_nonneg (sq_nonneg z)
  calc ((z.natAbs : ℕ) : ℤ) ^ 2 = (((z.natAbs ^ 2 : ℕ)) : ℤ) := by push_cast; ring
    _ = (((z ^ 2).natAbs : ℕ) : ℤ) := by rw [h]
    _ = z ^ 2 := h2

/-- Taking absolute values of PT4's integer witnesses. -/
lemma transport_of_int {d : ℕ} (H : TransportInt d) : Transport d := by
  intro q r hq hqo hr hroot
  obtain ⟨t, k, hk, hrel⟩ := H q r hq hqo hr hroot
  refine ⟨t.natAbs, k.natAbs, by simpa using hk, ?_⟩
  have hcast : (((t.natAbs ^ 2 + k.natAbs ^ 2 * d : ℕ)) : ℤ) = 4 * (q : ℤ) ^ 2 := by
    push_cast
    rw [sq_abs t, sq_abs k]
    exact hrel
  exact_mod_cast hcast

/-! ## 2. Arithmetic consequences of `t² + k²d = 4q²`, `k ≠ 0` -/

/-- PT4.1: a nonzero quaternion coefficient forces `d ≤ 4q²`. -/
lemma le_four_sq {t k d q : ℕ} (hk : k ≠ 0)
    (h : t ^ 2 + k ^ 2 * d = 4 * q ^ 2) : d ≤ 4 * q ^ 2 := by
  have hk1 : 1 ≤ k ^ 2 := by
    have := Nat.pos_of_ne_zero hk
    nlinarith
  nlinarith

/-- PT5, first half: in the sharp interval `3q² ≤ d` the coefficient satisfies
`k² = 1`. -/
lemma k_sq_eq_one {t k d q : ℕ} (hq : 0 < q) (h3 : 3 * q ^ 2 ≤ d) (hk : k ≠ 0)
    (h : t ^ 2 + k ^ 2 * d = 4 * q ^ 2) : k ^ 2 = 1 := by
  have hk1 : 1 ≤ k ^ 2 := by
    have := Nat.pos_of_ne_zero hk
    nlinarith
  have hkd : k ^ 2 * d ≤ 4 * q ^ 2 := by nlinarith
  have hk4 : k ^ 2 < 4 := by
    by_contra hc
    push Not at hc
    nlinarith
  have hkle : k ≤ 1 := by nlinarith
  have hkge : 1 ≤ k := Nat.pos_of_ne_zero hk
  have hk1' : k = 1 := by omega
  simp [hk1']

/-- PT5, second half: then `t² = 4q² - d`. -/
lemma t_sq_eq {t k d q : ℕ} (hk : k ^ 2 = 1) (h : t ^ 2 + k ^ 2 * d = 4 * q ^ 2) :
    t ^ 2 + d = 4 * q ^ 2 := by
  rw [hk, one_mul] at h
  exact h

/-- Squarefreeness of `d` forbids the boundary case `d = 3q²`. -/
lemma ne_three_mul_sq {d q : ℕ} (hsf : Squarefree d) (hq : q.Prime) : d ≠ 3 * q ^ 2 := by
  intro h
  have hdvd : q * q ∣ d := by
    rw [h]
    exact ⟨3, by ring⟩
  have hu : IsUnit q := hsf q hdvd
  exact hq.ne_one (Nat.isUnit_iff.mp hu)

/-- In the sharp interval, oddness of `d` and squarefreeness give `t < q`. -/
lemma t_lt {t d q : ℕ} (_hq : 0 < q) (h : t ^ 2 + d = 4 * q ^ 2) (h3 : 3 * q ^ 2 ≤ d)
    (hne : d ≠ 3 * q ^ 2) : t < q := by
  rcases lt_or_ge t q with h | h
  · exact h
  · exact absurd (by nlinarith : d = 3 * q ^ 2) hne

/-! ## 3. `NoSmallSplit` from the transport relation -/

/-- PT4.1 ⇒ no split prime with `4q² < d`.  Note: no squarefreeness and no
reduced form is used. -/
theorem noSmallSplit_of_transport {d : ℕ} (H : Transport d) : NoSmallSplit d := by
  intro q hq hqo hsize hsplit
  obtain ⟨r, hrdvd, hroot⟩ := hsplit
  obtain ⟨t, k, hk, hrel⟩ := H q r hq hqo hrdvd hroot
  have hle := le_four_sq hk hrel
  omega

/-- The same, starting from PT4's integral form. -/
theorem noSmallSplit_of_transportInt {d : ℕ} (H : TransportInt d) : NoSmallSplit d :=
  noSmallSplit_of_transport (transport_of_int H)

/-! ## 4. Parity of the reduced-form coefficients when `d ≡ 3 (mod 8)` -/

lemma odd_sq_mod_eight {b : ℕ} (hb : b % 2 = 1) : b ^ 2 % 8 = 1 := by
  have hb' : b = 2 * (b / 2) + 1 := by
    have h := Nat.div_add_mod b 2
    omega
  have hs : (b / 2 * (b / 2 + 1)) % 2 = 0 :=
    Nat.even_iff.mp (Nat.even_mul_succ_self (b / 2))
  have hsq : b ^ 2 = 4 * (b / 2 * (b / 2 + 1)) + 1 := by
    conv_lhs => rw [hb']
    ring
  rw [hsq]
  omega

/-- For `d ≡ 3 (mod 8)` and `b² + d = 4ac` the middle coefficient is odd. -/
lemma odd_mid {b d a c : ℕ} (hd8 : d % 8 = 3) (hdisc : b ^ 2 + d = 4 * a * c) :
    b % 2 = 1 := by
  have h4 : (4 * a * c) % 2 = 0 := Nat.mod_eq_zero_of_dvd ⟨2 * (a * c), by ring⟩
  have hev : (b ^ 2 + d) % 2 = 0 := by
    rw [hdisc]
    exact h4
  have hd2 : d % 2 = 1 := by omega
  have hb2 : b ^ 2 % 2 = 1 := by omega
  have hbo : Odd (b ^ 2) := Nat.odd_iff.mpr hb2
  exact Nat.odd_iff.mp ((Nat.odd_pow_iff (by norm_num : (2 : ℕ) ≠ 0)).mp hbo)

/-- For `d ≡ 3 (mod 8)` and `b² + d = 4ac` with `b` odd, the leading
coefficient is odd. -/
lemma odd_left {a b c d : ℕ} (hd8 : d % 8 = 3) (hdisc : b ^ 2 + d = 4 * a * c)
    (hb : b % 2 = 1) : a % 2 = 1 := by
  have hb8 : b ^ 2 % 8 = 1 := odd_sq_mod_eight hb
  have h1 : (b ^ 2 + d) % 8 = 4 := by
    rw [Nat.add_mod, hb8, hd8]
  have h2 : (4 * a * c) % 8 = 4 := by
    rw [← hdisc]
    exact h1
  have h4 : (4 * (a * c)) % 8 = 4 := by
    rw [← mul_assoc]
    exact h2
  have h3 : (a * c) % 2 = 1 := by omega
  exact Nat.odd_iff.mp (Nat.odd_mul.mp (Nat.odd_iff.mpr h3)).1

/-! ## 5. The reduced-form boundary theorem (PT5) -/

/-- If `q` is an odd prime, `b, t < q` are odd, and `b² ≡ t² (mod q)`, then
`b = t`.  (The `4a(c-a) = b² - t²` divisibility of PT5 together with the two
size bounds and the parity refinement `|t| = |B|`.) -/
lemma sq_eq_of_prime_dvd_diff {p b t : ℕ} (hp : p.Prime) (hpo : p % 2 = 1)
    (hb : b < p) (ht : t < p) (hbodd : b % 2 = 1) (htodd : t % 2 = 1)
    (hdiff : (p : ℤ) ∣ (b : ℤ) ^ 2 - (t : ℤ) ^ 2) : b = t := by
  have hfac : (b : ℤ) ^ 2 - (t : ℤ) ^ 2 = ((b : ℤ) - t) * ((b : ℤ) + t) := by ring
  have hpZ : Prime (p : ℤ) := Nat.prime_iff_prime_int.mp hp
  have hdvd : (p : ℤ) ∣ ((b : ℤ) - t) * ((b : ℤ) + t) := by
    rw [← hfac]
    exact hdiff
  rcases (Prime.dvd_mul hpZ).mp hdvd with h | h
  · obtain ⟨m, hm⟩ := h
    have hb' : (b : ℤ) < (p : ℤ) := by exact_mod_cast hb
    have ht' : (t : ℤ) < (p : ℤ) := by exact_mod_cast ht
    have hb0 : (0 : ℤ) ≤ (b : ℤ) := by exact_mod_cast Nat.zero_le b
    have ht0 : (0 : ℤ) ≤ (t : ℤ) := by exact_mod_cast Nat.zero_le t
    have hp0 : (0 : ℤ) < (p : ℤ) := by exact_mod_cast hp.pos
    have hm0 : m = 0 := by
      rcases lt_trichotomy m 0 with h' | h' | h'
      · nlinarith
      · exact h'
      · nlinarith
    rw [hm0, mul_zero] at hm
    have : (b : ℤ) = (t : ℤ) := by linarith
    exact_mod_cast this
  · obtain ⟨m, hm⟩ := h
    have hcast2 : ((b + t : ℕ) : ℤ) = (p : ℤ) * m := by
      push_cast
      linarith
    have hdivN : p ∣ b + t := Int.natCast_dvd_natCast.mp ⟨m, hcast2⟩
    have hmod : (b + t) % p = 0 := Nat.mod_eq_zero_of_dvd hdivN
    have hlt : b + t < 2 * p := by omega
    have h2sum : (b + t) % 2 = 0 := by omega
    have hcases : b + t = 0 ∨ b + t = p := by
      rcases Nat.eq_zero_or_pos (b + t) with h0 | h0
      · exact Or.inl h0
      · right
        obtain ⟨l, hl⟩ := Nat.dvd_of_mod_eq_zero hmod
        have hl1 : 1 ≤ l := by
          rcases Nat.eq_zero_or_pos l with h1 | h1
          · rw [h1, mul_zero] at hl
            omega
          · exact h1
        have hl2 : l < 2 := by nlinarith
        have hl3 : l = 1 := by omega
        rw [hl3, mul_one] at hl
        exact hl
    rcases hcases with h | h
    · omega
    · rw [h] at h2sum
      omega

/-- **PT5 boundary theorem (local form).**  For squarefree `d ≡ 3 (mod 8)`, an
integral reduced triple `[A,B,C]` (`0 < A`, `B ≤ A ≤ C`, `B² + d = 4AC`) is on
the boundary of the reduction domain, `B = A` or `A = C`, provided the PT4
relation is available at the (single) primes `q ∣ A` with `q ∤ d` inside the
sharp interval `3q² ≤ d`.

Only those instances of `TransportInt` are needed: the hypothesis never has to
hold for a prime outside `3q² ≤ d`, nor for a prime whose split root is not the
middle coefficient. -/
theorem boundary_of_local {d : ℕ} (hsf : Squarefree d) (hd8 : d % 8 = 3)
    {a b c : ℕ} (ha0 : 0 < a) (hba : b ≤ a) (hac : a ≤ c)
    (hdisc : b ^ 2 + d = 4 * a * c)
    (Hloc : ∀ (q r : ℕ), q.Prime → q ≠ 2 → q ∣ a → ¬ q ∣ d → 3 * q ^ 2 ≤ d →
      ¬ q ∣ r → q ∣ r ^ 2 + d →
      ∃ t k : ℕ, k ≠ 0 ∧ t ^ 2 + k ^ 2 * d = 4 * q ^ 2) :
    b = a ∨ a = c := by
  have hd0 : 0 < d := by omega
  have hbodd : b % 2 = 1 := odd_mid hd8 hdisc
  have haodd : a % 2 = 1 := odd_left hd8 hdisc hbodd
  have h3a : 3 * a ^ 2 ≤ d := by nlinarith
  have hsub : 4 * a * c - d = b ^ 2 := Nat.sub_eq_of_eq_add hdisc.symm
  have hb2le : b ^ 2 ≤ 4 * a * c := by omega
  have hsub2 : 4 * a * c - b ^ 2 = d := (Nat.sub_eq_iff_eq_add hb2le).mpr (by linarith)
  by_cases hcase : ∀ q : ℕ, q.Prime → q ∣ a → q ∣ d
  · -- Case 1: every prime divisor of `a` also divides `d`; then `a ∣ b`, so `b = a`.
    have hasf : Squarefree a := by
      rw [Nat.squarefree_iff_prime_squarefree]
      intro x hx hxx
      have hxa : x ∣ a := dvd_trans ⟨x, by ring⟩ hxx
      have hxd : x ∣ d := hcase x hx hxa
      have hxb2 : x ∣ b ^ 2 := by
        obtain ⟨w, hw⟩ := hxa
        have h1 : x ∣ 4 * a * c := ⟨4 * w * c, by rw [hw]; ring⟩
        have h3 : x ∣ 4 * a * c - d := Nat.dvd_sub h1 hxd
        rwa [hsub] at h3
      have hxb : x ∣ b := hx.dvd_of_dvd_pow hxb2
      have hx2b2 : x * x ∣ b ^ 2 := by
        obtain ⟨w, hw⟩ := hxb
        exact ⟨w * w, by rw [hw]; ring⟩
      have hx2ac : x * x ∣ 4 * a * c := by
        obtain ⟨w, hw⟩ := hxx
        exact ⟨4 * w * c, by rw [hw]; ring⟩
      have hx2d : x * x ∣ d := by
        have h3 : x * x ∣ 4 * a * c - b ^ 2 := Nat.dvd_sub hx2ac hx2b2
        rwa [hsub2] at h3
      exact hx.ne_one (Nat.isUnit_iff.mp (hsf x hx2d))
    have ha_ne : a ≠ 0 := by omega
    have hd_ne : d ≠ 0 := by omega
    have hadvd : a ∣ d := by
      refine (Nat.factorization_le_iff_dvd ha_ne hd_ne).mp ?_
      rw [Finsupp.le_def]
      intro p
      by_cases hp : p.Prime
      · by_cases hpa : p ∣ a
        · rw [Nat.factorization_eq_one_of_squarefree hasf hp hpa]
          exact (hp.dvd_iff_one_le_factorization hd_ne).mp (hcase p hp hpa)
        · rw [Nat.factorization_eq_zero_of_not_dvd hpa]
          exact Nat.zero_le _
      · rw [Nat.factorization_eq_zero_of_not_prime a hp]
        exact Nat.zero_le _
    have hbpos : 0 < b := by omega
    have hb_ne : b ≠ 0 := by omega
    have hb2dvd : a ∣ b ^ 2 := by
      have h1 : a ∣ 4 * a * c := ⟨4 * c, by ring⟩
      have h3 : a ∣ 4 * a * c - d := Nat.dvd_sub h1 hadvd
      rwa [hsub] at h3
    have hab : a ∣ b := by
      refine (Nat.factorization_le_iff_dvd ha_ne hb_ne).mp ?_
      rw [Finsupp.le_def]
      intro p
      by_cases hp : p.Prime
      · by_cases hpa : p ∣ a
        · rw [Nat.factorization_eq_one_of_squarefree hasf hp hpa]
          exact (hp.dvd_iff_one_le_factorization hb_ne).mp
            (hp.dvd_of_dvd_pow (dvd_trans hpa hb2dvd))
        · rw [Nat.factorization_eq_zero_of_not_dvd hpa]
          exact Nat.zero_le _
      · rw [Nat.factorization_eq_zero_of_not_prime a hp]
        exact Nat.zero_le _
    exact Or.inl (le_antisymm hba (Nat.le_of_dvd hbpos hab))
  · -- Case 2: some prime `q ∣ a` does not divide `d`; then `a = q` and `c = q`.
    push Not at hcase
    obtain ⟨q, hq, hqa, hqd⟩ := hcase
    have hq0 : 0 < q := hq.pos
    have hqle : q ≤ a := Nat.le_of_dvd ha0 hqa
    have h3q : 3 * q ^ 2 ≤ d := by nlinarith
    have hqodd : q % 2 = 1 := by
      rcases hq.eq_two_or_odd with h | h
      · exfalso
        rw [h] at hqa
        omega
      · exact h
    have hqne2 : q ≠ 2 := by omega
    have hqb : ¬ q ∣ b := by
      intro hqb
      obtain ⟨w, hw⟩ := hqa
      have h1 : q ∣ 4 * a * c := ⟨4 * w * c, by rw [hw]; ring⟩
      have h2 : q ∣ b ^ 2 := hqb.trans ⟨b, by ring⟩
      have h3 : q ∣ 4 * a * c - b ^ 2 := Nat.dvd_sub h1 h2
      rw [hsub2] at h3
      exact hqd h3
    have hbdvd : q ∣ b ^ 2 + d := by
      rw [hdisc]
      obtain ⟨w, hw⟩ := hqa
      exact ⟨4 * w * c, by rw [hw]; ring⟩
    obtain ⟨t, k, hk, hrel⟩ := Hloc q b hq hqne2 hqa hqd h3q hqb hbdvd
    have hdq : d ≤ 4 * q ^ 2 := le_four_sq hk hrel
    have ha2q : a < 2 * q := by nlinarith
    have haq : a = q := by
      obtain ⟨m, hm⟩ := hqa
      have hm0 : m ≠ 0 := by
        rintro rfl
        rw [mul_zero] at hm
        omega
      have hm1 : m = 1 := by
        rcases Nat.lt_or_ge 1 m with h | h
        · exfalso
          have h2 : 2 * q ≤ a := by
            rw [hm]
            nlinarith
          omega
        · omega
      rw [hm, hm1, mul_one]
    have hk1 : k ^ 2 = 1 := k_sq_eq_one hq0 h3q hk hrel
    have ht : t ^ 2 + d = 4 * q ^ 2 := t_sq_eq hk1 hrel
    have htlt : t < q := t_lt hq0 ht h3q (ne_three_mul_sq hsf hq)
    have htodd : t % 2 = 1 := odd_mid (a := q) (c := q) hd8 (by rw [ht]; ring)
    have hbq : b < q := by
      have hble : b ≤ q := by omega
      rcases lt_or_eq_of_le hble with h | h
      · exact h
      · exact absurd (h ▸ dvd_rfl) hqb
    have hdiffZ : (q : ℤ) ∣ (b : ℤ) ^ 2 - (t : ℤ) ^ 2 := by
      have h1 : (q : ℤ) ∣ (b : ℤ) ^ 2 + (d : ℤ) := by
        have hc : (b : ℤ) ^ 2 + (d : ℤ) = 4 * (a : ℤ) * (c : ℤ) := by
          have h : (((b ^ 2 + d : ℕ)) : ℤ) = (((4 * a * c : ℕ)) : ℤ) := by rw [hdisc]
          push_cast at h
          linarith
        rw [hc]
        obtain ⟨w, hw⟩ := hqa
        have haw : (a : ℤ) = (q : ℤ) * (w : ℤ) := by exact_mod_cast hw
        refine ⟨4 * (w : ℤ) * (c : ℤ), ?_⟩
        rw [haw]
        ring
      have h2 : (q : ℤ) ∣ (t : ℤ) ^ 2 + (d : ℤ) := by
        have hc : (t : ℤ) ^ 2 + (d : ℤ) = 4 * (q : ℤ) ^ 2 := by
          have h : (((t ^ 2 + d : ℕ)) : ℤ) = (((4 * q ^ 2 : ℕ)) : ℤ) := by rw [ht]
          push_cast at h
          linarith
        rw [hc]
        exact ⟨4 * (q : ℤ), by ring⟩
      have hd : (q : ℤ) ∣ ((b : ℤ) ^ 2 + (d : ℤ)) - ((t : ℤ) ^ 2 + (d : ℤ)) :=
        dvd_sub h1 h2
      rwa [show ((b : ℤ) ^ 2 + (d : ℤ)) - ((t : ℤ) ^ 2 + (d : ℤ))
        = (b : ℤ) ^ 2 - (t : ℤ) ^ 2 by ring] at hd
    have hbsq : b = t := sq_eq_of_prime_dvd_diff hq hqodd hbq htlt hbodd htodd hdiffZ
    have hca : a = c := by
      have h1 : a * c = a * a := by
        have h2 : 4 * a * c = 4 * a * a := by
          rw [← hdisc, hbsq, ht, haq]
          ring
        nlinarith
      exact Nat.mul_left_cancel ha0 h1.symm
    exact Or.inr hca

lemma odd_of_ne_two {q : ℕ} (hq : q.Prime) (h : q ≠ 2) : q % 2 = 1 := by
  rcases hq.eq_two_or_odd with h' | h'
  · exact absurd h' h
  · exact h'

/-- **PT5 boundary theorem.**  The same statement from the full transport
relation (`Transport d`, i.e. PT4 for every odd split prime). -/
theorem boundary_of_transport {d : ℕ} (hsf : Squarefree d) (hd8 : d % 8 = 3)
    (H : Transport d) {a b c : ℕ} (ha0 : 0 < a) (hba : b ≤ a) (hac : a ≤ c)
    (hdisc : b ^ 2 + d = 4 * a * c) : b = a ∨ a = c :=
  boundary_of_local hsf hd8 ha0 hba hac hdisc
    (fun q r hq hqne2 _hqa _hqd _h3 hqr hroot =>
      H q r hq (odd_of_ne_two hq hqne2) hqr hroot)

/-- The transport relation restricted to the sharp interval `3q² ≤ d` suffices. -/
def TransportSharp (d : ℕ) : Prop :=
  ∀ (q r : ℕ), q.Prime → q % 2 = 1 → ¬ q ∣ r → q ∣ r ^ 2 + d → 3 * q ^ 2 ≤ d →
    ∃ t k : ℕ, k ≠ 0 ∧ t ^ 2 + k ^ 2 * d = 4 * q ^ 2

/-- **PT5 boundary theorem, sharp form.**  Only the sharp-interval instances
`3q² ≤ d` of the transport relation are needed (this is the form PT5 actually
uses: when `3q² > d` the reduced-form analysis never reaches the relation). -/
theorem boundary_of_transport_sharp {d : ℕ} (hsf : Squarefree d) (hd8 : d % 8 = 3)
    (H : TransportSharp d) {a b c : ℕ} (ha0 : 0 < a) (hba : b ≤ a) (hac : a ≤ c)
    (hdisc : b ^ 2 + d = 4 * a * c) : b = a ∨ a = c :=
  boundary_of_local hsf hd8 ha0 hba hac hdisc
    (fun q r hq hqne2 _hqa _hqd h3 hqr hroot =>
      H q r hq (odd_of_ne_two hq hqne2) hqr hroot h3)

/-- PT5 restated: no strictly interior reduced triple of discriminant `-d`. -/
theorem no_strict_interior {d : ℕ} (hsf : Squarefree d) (hd8 : d % 8 = 3)
    (H : Transport d) {a b c : ℕ} (ha0 : 0 < a) (hba : b ≤ a) (hac : a ≤ c)
    (hdisc : b ^ 2 + d = 4 * a * c) : ¬ (b < a ∧ a < c) := by
  rintro ⟨h1, h2⟩
  rcases boundary_of_transport hsf hd8 H ha0 hba hac hdisc with h | h
  · omega
  · omega

/-! ## 6. The same statement in the `ℤ` language of `FormReduction.lean` -/

/-- `A343099FormReduction.Canonical` boundary theorem: with
`0 < a`, `-a < b ≤ a ≤ c` and discriminant `4ac - b² = d`,
squarefree `d ≡ 3 (mod 8)`,
one has `b = a` or `a = c`. -/
theorem canonical_boundary {d : ℕ} (hsf : Squarefree d) (hd8 : d % 8 = 3)
    (H : Transport d) {a b c : ℤ} (ha : 0 < a) (hab : -a < b) (hba : b ≤ a)
    (hac : a ≤ c) (hD : 4 * a * c - b ^ 2 = (d : ℤ)) : b = a ∨ a = c := by
  have hc0 : (0 : ℤ) < c := by linarith
  have hdiscZ : (b : ℤ) ^ 2 + (d : ℤ) = 4 * a * c := by linarith
  have hdiscN : b.natAbs ^ 2 + d = 4 * a.natAbs * c.natAbs := by
    have h : (((b.natAbs ^ 2 + d : ℕ)) : ℤ) = (((4 * a.natAbs * c.natAbs : ℕ)) : ℤ) := by
      push_cast
      rw [sq_abs b, abs_of_pos ha, abs_of_pos hc0]
      linarith
    exact_mod_cast h
  have hA0 : 0 < a.natAbs := by
    have h : (0 : ℤ) < (a.natAbs : ℤ) := by
      rw [Int.natAbs_of_nonneg (le_of_lt ha)]
      exact ha
    exact_mod_cast h
  have hBA : b.natAbs ≤ a.natAbs :=
    Int.natAbs_le_iff_sq_le.mpr (by nlinarith)
  have hAC : a.natAbs ≤ c.natAbs :=
    Int.natAbs_le_iff_sq_le.mpr (by nlinarith)
  rcases boundary_of_transport hsf hd8 H hA0 hBA hAC hdiscN with h | h
  · have h2 : b.natAbs = a.natAbs := h
    rcases Int.natAbs_eq_natAbs_iff.mp h2 with h3 | h3
    · exact Or.inl h3
    · exact absurd h3 (by linarith)
  · have h2 : a.natAbs = c.natAbs := h
    rcases Int.natAbs_eq_natAbs_iff.mp h2 with h3 | h3
    · exact Or.inr h3
    · exact absurd h3 (by linarith)


/-! ## 6b. Corollary in the exact `reducedForms` language of `FormReduction.lean` -/

/-- Copy of `A343099FormReduction.Form`. -/
abbrev Form := ℤ × ℤ × ℤ

/-- Copy of `A343099FormReduction.D`. -/
def D (a b c : ℤ) : ℤ := 4 * a * c - b ^ 2

/-- Copy of `A343099FormReduction.reducedForms` (the finite set used by the
erdos-code `Cutoff.h` count). -/
def reducedForms (d : ℕ) : Finset Form :=
  ((Finset.Icc (1 : ℤ) (d : ℤ)) ×ˢ
    ((Finset.Icc (-(d : ℤ)) (d : ℤ)) ×ˢ Finset.Icc (1 : ℤ) (d : ℤ))).filter
      (fun f =>
        let a := f.1
        let b := f.2.1
        let c := f.2.2
        (-a < b ∧ b ≤ a ∧ a ≤ c ∧ (a = c → 0 ≤ b) ∧
        4*a*c - b^2 = (d : ℤ) ∧
        Nat.gcd a.natAbs (Nat.gcd b.natAbs c.natAbs) = 1))

/-- **No strictly interior reduced form** in the exact finite language of the
erdos-code consumer: every `F ∈ reducedForms d` is on the boundary.  This is the
input that `SquarefreeBoundary.upper_count_forces_no_interior` consumes. -/
theorem reducedForms_boundary {d : ℕ} (hsf : Squarefree d) (hd8 : d % 8 = 3)
    (H : Transport d) {F : Form} (hF : F ∈ reducedForms d) :
    F.2.1 = F.1 ∨ F.1 = F.2.2 := by
  have hmem := (Finset.mem_filter.mp hF).1
  have hP := (Finset.mem_filter.mp hF).2
  rw [Finset.mem_product, Finset.mem_product] at hmem
  obtain ⟨h1, h2, h3⟩ := hmem
  have hpos : 0 < F.1 := by
    have := (Finset.mem_Icc.mp h1).1
    omega
  obtain ⟨hab, hba, hac, _hnc, hD, _hgcd⟩ := hP
  exact canonical_boundary hsf hd8 H hpos hab hba hac hD


/-- **Directly consumable form.**  There is no strictly interior element of
`reducedForms d`: this is the negation of the hypothesis of
`A343099.SquarefreeBoundary.upper_count_forces_no_interior`, so with the merged
`FactorPairCount` material it gives `Cutoff.h d ≤ 2^(ω(d)-1)` without Gauss and
without a class group. -/
theorem no_interior_reducedForms {d : ℕ} (hsf : Squarefree d) (hd8 : d % 8 = 3)
    (H : Transport d) {a b c : ℤ} (hf : (a, b, c) ∈ reducedForms d) :
    ¬ (b < a ∧ a < c) := by
  rintro ⟨h1, h2⟩
  have hb : b = a ∨ a = c := reducedForms_boundary hsf hd8 H hf
  rcases hb with h | h <;> omega

/-! ## 6c. Sharp form of the hypothesis: only a perfect square is needed -/

/-- In the sharp interval `3q² ≤ d` (with `d > 0`, `q` prime) the transport
relation collapses to `t² + d = 4q²`: the coefficient `k` is forced to `1`.  So
`TransportSharp` is *equivalent* to the purely quadratic condition
"`4q² - d` is a square" at every odd split prime in the sharp interval. -/
theorem transportSharp_iff_sq {d : ℕ} :
    TransportSharp d ↔
      ∀ (q r : ℕ), q.Prime → q % 2 = 1 → ¬ q ∣ r → q ∣ r ^ 2 + d → 3 * q ^ 2 ≤ d →
        ∃ t : ℕ, t ^ 2 + d = 4 * q ^ 2 := by
  constructor
  · rintro H q r hq hqo hqr hroot h3
    obtain ⟨t, k, hk, hrel⟩ := H q r hq hqo hqr hroot h3
    exact ⟨t, t_sq_eq (k_sq_eq_one hq.pos h3 hk hrel) hrel⟩
  · rintro H q r hq hqo hqr hroot h3
    obtain ⟨t, ht⟩ := H q r hq hqo hqr hroot h3
    exact ⟨t, 1, one_ne_zero, by simpa using ht⟩

/-- Adverse control, compiled: the transport hypothesis is *false* for `d = 59`,
a squarefree `d ≡ 3 (mod 8)` that is not bad.  Witness: `q = 3` splits `-59`
(`1² + 59 = 60 = 3·20`) while `4q² = 36 < 59`, so `t² + k²·59 = 36` has no
solution with `k ≠ 0`.  (`59 = 1² + 3² + 7²`, and `[3, ±1, 5]` are strictly
interior reduced forms of discriminant `-59`, so the boundary conclusion fails
here too.) -/
theorem transportInt_false_fiftynine : ¬ TransportInt 59 := by
  intro H
  obtain ⟨t, k, hk, hrel⟩ := H 3 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have hk1 : (1 : ℤ) ≤ k ^ 2 := by
    have h := Int.one_le_abs hk
    nlinarith [sq_abs k]
  have ht2 : (0 : ℤ) ≤ t ^ 2 := sq_nonneg t
  norm_num at hrel
  nlinarith

/-! ## 7. Axiom audit -/

#print axioms A343099.PT5.le_four_sq
#print axioms A343099.PT5.k_sq_eq_one
#print axioms A343099.PT5.t_sq_eq
#print axioms A343099.PT5.t_lt
#print axioms A343099.PT5.noSmallSplit_of_transport
#print axioms A343099.PT5.noSmallSplit_of_transportInt
#print axioms A343099.PT5.odd_mid
#print axioms A343099.PT5.odd_left
#print axioms A343099.PT5.sq_eq_of_prime_dvd_diff
#print axioms A343099.PT5.boundary_of_local
#print axioms A343099.PT5.boundary_of_transport
#print axioms A343099.PT5.boundary_of_transport_sharp
#print axioms A343099.PT5.no_strict_interior
#print axioms A343099.PT5.canonical_boundary
#print axioms A343099.PT5.reducedForms_boundary
#print axioms A343099.PT5.no_interior_reducedForms
#print axioms A343099.PT5.transportSharp_iff_sq
#print axioms A343099.PT5.transportInt_false_fiftynine

end A343099.PT5

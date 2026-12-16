import Mathlib

/-!
# Erdős Problem 935, part (i) for ℓ = 1 and ℓ = 2, from Alpöge's abc statement

The hypothesis is `AbcStatement.AbcInequality`, copied verbatim from Levent Alpöge's
`statements_only/AbcInequalityRationals.lean` (7 Dec 2026). The conclusion is stated exactly as
`Erdos935.erdos_935.parts.i` in google-deepmind/formal-conjectures, restricted to ℓ = 1, 2, with
`Erdos367.B` copied verbatim.
-/

open Filter Real

namespace AbcStatement

def naturalRadical (m : ℕ) : ℕ := ∏ p ∈ m.primeFactors, p

def NaturalInequalityAt (ε K : ℝ) : Prop :=
  ∀ a b c : ℕ, 0 < a → 0 < b → a.Coprime b → a + b = c →
    (c : ℝ) ≤ K * (naturalRadical (a * b * c) : ℝ) ^ (1 + ε)

def tower : ℕ → ℕ → ℕ
  | 0, x => x
  | h + 1, x => 2 ^ tower h x

/-- Alpöge's statement, verbatim (renamed from `AbcInequality`). -/
def AbcInequalityAlpoge : Prop :=
  ∀ n : ℕ, NaturalInequalityAt (1 / (n + 1)) (tower 3 (12 * n + 90) : ℕ)

/-- Qualitative abc: Alpöge's inequality with *some* positive constant in place of the tower.
Every result below uses only this. It follows from Alpöge's statement (`AbcInequality.of_alpoge`)
and from OpenAI's proved theorem `OAI.NumberTheory.ABC.abc.variants.lt_constant_mul`
(see `MarkPort.Unconditional`). -/
def AbcInequality : Prop :=
  ∀ n : ℕ, ∃ T : ℕ, 0 < T ∧ NaturalInequalityAt (1 / (n + 1)) (T : ℕ)

end AbcStatement

namespace Erdos367

def B (r n : ℕ) : ℕ :=
  ∏ i ∈ n.factorization.support with r ≤ n.factorization i, i ^ n.factorization i

end Erdos367

namespace Erdos935Abc

open AbcStatement

/-! ### Arithmetic: `rad(M)^2 * Q₂(M) ≤ M^2` -/

lemma rad_sq_mul_B_le (M : ℕ) (hM : M ≠ 0) :
    naturalRadical M ^ 2 * Erdos367.B 2 M ≤ M ^ 2 := by
  have hsupp : M.factorization.support = M.primeFactors := Nat.support_factorization M
  have hM' : M = ∏ p ∈ M.primeFactors, p ^ M.factorization p := by
    conv_lhs => rw [← Nat.prod_factorization_pow_eq_self hM]
    rw [Finsupp.prod, hsupp]
  have hB : Erdos367.B 2 M =
      ∏ p ∈ M.primeFactors, (if 2 ≤ M.factorization p then p ^ M.factorization p else 1) := by
    unfold Erdos367.B
    rw [Finset.prod_filter, hsupp]
  rw [hB, naturalRadical, ← Finset.prod_pow, ← Finset.prod_mul_distrib]
  conv_rhs => rw [hM', ← Finset.prod_pow]
  apply Finset.prod_le_prod'
  intro p hp
  have hpp : p.Prime := Nat.prime_of_mem_primeFactors hp
  have hp1 : 1 ≤ p := hpp.one_lt.le
  have he : 1 ≤ M.factorization p := by
    have := (Nat.mem_primeFactors.mp hp)
    exact (hpp.dvd_iff_one_le_factorization hM).mp this.2.1
  split_ifs with h2
  · rw [← pow_add, ← pow_mul]
    exact Nat.pow_le_pow_right hp1 (by omega)
  · have : M.factorization p = 1 := by omega
    rw [this]; simp

/-! ### Radicals of the abc triples -/

lemma primeFactors_eq_of_same {x y : ℕ} (h : x.primeFactors = y.primeFactors) :
    naturalRadical x = naturalRadical y := by
  simp [naturalRadical, h]

lemma naturalRadical_pos (m : ℕ) : 0 < naturalRadical m := by
  unfold naturalRadical
  exact Finset.prod_pos (fun p hp => (Nat.prime_of_mem_primeFactors hp).pos)

/-! ### The analytic step

If `c ≤ K * R^(1+δ)` (abc), `R^2 * Q ≤ M^2` (arithmetic), `1 ≤ c`, `M^2 ≤ c^A`, then
`Q^(1+δ) ≤ K^2 * c^((1+δ)*A - 2)`. -/

lemma key_bound {c R Q M K δ A : ℝ} (hc : 1 ≤ c) (hR : 1 ≤ R) (hQ : 0 ≤ Q) (hK : 0 < K)
    (hδ : 0 < δ) (habc : c ≤ K * R ^ (1 + δ)) (harith : R ^ 2 * Q ≤ M ^ 2)
    (hM : M ^ 2 ≤ c ^ A) (_hM0 : 0 ≤ M) :
    Q ^ (1 + δ) * c ^ (2 : ℝ) ≤ K ^ (2 : ℝ) * c ^ ((1 + δ) * A) := by
  have ht : 0 < 1 + δ := by linarith
  have hR0 : 0 < R := by linarith
  -- (R^2 Q)^(1+δ) ≤ (M^2)^(1+δ) ≤ c^(A(1+δ))
  have h1 : (R ^ 2 * Q) ^ (1 + δ) ≤ c ^ ((1 + δ) * A) := by
    calc (R ^ 2 * Q) ^ (1 + δ) ≤ (M ^ 2) ^ (1 + δ) :=
          Real.rpow_le_rpow (by positivity) harith ht.le
      _ ≤ (c ^ A) ^ (1 + δ) := Real.rpow_le_rpow (by positivity) hM ht.le
      _ = c ^ ((1 + δ) * A) := by rw [← Real.rpow_mul (by linarith)]; ring_nf
  -- c^2 ≤ K^2 R^(2(1+δ))
  have h2 : c ^ (2 : ℝ) ≤ K ^ (2 : ℝ) * (R ^ (1 + δ)) ^ (2 : ℝ) := by
    rw [← Real.mul_rpow hK.le (by positivity)]
    exact Real.rpow_le_rpow (by linarith) habc (by norm_num)
  have h3 : (R ^ 2 * Q) ^ (1 + δ) = (R ^ (1 + δ)) ^ (2 : ℝ) * Q ^ (1 + δ) := by
    rw [Real.mul_rpow (by positivity) hQ]
    congr 1
    rw [← Real.rpow_natCast, ← Real.rpow_mul hR0.le, ← Real.rpow_mul hR0.le]
    ring_nf
  calc Q ^ (1 + δ) * c ^ (2 : ℝ)
      ≤ Q ^ (1 + δ) * (K ^ (2 : ℝ) * (R ^ (1 + δ)) ^ (2 : ℝ)) :=
        mul_le_mul_of_nonneg_left h2 (by positivity)
    _ = K ^ (2 : ℝ) * (R ^ 2 * Q) ^ (1 + δ) := by rw [h3]; ring
    _ ≤ K ^ (2 : ℝ) * c ^ ((1 + δ) * A) :=
        mul_le_mul_of_nonneg_left h1 (by positivity)

/-- The real-variable core. `x = n + 1`, `k ∈ {1,2}` is the degree of `c = x^k`,
`t = 1 + δ` is the abc exponent. -/
lemma final_real {Q R x n K t ε E : ℝ} {k : ℕ} (hn : 1 ≤ n) (hx1 : 1 ≤ x) (hx : x ≤ 2 * n)
    (hR : 1 ≤ R) (hQ : 0 ≤ Q) (hK : 0 < K) (ht : 1 ≤ t) (hk : k ≤ 2) (hε : 0 < ε)
    (hδ : 4 * (t - 1) ≤ ε / 2) (hE : E = (2 * k + 2) * t - 2 * k)
    (habc : x ^ k ≤ K * R ^ t) (harith : R ^ 2 * Q ≤ x ^ (2 * k + 2))
    (hbig : K ^ 2 * 2 ^ E < n ^ (ε / 2)) :
    Q < n ^ (2 + ε) := by
  have hR0 : 0 < R := by linarith
  have hx0 : 0 < x := by linarith
  have hn0 : 0 < n := by linarith
  have ht0 : 0 < t := by linarith
  have hkr : (k : ℝ) ≤ 2 := by exact_mod_cast hk
  have hk0 : (0 : ℝ) ≤ k := Nat.cast_nonneg k
  have hE0 : 0 ≤ E := by rw [hE]; nlinarith
  -- s1
  have s1 : (R ^ 2 * Q) ^ t ≤ x ^ ((2 * k + 2) * t) := by
    calc (R ^ 2 * Q) ^ t ≤ (x ^ (2 * k + 2)) ^ t :=
          Real.rpow_le_rpow (by positivity) harith ht0.le
      _ = x ^ ((2 * k + 2) * t) := by
          rw [← Real.rpow_natCast, ← Real.rpow_mul hx0.le]; push_cast; ring_nf
  -- s2
  have s2 : x ^ (2 * (k : ℝ)) ≤ K ^ 2 * (R ^ 2) ^ t := by
    have h := pow_le_pow_left₀ (by positivity) habc 2
    calc x ^ (2 * (k : ℝ)) = (x ^ k) ^ 2 := by
          rw [← Real.rpow_natCast x k, ← Real.rpow_natCast, ← Real.rpow_mul hx0.le]; push_cast; ring_nf
      _ ≤ (K * R ^ t) ^ 2 := h
      _ = K ^ 2 * (R ^ 2) ^ t := by
          rw [mul_pow, ← Real.rpow_natCast (R ^ t), ← Real.rpow_mul hR0.le,
            ← Real.rpow_natCast R 2, ← Real.rpow_mul hR0.le]; push_cast; ring_nf
  -- s3, s4
  have s4 : Q ^ t ≤ K ^ 2 * x ^ E := by
    have hxk : 0 < x ^ (2 * (k : ℝ)) := by positivity
    have h3 : Q ^ t * x ^ (2 * (k : ℝ)) ≤ K ^ 2 * x ^ ((2 * k + 2) * t) := by
      calc Q ^ t * x ^ (2 * (k : ℝ)) ≤ Q ^ t * (K ^ 2 * (R ^ 2) ^ t) :=
            mul_le_mul_of_nonneg_left s2 (by positivity)
        _ = K ^ 2 * (R ^ 2 * Q) ^ t := by
            rw [Real.mul_rpow (by positivity) hQ]; ring
        _ ≤ K ^ 2 * x ^ ((2 * k + 2) * t) := mul_le_mul_of_nonneg_left s1 (by positivity)
    have hsplit : x ^ ((2 * k + 2) * t) = x ^ E * x ^ (2 * (k : ℝ)) := by
      rw [← Real.rpow_add hx0, hE]; ring_nf
    rw [hsplit, ← mul_assoc] at h3
    exact le_of_mul_le_mul_right h3 hxk
  by_contra hge
  push Not at hge
  -- s5
  have s5 : n ^ ((2 + ε) * t) ≤ Q ^ t := by
    rw [Real.rpow_mul hn0.le]
    exact Real.rpow_le_rpow (by positivity) hge ht0.le
  -- s6
  have s6 : x ^ E ≤ 2 ^ E * n ^ E := by
    rw [← Real.mul_rpow (by norm_num) hn0.le]
    exact Real.rpow_le_rpow hx0.le hx hE0
  -- s7
  have s7 : n ^ ((2 + ε) * t) ≤ (K ^ 2 * 2 ^ E) * n ^ E := by
    calc n ^ ((2 + ε) * t) ≤ Q ^ t := s5
      _ ≤ K ^ 2 * x ^ E := s4
      _ ≤ K ^ 2 * (2 ^ E * n ^ E) := mul_le_mul_of_nonneg_left s6 (by positivity)
      _ = (K ^ 2 * 2 ^ E) * n ^ E := by ring
  have hnE : 0 < n ^ E := by positivity
  have s7' : n ^ ((2 + ε) * t - E) ≤ K ^ 2 * 2 ^ E := by
    rw [Real.rpow_sub hn0]
    rw [div_le_iff₀ hnE]; exact s7
  -- s8
  have s8 : ε / 2 ≤ (2 + ε) * t - E := by
    rw [hE]; nlinarith
  have s9 : n ^ (ε / 2) ≤ n ^ ((2 + ε) * t - E) := Real.rpow_le_rpow_of_exponent_le hn s8
  linarith

/-! ### Assembly -/

lemma tower_succ_pos (h x : ℕ) : 0 < tower (h + 1) x := by
  show 0 < 2 ^ tower h x
  exact Nat.two_pow_pos _

lemma prod_Icc_one (n : ℕ) : ∏ m ∈ Finset.Icc n (n + 1), m = n * (n + 1) := by
  rw [show Finset.Icc n (n + 1) = {n, n + 1} by ext; simp; omega]
  rw [Finset.prod_pair (by omega)]

lemma prod_Icc_two (n : ℕ) : ∏ m ∈ Finset.Icc n (n + 2), m = n * (n + 1) * (n + 2) := by
  rw [show Finset.Icc n (n + 2) = {n, n + 1, n + 2} by ext; simp; omega]
  rw [Finset.prod_insert (by simp), Finset.prod_pair (by omega)]; ring

/-- Generic step: an abc triple `a + 1 = c`, `c = (n+1)^k`, with the same prime factors as `M`,
and `M ≤ (n+1)^(k+1)`, gives `Q₂(M) < n^(2+ε)` eventually. -/
theorem eventually_of_triple (h : AbcInequality) (ε : ℝ) (hε : 0 < ε) (k : ℕ) (hk : k ≤ 2)
    (M a : ℕ → ℕ)
    (hM0 : ∀ n, 1 ≤ n → M n ≠ 0)
    (ha0 : ∀ n, 1 ≤ n → 0 < a n)
    (hac : ∀ n, a n + 1 = (n + 1) ^ k)
    (hpf : ∀ n, 1 ≤ n → (a n * 1 * (n + 1) ^ k).primeFactors = (M n).primeFactors)
    (hMle : ∀ n, M n ≤ (n + 1) ^ (k + 1)) :
    ∀ᶠ n : ℕ in atTop, ((Erdos367.B 2 (M n) : ℕ) : ℝ) < (n : ℝ) ^ (2 + ε) := by
  obtain ⟨N, hN⟩ := exists_nat_one_div_lt (show 0 < ε / 8 by positivity)
  set δ : ℝ := 1 / ((N : ℝ) + 1) with hδdef
  have hδ0 : 0 < δ := by positivity
  obtain ⟨T, hTpos, hab⟩ := h N
  obtain ⟨K, hKdef⟩ : ∃ K : ℝ, K = (T : ℝ) := ⟨_, rfl⟩
  have hK1 : 1 ≤ K := by rw [hKdef]; exact_mod_cast hTpos
  set t : ℝ := 1 + δ
  set E : ℝ := (2 * k + 2) * t - 2 * k
  have hlim : Tendsto (fun n : ℕ => (n : ℝ) ^ (ε / 2)) atTop atTop :=
    (tendsto_rpow_atTop (by positivity)).comp tendsto_natCast_atTop_atTop
  filter_upwards [hlim.eventually_gt_atTop (K ^ 2 * 2 ^ E), eventually_ge_atTop 1]
    with n hbig hn1
  have hn1r : (1 : ℝ) ≤ n := by exact_mod_cast hn1
  -- abc
  have habc := hab (a n) 1 ((n + 1) ^ k) (ha0 n hn1) one_pos (Nat.coprime_one_right _) (hac n)
  rw [primeFactors_eq_of_same (hpf n hn1)] at habc
  obtain ⟨R, hRdef⟩ : ∃ R : ℝ, R = (naturalRadical (M n) : ℝ) := ⟨_, rfl⟩
  have hR1 : 1 ≤ R := by rw [hRdef]; exact_mod_cast naturalRadical_pos (M n)
  -- arithmetic
  have harithN := rad_sq_mul_B_le (M n) (hM0 n hn1)
  have hMleR : ((M n : ℕ) : ℝ) ≤ ((n : ℝ) + 1) ^ (k + 1) := by exact_mod_cast hMle n
  have harith : R ^ 2 * (Erdos367.B 2 (M n) : ℝ) ≤ ((n : ℝ) + 1) ^ (2 * k + 2) := by
    have h1 : R ^ 2 * (Erdos367.B 2 (M n) : ℝ) ≤ ((M n : ℕ) : ℝ) ^ 2 := by
      rw [hRdef]; exact_mod_cast harithN
    calc R ^ 2 * (Erdos367.B 2 (M n) : ℝ) ≤ ((M n : ℕ) : ℝ) ^ 2 := h1
      _ ≤ (((n : ℝ) + 1) ^ (k + 1)) ^ 2 := pow_le_pow_left₀ (by positivity) hMleR 2
      _ = ((n : ℝ) + 1) ^ (2 * k + 2) := by rw [← pow_mul]; ring_nf
  have habc' : ((n : ℝ) + 1) ^ k ≤ K * R ^ t := by
    have e1 : (((n + 1) ^ k : ℕ) : ℝ) = ((n : ℝ) + 1) ^ k := by push_cast; ring
    rw [e1, ← hKdef, ← hRdef] at habc
    exact habc
  refine final_real (x := (n : ℝ) + 1) (k := k) (t := t) (E := E) hn1r (by linarith) (by linarith)
    hR1 (by positivity) (by linarith) (by simp [t]; linarith) hk hε ?_ rfl habc' harith hbig
  have : δ < ε / 8 := by simpa [hδdef] using hN
  simp only [t]; linarith

/-- **Erdős 935, part (i), ℓ = 1 and ℓ = 2, from Alpöge's abc statement.** Stated exactly as
`Erdos935.erdos_935.parts.i` in formal-conjectures, restricted to `ℓ ≤ 2`. -/
theorem erdos_935_parts_i_of_abc_le_two (h : AbcInequality) :
    ∀ ε : ℝ, 0 < ε → ∀ ℓ : ℕ, 1 ≤ ℓ → ℓ ≤ 2 → ∀ᶠ n : ℕ in atTop,
      ((Erdos367.B 2 (∏ m ∈ Finset.Icc n (n + ℓ), m) : ℕ) : ℝ) < (n : ℝ) ^ (2 + ε) := by
  intro ε hε ℓ hℓ1 hℓ2
  interval_cases ℓ
  · -- ℓ = 1: n + 1 = n + 1
    have := eventually_of_triple h ε hε 1 (by norm_num) (fun n => n * (n + 1)) (fun n => n)
      (fun n hn => by positivity) (fun n hn => by omega) (fun n => by ring)
      (fun n hn => by simp)
      (fun n => by
        calc n * (n + 1) ≤ (n + 1) * (n + 1) := Nat.mul_le_mul_right _ (Nat.le_succ n)
          _ = (n + 1) ^ (1 + 1) := by ring)
    simpa [prod_Icc_one] using this
  · -- ℓ = 2: n(n+2) + 1 = (n+1)^2
    have := eventually_of_triple h ε hε 2 (by norm_num) (fun n => n * (n + 1) * (n + 2))
      (fun n => n * (n + 2))
      (fun n hn => by positivity) (fun n hn => by positivity) (fun n => by ring)
      (fun n hn => by
        have h1 : n ≠ 0 := by omega
        rw [mul_one, Nat.primeFactors_mul (by positivity) (by positivity),
          Nat.primeFactors_mul (by positivity) (by positivity),
          Nat.primeFactors_mul (by positivity) (by positivity),
          Nat.primeFactors_mul (by positivity) (by positivity),
          Nat.primeFactors_pow _ (by norm_num)]
        ext p; simp; tauto)
      (fun n => by
        calc n * (n + 1) * (n + 2) = n * (n + 2) * (n + 1) := by ring
          _ ≤ (n * (n + 2) + 1) * (n + 1) := Nat.mul_le_mul_right _ (Nat.le_succ _)
          _ = (n + 1) ^ (2 + 1) := by ring)
    simpa [prod_Icc_two] using this

end Erdos935Abc


namespace AbcStatement

/-- Alpöge's explicit statement implies the qualitative one. -/
theorem AbcInequality.of_alpoge (h : AbcInequalityAlpoge) : AbcInequality :=
  fun n => ⟨tower 3 (12 * n + 90), Erdos935Abc.tower_succ_pos 2 _, h n⟩

end AbcStatement

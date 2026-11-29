import A343099.GaussFamilies
import A343099.ExceptionCounts
import A343099.GaussThreeSquare

/-!
# A343099 / m5 (direction d7): one-sided Gauss on the actual candidate population

Obligation (5) of the closure routes is *full* Gauss: for `n ≡ 3 (mod 8)`, `n > 3`,
one primitive three-square representation of `n` per reduced primitive form of
discriminant `-n`, i.e. `24 * hPrim n ≤ r3prim n` (`A343099.OneSidedGauss`).  The
general statement is the classical `r₃(n) = 24 h(-n)` and is **not** proved here.

What is proved here, unconditionally and without any Gauss correspondence, any
external supplier and any `native_decide`, is the same inequality **on the whole
candidate population** `{11, 19, 27, 43, 51, 67, 99, 123, 163, 187, 267, 627}`,
including the two non-fundamental discriminants `-27` and `-99` (`n ≡ 3 (mod 8)`
makes `-n ≡ 1 (mod 4)`, so `-n` is fundamental exactly when `n` is squarefree;
`27 = 3³` and `99 = 9·11` are the only non-squarefree members of the list, proved
at `not_squarefree_27` and `not_squarefree_99`).  Non-fundamental discriminant is
precisely where the classical correspondence carries the extra
conductor/ambiguous-class content.

The mechanism is not sampling:

* the `24` sign/rotation images of one primitive representation of `n` are
  pairwise distinct (`A343099Audit.fam_inj`, `A343099Audit.famSet_card`) and are
  again primitive representations of `n` (`A343099Audit.fam_prim`), so `k`
  representations with pairwise disjoint `24`-families force `24 * k ≤ r3prim n`
  (`count_mul_le_fin` below);
* for each candidate `d` we exhibit exactly `hPrim d` representations with
  pairwise disjoint families.  Every membership/disjointness claim is a closed
  arithmetic goal discharged by the kernel, and `hPrim d` is the already
  kernel-computed reduced-form count (`A343099.ExceptionCounts.hPrim_eq_pair_card`).

Consequence (`hPrim_upper_of_classification`): the bad-case upper bound
`hPrim d ≤ 2^(ω d - 1)` that the project currently obtains from `OneSidedGauss`
via `A343099.hPrim_upper_of_bad` follows from the bad-form classification
`Bad d → d ∈ exceptions` *alone* — the Gauss input is not needed on that route.
-/

namespace A343099Candidate

open Finset

/-- The vector `(a,b,c)` as a function `Fin 3 → ℤ`. -/
def vec (a b c : ℤ) : Fin 3 → ℤ := ![a, b, c]

@[simp] lemma vec_zero (a b c : ℤ) : vec a b c 0 = a := rfl
@[simp] lemma vec_one (a b c : ℤ) : vec a b c 1 = b := rfl
@[simp] lemma vec_two (a b c : ℤ) : vec a b c 2 = c := rfl

lemma abs_le_of_sq_le {x : ℤ} {n : ℕ} (h : x ^ 2 ≤ (n : ℤ)) : |x| ≤ (n : ℤ) := by
  have hx : (0 : ℤ) ≤ |x| := abs_nonneg x
  have hsq : |x| ^ 2 = x ^ 2 := sq_abs x
  rcases eq_or_lt_of_le hx with h0 | h0
  · rw [← h0]; exact Int.natCast_nonneg n
  · have h1 : (1 : ℤ) ≤ |x| := h0
    have hprod : (0 : ℤ) ≤ |x| * (|x| - 1) := mul_nonneg hx (by linarith)
    have hge : |x| ≤ |x| ^ 2 := by nlinarith
    have h2 : |x| ^ 2 ≤ (n : ℤ) := by rw [hsq]; exact h
    linarith

/-- Membership in `primRepTriples n` is primitivity plus the sum-of-squares
equation: the explicit finite box in the definition carries no extra content.
This is what makes the concrete certificates cheap to check. -/
theorem mem_primRepTriples_iff {n : ℕ} (_hn : 1 ≤ n) {t : ℤ × ℤ × ℤ} :
    t ∈ A343099Audit.primRepTriples n ↔
      t.1 ^ 2 + t.2.1 ^ 2 + t.2.2 ^ 2 = (n : ℤ) ∧
        Int.gcd t.1 (Int.gcd t.2.1 t.2.2) = 1 := by
  constructor
  · intro h
    exact ⟨A343099Audit.prim_sum_sq h, A343099Audit.prim_gcd h⟩
  · rintro ⟨hsum, hgcd⟩
    have h1 : t.1 ^ 2 ≤ (n : ℤ) := by nlinarith [sq_nonneg t.2.1, sq_nonneg t.2.2]
    have h2 : t.2.1 ^ 2 ≤ (n : ℤ) := by nlinarith [sq_nonneg t.1, sq_nonneg t.2.2]
    have h3 : t.2.2 ^ 2 ≤ (n : ℤ) := by nlinarith [sq_nonneg t.1, sq_nonneg t.2.1]
    have b1 := abs_le_of_sq_le h1
    have b2 := abs_le_of_sq_le h2
    have b3 := abs_le_of_sq_le h3
    simp only [A343099Audit.primRepTriples, mem_filter, mem_product, mem_Icc]
    exact ⟨⟨abs_le.mp b1, abs_le.mp b2, abs_le.mp b3⟩, hsum, hgcd⟩

/-- Box-free form of "`v` is a primitive representation of `n`". -/
def Good (n : ℕ) (v : Fin 3 → ℤ) : Prop :=
  v 0 ^ 2 + v 1 ^ 2 + v 2 ^ 2 = (n : ℤ) ∧
    Int.gcd (v 0) (Int.gcd (v 1) (v 2)) = 1

instance goodDecidable (n : ℕ) (v : Fin 3 → ℤ) : Decidable (Good n v) := by
  unfold Good
  infer_instance

instance goodDecidablePred (n : ℕ) : DecidablePred (Good n) := fun v => goodDecidable n v

lemma good_iff_mem {n : ℕ} (hn3 : 3 < n) {v : Fin 3 → ℤ} :
    Good n v ↔ A343099Audit.tripleOf v ∈ A343099Audit.primRepTriples n := by
  have hn1 : 1 ≤ n := by omega
  rw [mem_primRepTriples_iff hn1]
  simp [Good, A343099Audit.tripleOf]

/-- **Certificate counting lemma (no Gauss input).**  `k` primitive
representations of `n` (`n ≡ 3 (mod 8)`, `n > 3`) with pairwise disjoint
`24`-element sign/rotation families give `24 * k ≤ r3prim n`.  Freeness of the
family action and its closure are the only inputs. -/
theorem count_mul_le_fin {n : ℕ} (hn8 : n % 8 = 3) (hn3 : 3 < n) (k : ℕ)
    (v : Fin k → (Fin 3 → ℤ))
    (hgood : ∀ i, Good n (v i))
    (hdisj : ∀ i j, i ≠ j →
      Disjoint (A343099Audit.famSet (v i)) (A343099Audit.famSet (v j))) :
    24 * k ≤ A343099.r3prim n := by
  have hmem : ∀ i, A343099Audit.tripleOf (v i) ∈ A343099Audit.primRepTriples n :=
    fun i => (good_iff_mem hn3).mp (hgood i)
  have hPD : ((univ : Finset (Fin k)) : Set (Fin k)).PairwiseDisjoint
      (fun i => A343099Audit.famSet (v i)) :=
    fun i _ j _ hne => hdisj i j hne
  have hsub : ((univ : Finset (Fin k)).biUnion fun i =>
      A343099Audit.famSet (v i)) ⊆ A343099Audit.primRepTriples n := by
    intro x hx
    obtain ⟨i, -, hxi⟩ := mem_biUnion.mp hx
    obtain ⟨p, -, hp⟩ := mem_image.mp hxi
    obtain ⟨k', b⟩ := p
    rw [← hp]
    simpa using A343099Audit.fam_prim (hmem i) k' b
  have hcard : ∀ i ∈ (univ : Finset (Fin k)),
      (A343099Audit.famSet (v i)).card = 24 :=
    fun i _ => A343099Audit.famSet_card hn8 hn3 (hmem i)
  have hU := card_biUnion hPD
  have hU24 : ((univ : Finset (Fin k)).biUnion fun i =>
      A343099Audit.famSet (v i)).card = 24 * k := by
    rw [hU, sum_congr rfl hcard, sum_const, smul_eq_mul, card_univ, Fintype.card_fin,
      Nat.mul_comm]
  have h := card_le_card hsub
  rw [hU24] at h
  exact h

/-- The reduced-form count at the candidate integers, recomputed here so that the
file does not depend on the shape of the conjunction in
`A343099.ExceptionCounts.hPrim_values`. -/
theorem hPrim_val {n : ℕ} (hn1 : 1 ≤ n) (hn2 : n ≤ 627) {k : ℕ}
    (hk : (A343099.ExceptionCounts.pairBox.filter
      (fun p : ℤ × ℤ => A343099.ExceptionCounts.isRedPair n p.1 p.2)).card = k) :
    A343099.hPrim n = k := by
  rw [A343099.ExceptionCounts.hPrim_eq_pair_card hn1 hn2]
  exact hk

/-- `-27` is a non-fundamental discriminant: `27 = 3³` is not squarefree. -/
theorem not_squarefree_27 : ¬ Squarefree 27 := by
  intro h
  have h9 : (3 * 3 : ℕ) ∣ 27 := by norm_num
  have h1 : IsUnit 3 := h 3 h9
  rw [isUnit_iff_dvd_one] at h1
  omega

/-- `-99` is a non-fundamental discriminant: `99 = 9 · 11` is not squarefree. -/
theorem not_squarefree_99 : ¬ Squarefree 99 := by
  intro h
  have h9 : (3 * 3 : ℕ) ∣ 99 := by norm_num
  have h1 : IsUnit 3 := h 3 h9
  rw [isUnit_iff_dvd_one] at h1
  omega

/-! ## The twelve candidate certificates -/

theorem hPrim_11 : A343099.hPrim 11 = 1 :=
  hPrim_val (by norm_num) (by norm_num) (by decide)

set_option maxHeartbeats 1000000 in
theorem gauss_at_11 : 24 * A343099.hPrim 11 ≤ A343099.r3prim 11 := by
  have h := count_mul_le_fin (n := 11) (by decide) (by decide) 1
    (![vec 1 1 3] : Fin 1 → (Fin 3 → ℤ))
    (by intro i; fin_cases i <;> decide)
    (by
      intro i j hij
      fin_cases i <;> fin_cases j <;> first | exact absurd rfl hij | decide)
  rw [hPrim_11]
  exact h

theorem hPrim_19 : A343099.hPrim 19 = 1 :=
  hPrim_val (by norm_num) (by norm_num) (by decide)

set_option maxHeartbeats 1000000 in
theorem gauss_at_19 : 24 * A343099.hPrim 19 ≤ A343099.r3prim 19 := by
  have h := count_mul_le_fin (n := 19) (by decide) (by decide) 1
    (![vec 3 1 3] : Fin 1 → (Fin 3 → ℤ))
    (by intro i; fin_cases i <;> decide)
    (by
      intro i j hij
      fin_cases i <;> fin_cases j <;> first | exact absurd rfl hij | decide)
  rw [hPrim_19]
  exact h

theorem hPrim_27 : A343099.hPrim 27 = 1 :=
  hPrim_val (by norm_num) (by norm_num) (by decide)

set_option maxHeartbeats 1000000 in
theorem gauss_at_27 : 24 * A343099.hPrim 27 ≤ A343099.r3prim 27 := by
  have h := count_mul_le_fin (n := 27) (by decide) (by decide) 1
    (![vec 1 1 5] : Fin 1 → (Fin 3 → ℤ))
    (by intro i; fin_cases i <;> decide)
    (by
      intro i j hij
      fin_cases i <;> fin_cases j <;> first | exact absurd rfl hij | decide)
  rw [hPrim_27]
  exact h

theorem hPrim_43 : A343099.hPrim 43 = 1 :=
  hPrim_val (by norm_num) (by norm_num) (by decide)

set_option maxHeartbeats 1000000 in
theorem gauss_at_43 : 24 * A343099.hPrim 43 ≤ A343099.r3prim 43 := by
  have h := count_mul_le_fin (n := 43) (by decide) (by decide) 1
    (![vec 3 3 5] : Fin 1 → (Fin 3 → ℤ))
    (by intro i; fin_cases i <;> decide)
    (by
      intro i j hij
      fin_cases i <;> fin_cases j <;> first | exact absurd rfl hij | decide)
  rw [hPrim_43]
  exact h

theorem hPrim_51 : A343099.hPrim 51 = 2 :=
  hPrim_val (by norm_num) (by norm_num) (by decide)

set_option maxHeartbeats 1000000 in
theorem gauss_at_51 : 24 * A343099.hPrim 51 ≤ A343099.r3prim 51 := by
  have h := count_mul_le_fin (n := 51) (by decide) (by decide) 2
    (![vec 1 1 7, vec 5 1 5] : Fin 2 → (Fin 3 → ℤ))
    (by intro i; fin_cases i <;> decide)
    (by
      intro i j hij
      fin_cases i <;> fin_cases j <;> first | exact absurd rfl hij | decide)
  rw [hPrim_51]
  exact h

theorem hPrim_67 : A343099.hPrim 67 = 1 :=
  hPrim_val (by norm_num) (by norm_num) (by decide)

set_option maxHeartbeats 1000000 in
theorem gauss_at_67 : 24 * A343099.hPrim 67 ≤ A343099.r3prim 67 := by
  have h := count_mul_le_fin (n := 67) (by decide) (by decide) 1
    (![vec 3 3 7] : Fin 1 → (Fin 3 → ℤ))
    (by intro i; fin_cases i <;> decide)
    (by
      intro i j hij
      fin_cases i <;> fin_cases j <;> first | exact absurd rfl hij | decide)
  rw [hPrim_67]
  exact h

theorem hPrim_99 : A343099.hPrim 99 = 2 :=
  hPrim_val (by norm_num) (by norm_num) (by decide)

set_option maxHeartbeats 1000000 in
theorem gauss_at_99 : 24 * A343099.hPrim 99 ≤ A343099.r3prim 99 := by
  have h := count_mul_le_fin (n := 99) (by decide) (by decide) 2
    (![vec 5 5 7, vec 7 1 7] : Fin 2 → (Fin 3 → ℤ))
    (by intro i; fin_cases i <;> decide)
    (by
      intro i j hij
      fin_cases i <;> fin_cases j <;> first | exact absurd rfl hij | decide)
  rw [hPrim_99]
  exact h

theorem hPrim_123 : A343099.hPrim 123 = 2 :=
  hPrim_val (by norm_num) (by norm_num) (by decide)

set_option maxHeartbeats 1000000 in
theorem gauss_at_123 : 24 * A343099.hPrim 123 ≤ A343099.r3prim 123 := by
  have h := count_mul_le_fin (n := 123) (by decide) (by decide) 2
    (![vec 1 1 11, vec 7 5 7] : Fin 2 → (Fin 3 → ℤ))
    (by intro i; fin_cases i <;> decide)
    (by
      intro i j hij
      fin_cases i <;> fin_cases j <;> first | exact absurd rfl hij | decide)
  rw [hPrim_123]
  exact h

theorem hPrim_163 : A343099.hPrim 163 = 1 :=
  hPrim_val (by norm_num) (by norm_num) (by decide)

set_option maxHeartbeats 1000000 in
theorem gauss_at_163 : 24 * A343099.hPrim 163 ≤ A343099.r3prim 163 := by
  have h := count_mul_le_fin (n := 163) (by decide) (by decide) 1
    (![vec 9 1 9] : Fin 1 → (Fin 3 → ℤ))
    (by intro i; fin_cases i <;> decide)
    (by
      intro i j hij
      fin_cases i <;> fin_cases j <;> first | exact absurd rfl hij | decide)
  rw [hPrim_163]
  exact h

theorem hPrim_187 : A343099.hPrim 187 = 2 :=
  hPrim_val (by norm_num) (by norm_num) (by decide)

set_option maxHeartbeats 1000000 in
theorem gauss_at_187 : 24 * A343099.hPrim 187 ≤ A343099.r3prim 187 := by
  have h := count_mul_le_fin (n := 187) (by decide) (by decide) 2
    (![vec 3 3 13, vec 9 5 9] : Fin 2 → (Fin 3 → ℤ))
    (by intro i; fin_cases i <;> decide)
    (by
      intro i j hij
      fin_cases i <;> fin_cases j <;> first | exact absurd rfl hij | decide)
  rw [hPrim_187]
  exact h

theorem hPrim_267 : A343099.hPrim 267 = 2 :=
  hPrim_val (by norm_num) (by norm_num) (by decide)

set_option maxHeartbeats 1000000 in
theorem gauss_at_267 : 24 * A343099.hPrim 267 ≤ A343099.r3prim 267 := by
  have h := count_mul_le_fin (n := 267) (by decide) (by decide) 2
    (![vec 7 7 13, vec 11 5 11] : Fin 2 → (Fin 3 → ℤ))
    (by intro i; fin_cases i <;> decide)
    (by
      intro i j hij
      fin_cases i <;> fin_cases j <;> first | exact absurd rfl hij | decide)
  rw [hPrim_267]
  exact h

theorem hPrim_627 : A343099.hPrim 627 = 4 :=
  hPrim_val (by norm_num) (by norm_num) (by decide)

set_option maxHeartbeats 1000000 in
theorem gauss_at_627 : 24 * A343099.hPrim 627 ≤ A343099.r3prim 627 := by
  have h := count_mul_le_fin (n := 627) (by decide) (by decide) 4
    (![vec 1 1 25, vec 7 7 23, vec 13 13 17, vec 17 7 17] : Fin 4 → (Fin 3 → ℤ))
    (by intro i; fin_cases i <;> decide)
    (by
      intro i j hij
      fin_cases i <;> fin_cases j <;> first | exact absurd rfl hij | decide)
  rw [hPrim_627]
  exact h

/-- **One-sided Gauss on the actual candidate population**, unconditionally: for
every listed integer `d > 3` — in particular for the non-fundamental
discriminants `-27` and `-99` — there are at least `24 * hPrim d` primitive
three-square representations of `d`.  The certificates are sharp: the
`k` of each instance is exactly `hPrim d`, so no slack is used. -/
theorem candidate_oneSidedGauss {n : ℕ} (hn : n ∈ A343099.exceptions) (hn3 : 3 < n) :
    24 * A343099.hPrim n ≤ A343099.r3prim n := by
  rw [A343099.ExceptionCounts.mem_exceptions_iff] at hn
  rcases hn with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · omega
  · exact gauss_at_11
  · exact gauss_at_19
  · exact gauss_at_27
  · exact gauss_at_43
  · exact gauss_at_51
  · exact gauss_at_67
  · exact gauss_at_99
  · exact gauss_at_123
  · exact gauss_at_163
  · exact gauss_at_187
  · exact gauss_at_267
  · exact gauss_at_627

/-! ## Consumers: the bad case no longer needs `OneSidedGauss`

`A343099.GaussThreeSquare.oneSidedGauss_bad_iff` records that the project only
ever uses one-sided Gauss through its restriction to *bad* `n`.  Since
`A343099.ExceptionCounts.hPrim_eq_nCount_of_mem_exceptions` computes `hPrim` on
the listed integers, the bad-case upper bound follows from the bad-form
classification `Bad n → n ∈ exceptions` alone, with no Gauss input. -/

/-- Bad-restricted one-sided Gauss, from the bad-form classification. -/
theorem oneSidedGauss_bad_of_classification
    (hcls : ∀ n : ℕ, A343099.Bad n → n ∈ A343099.exceptions) :
    ∀ n : ℕ, A343099.Bad n → 3 < n → 24 * A343099.hPrim n ≤ A343099.r3prim n :=
  fun n hb hn3 => candidate_oneSidedGauss (hcls n hb) hn3

/-- The bad-case counting inequality `hPrim n ≤ nCount n`, from the classification
alone (no Gauss). -/
theorem hPrim_le_nCount_of_classification
    (hcls : ∀ n : ℕ, A343099.Bad n → n ∈ A343099.exceptions) :
    ∀ n : ℕ, A343099.Bad n → 3 < n → A343099.hPrim n ≤ A343099.Orbit.nCount n :=
  (A343099.oneSidedGauss_bad_iff).mp (oneSidedGauss_bad_of_classification hcls)

/-- **The bad-case reduced-form upper bound from the bad-form classification.**
This is the consumer `A343099.hPrim_upper_of_bad` with the `OneSidedGauss` input
removed. -/
theorem hPrim_upper_of_classification
    (hcls : ∀ n : ℕ, A343099.Bad n → n ∈ A343099.exceptions)
    {d : ℕ} (hbad : A343099.Bad d) (hd : 3 < d) :
    A343099.hPrim d ≤ 2 ^ (d.primeFactors.card - 1) := by
  have h2 : A343099.hPrim d ≤ A343099.Orbit.nCount d :=
    hPrim_le_nCount_of_classification hcls d hbad hd
  have h3 : A343099.Orbit.nCount d ≤ 2 ^ (d.primeFactors.card - 1) :=
    A343099.rootPairCountBound d hbad.1
  omega

/-! ## The residual obligation

The certificate method is complete *for a fixed `n`*: `k` vectors with pairwise
disjoint `24`-families already give `24 * k ≤ r3prim n`.  What is missing is a
uniform construction for arbitrary `n ≡ 3 (mod 8)`, i.e. the classical equality
`r3prim n = 24 * hPrim n`.  It is recorded below as the single remaining input. -/

/-- The residual statement: the classical Gauss three-square class-number identity
in the project's own concrete counts.  It is the only input of `OneSidedGauss`
that this file does not supply. -/
theorem residual_obligation (h : A343099.GaussThreeSquareIdentity) :
    ∀ n : ℕ, n % 8 = 3 → 3 < n → 24 * A343099.hPrim n ≤ A343099.r3prim n :=
  A343099.oneSidedGauss_of_gaussThreeSquareIdentity h

#print axioms A343099Candidate.count_mul_le_fin
#print axioms A343099Candidate.mem_primRepTriples_iff
#print axioms A343099Candidate.gauss_at_11
#print axioms A343099Candidate.gauss_at_27
#print axioms A343099Candidate.gauss_at_99
#print axioms A343099Candidate.gauss_at_123
#print axioms A343099Candidate.gauss_at_267
#print axioms A343099Candidate.gauss_at_627
#print axioms A343099Candidate.candidate_oneSidedGauss
#print axioms A343099Candidate.oneSidedGauss_bad_of_classification
#print axioms A343099Candidate.not_squarefree_27
#print axioms A343099Candidate.not_squarefree_99
#print axioms A343099Candidate.hPrim_le_nCount_of_classification
#print axioms A343099Candidate.hPrim_upper_of_classification
#print axioms A343099Candidate.residual_obligation


/-! ## Statement audit (kept for review) -/

#check @A343099Candidate.candidate_oneSidedGauss
#check @A343099Candidate.oneSidedGauss_bad_of_classification
#check @A343099Candidate.hPrim_le_nCount_of_classification
#check @A343099Candidate.hPrim_upper_of_classification
#check @A343099Candidate.count_mul_le_fin
#check @A343099Candidate.gauss_at_627

end A343099Candidate

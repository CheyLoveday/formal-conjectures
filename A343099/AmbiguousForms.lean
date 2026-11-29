import A343099.Structural

/-!
# A343099: the exact count of ambiguous reduced primitive forms of discriminant `-n`

For `n ≡ 3 (mod 8)` the reduced primitive positive definite forms `aX²+bXY+cY²`
of discriminant `-n` split into

* the *ambiguous* ones, where `|b| = a` or `a = c` (they lie on the boundary of
  the reduction domain and are fixed by the inverse-class involution
  `(a,b,c) ↦ (a,-b,c)`), and
* the *strictly interior* ones, where `|b| < a < c`.

The main result of this file is that the ambiguous forms are **exactly** the
`2^(ω(n)-1)` boundary forms `Boundary.gForm u v` attached to the coprime
factorisations `n = u*v`, `u ≤ v`.  Hence

`hPrim n = 2^(ω(n)-1) + #{F : F strictly interior}`,

so the upper bound `hPrim n ≤ 2^(ω(n)-1)` — and therefore the target statement of
the A343099 problem — is *equivalent* to the absence of strictly interior reduced
forms of discriminant `-n`.  (The lower bound `2^(ω(n)-1) ≤ hPrim n` is
`A343099.Boundary.boundaryFormLowerBound`.)

The classical content that is *not* proved here: for bad `n` there are no
strictly interior forms (equivalently Gauss's three-square class-number
inequality `24 * hPrim n ≤ r3prim n`, `A343099.OneSidedGauss`).
-/

namespace A343099.Ambig

open Finset

/-- First coefficient of a form triple (as a natural number). -/
def cA (F : ℤ × ℤ × ℤ) : ℕ := F.1.natAbs

/-- Middle coefficient of a form triple (as a natural number). -/
def cB (F : ℤ × ℤ × ℤ) : ℕ := F.2.1.natAbs

/-- Last coefficient of a form triple (as a natural number). -/
def cC (F : ℤ × ℤ × ℤ) : ℕ := F.2.2.natAbs

/-- Boundary (ambiguous) shape: `|b| = a` or `a = c`. -/
def Ambig (F : ℤ × ℤ × ℤ) : Prop := |F.2.1| = F.1 ∨ F.1 = F.2.2

/-- Strict interior shape: `|b| < a < c`. -/
def StrictInt (F : ℤ × ℤ × ℤ) : Prop := |F.2.1| < F.1 ∧ F.1 < F.2.2

instance ambigDec (F : ℤ × ℤ × ℤ) : Decidable (Ambig F) := by
  unfold Ambig; infer_instance

instance strictIntDec (F : ℤ × ℤ × ℤ) : Decidable (StrictInt F) := by
  unfold StrictInt; infer_instance

lemma odd_sq_mod_eight {B : ℕ} (h : B % 2 = 1) : B ^ 2 % 8 = 1 := by
  rw [Nat.pow_mod]
  have h8 : B % 8 < 8 := Nat.mod_lt _ (by norm_num)
  have h1 : B % 8 = 1 ∨ B % 8 = 3 ∨ B % 8 = 5 ∨ B % 8 = 7 := by omega
  rcases h1 with h1 | h1 | h1 | h1 <;> rw [h1] <;> norm_num

/-- The arithmetic package attached to a reduced primitive form of discriminant
`-n` for `n ≡ 3 (mod 8)`: the natural-number version `4AC = B² + n` of the
discriminant equation, `B ≤ A ≤ C`, oddness of `A,B,C`, and pairwise
coprimality. -/
structure Basic (n : ℕ) (F : ℤ × ℤ × ℤ) : Prop where
  Apos : 0 < cA F
  BleA : cB F ≤ cA F
  AleC : cA F ≤ cC F
  disc : 4 * cA F * cC F = cB F ^ 2 + n
  Aodd : Odd (cA F)
  Bodd : Odd (cB F)
  Codd : Odd (cC F)
  prim : Nat.gcd (Nat.gcd (cA F) (cB F)) (cC F) = 1
  Aint : (cA F : ℤ) = F.1
  Cint : (cC F : ℤ) = F.2.2
  Bint : (cB F : ℤ) = |F.2.1|

theorem basic {n : ℕ} (hn8 : n % 8 = 3) {F : ℤ × ℤ × ℤ}
    (hF : F ∈ A343099.reducedPrimFormTriples n) : Basic n F := by
  rw [A343099.reducedPrimFormTriples, Finset.mem_filter] at hF
  obtain ⟨hbox, hdisc, hBleA, hAleC, hconv1, hconv2, hgcd⟩ := hF
  rw [Finset.mem_product] at hbox
  obtain ⟨hA, hB⟩ := hbox
  rw [Finset.mem_product] at hB
  obtain ⟨hB, hC⟩ := hB
  rw [Finset.mem_Icc] at hA hB hC
  have hApos : (0 : ℤ) < F.1 := by linarith
  have hCpos : (0 : ℤ) < F.2.2 := by linarith
  have hfA : (cA F : ℤ) = F.1 := by
    rw [cA, Int.natCast_natAbs, abs_of_pos hApos]
  have hfC : (cC F : ℤ) = F.2.2 := by
    rw [cC, Int.natCast_natAbs, abs_of_pos hCpos]
  have hfB : (cB F : ℤ) = |F.2.1| := by
    rw [cB, Int.natCast_natAbs]
  have hAposN : 0 < cA F := by
    have h : (0 : ℤ) < (cA F : ℤ) := by rw [hfA]; exact hApos
    exact_mod_cast h
  have hBleA' : cB F ≤ cA F := by
    have h : (cB F : ℤ) ≤ (cA F : ℤ) := by rw [hfB, hfA]; exact hBleA
    exact_mod_cast h
  have hAleC' : cA F ≤ cC F := by
    have h : (cA F : ℤ) ≤ (cC F : ℤ) := by rw [hfA, hfC]; exact hAleC
    exact_mod_cast h
  have hdisc' : 4 * cA F * cC F = cB F ^ 2 + n := by
    have h1 : 4 * (cA F : ℤ) * (cC F : ℤ) = (cB F : ℤ) ^ 2 + (n : ℤ) := by
      rw [hfA, hfC, hfB, sq_abs]
      linarith [hdisc]
    have h2 : ((4 * cA F * cC F : ℕ) : ℤ) = ((cB F ^ 2 + n : ℕ) : ℤ) := by
      push_cast
      linarith [h1]
    exact_mod_cast h2
  have hn2 : n % 2 = 1 := by omega
  have hBodd : cB F % 2 = 1 := by
    have hdiv : 2 ∣ cB F ^ 2 + n := by
      rw [← hdisc']
      exact ⟨2 * cA F * cC F, by ring⟩
    have h2 : (cB F ^ 2 + n) % 2 = 0 := Nat.dvd_iff_mod_eq_zero.mp hdiv
    rw [Nat.add_mod, hn2, Nat.pow_mod] at h2
    have hlt : cB F % 2 < 2 := Nat.mod_lt _ (by norm_num)
    have hne : cB F % 2 ≠ 0 := by
      intro h0
      rw [h0] at h2
      simp at h2
    omega
  have hBsq8 : cB F ^ 2 % 8 = 1 := odd_sq_mod_eight hBodd
  have hACodd : (cA F * cC F) % 2 = 1 := by
    have h8 : (4 * (cA F * cC F)) % 8 = 4 := by
      have hstep : 4 * (cA F * cC F) = cB F ^ 2 + n := by rw [← hdisc']; ring
      calc (4 * (cA F * cC F)) % 8 = (cB F ^ 2 + n) % 8 := by rw [hstep]
        _ = (cB F ^ 2 % 8 + n % 8) % 8 := Nat.add_mod _ _ _
        _ = (1 + 3) % 8 := by rw [hBsq8, hn8]
        _ = 4 := by norm_num
    have hlt : (cA F * cC F) % 2 < 2 := Nat.mod_lt _ (by norm_num)
    have hne : (cA F * cC F) % 2 ≠ 0 := by
      intro h0
      obtain ⟨m, hm⟩ := Nat.dvd_of_mod_eq_zero h0
      rw [hm] at h8
      have hzero : (4 * (2 * m)) % 8 = 0 := by omega
      omega
    omega
  have hAodd : Odd (cA F) := by
    have hd : ¬ 2 ∣ cA F := by
      intro h2
      have hzero : (cA F * cC F) % 2 = 0 := by
        rw [Nat.mul_mod, Nat.dvd_iff_mod_eq_zero.mp h2, Nat.zero_mul, Nat.zero_mod]
      omega
    have hlt : cA F % 2 < 2 := Nat.mod_lt _ (by norm_num)
    rw [Nat.odd_iff]
    omega
  have hCodd : Odd (cC F) := by
    have hd : ¬ 2 ∣ cC F := by
      intro h2
      have hzero : (cA F * cC F) % 2 = 0 := by
        rw [Nat.mul_mod, Nat.dvd_iff_mod_eq_zero.mp h2, Nat.mul_zero, Nat.zero_mod]
      omega
    have hlt : cC F % 2 < 2 := Nat.mod_lt _ (by norm_num)
    rw [Nat.odd_iff]
    omega
  have hgcdN : Nat.gcd (cA F) (Nat.gcd (cB F) (cC F)) = 1 := by
    rw [Int.gcd_eq_natAbs, Int.gcd_eq_natAbs] at hgcd
    exact hgcd
  have hgcdABC : Nat.gcd (Nat.gcd (cA F) (cB F)) (cC F) = 1 := by
    rw [Nat.gcd_assoc]
    exact hgcdN
  exact ⟨hAposN, hBleA', hAleC', hdisc', hAodd, Nat.odd_iff.mpr hBodd, hCodd,
    hgcdABC, hfA, hfC, hfB⟩



/-! ## Small arithmetic facts, proved in isolation so that `omega` sees a clean
context. -/

lemma le_four_mul {a c : ℕ} (h : a ≤ c) : a ≤ 4 * c := by omega
lemma lt_four_mul_sub {a c : ℕ} (h0 : 0 < a) (h : a ≤ c) : 0 < 4 * c - a := by omega
lemma le_four_mul_sub {a c : ℕ} (h : a ≤ c) : a ≤ 4 * c - a := by omega
lemma three_mul_le_sub {a c : ℕ} (h : a ≤ c) : 3 * a ≤ 4 * c - a := by omega
lemma add_sub_four {a c : ℕ} (h : a ≤ 4 * c) : a + (4 * c - a) = 4 * c := by
  rw [Nat.add_comm]; exact Nat.sub_add_cancel h
lemma four_mul_div_four (c : ℕ) : 4 * c / 4 = c :=
  Nat.mul_div_cancel_left c (n := 4) (by norm_num)
lemma two_mul_div_two (c : ℕ) : 2 * c / 2 = c :=
  Nat.mul_div_cancel_left c (n := 2) (by norm_num)
lemma ble_two_mul {a b : ℕ} (h : b ≤ a) : b ≤ 2 * a := by omega
lemma lt_two_mul_sub {a b : ℕ} (h0 : 0 < a) (h : b ≤ a) : 0 < 2 * a - b := by omega
lemma two_mul_sub_le_add (a b : ℕ) : 2 * a - b ≤ 2 * a + b := by omega
lemma le_of_mul_eq_left {u v n : ℕ} (h : u * v = n) (hv : 0 < v) : u ≤ n := by
  calc u = u * 1 := (Nat.mul_one u).symm
    _ ≤ u * v := Nat.mul_le_mul_left u hv
    _ = n := h
lemma le_of_mul_eq_right {u v n : ℕ} (h : u * v = n) (hu : 0 < u) : v ≤ n := by
  calc v = 1 * v := (Nat.one_mul v).symm
    _ ≤ u * v := Nat.mul_le_mul_right v hu
    _ = n := h
lemma sub_add_two {a b : ℕ} (h : b ≤ 2 * a) : (2 * a - b) + (2 * a + b) = 4 * a := by omega
lemma add_sub_two {a b : ℕ} (h : b ≤ 2 * a) : (2 * a + b) - (2 * a - b) = 2 * b := by omega
lemma two_mul_sub_eq_left {a b : ℕ} (h : b = a) : 2 * a - b = a := by omega
lemma three_le_of_eq {a b : ℕ} (h : b = a) : 3 * (2 * a - b) ≤ 2 * a + b := by omega
lemma not_three_le_of_lt {a b : ℕ} (h : b < a) : ¬ 3 * (2 * a - b) ≤ 2 * a + b := by omega
lemma eq_of_le_of_not_lt {a b : ℕ} (h1 : a ≤ b) (h2 : ¬ a < b) : a = b := by omega

/-! ## Coprimality helpers -/

/-- `A` is coprime to `4*C` when `A` is odd and coprime to `C`. -/
lemma gcd_four_mul_eq_one {A C : ℕ} (hAC : Nat.gcd A C = 1) (hA : A % 2 = 1) :
    Nat.gcd A (4 * C) = 1 := by
  by_contra hne
  obtain ⟨p, hpp, hpg⟩ := Nat.exists_prime_and_dvd hne
  have hpA : p ∣ A := Nat.dvd_trans hpg (Nat.gcd_dvd_left A (4 * C))
  have hp4C : p ∣ 4 * C := Nat.dvd_trans hpg (Nat.gcd_dvd_right A (4 * C))
  have hpne2 : p ≠ 2 := by
    intro h2
    rw [h2] at hpA
    have h0 : A % 2 = 0 := Nat.dvd_iff_mod_eq_zero.mp hpA
    omega
  rcases (Nat.Prime.dvd_mul hpp).mp hp4C with h4 | hC
  · have h4' : p ∣ 2 ^ 2 := by rw [show (2:ℕ) ^ 2 = 4 by norm_num]; exact h4
    have h2dvd : p ∣ 2 := Nat.Prime.dvd_of_dvd_pow hpp h4'
    rcases (Nat.dvd_prime (Nat.prime_two)).mp h2dvd with h | h
    · exact hpp.ne_one h
    · exact hpne2 h
  · have hgc : p ∣ Nat.gcd A C := Nat.dvd_gcd hpA hC
    rw [hAC] at hgc
    exact Nat.Prime.not_dvd_one hpp hgc

/-- `2*A` is coprime to `B` when `A` is coprime to `B` and `B` is odd. -/
lemma gcd_two_mul_eq_one {A B : ℕ} (hAB : Nat.gcd A B = 1) (hB : B % 2 = 1) :
    Nat.gcd (2 * A) B = 1 := by
  by_contra hne
  obtain ⟨p, hpp, hpg⟩ := Nat.exists_prime_and_dvd hne
  have hp2A : p ∣ 2 * A := Nat.dvd_trans hpg (Nat.gcd_dvd_left (2 * A) B)
  have hpB : p ∣ B := Nat.dvd_trans hpg (Nat.gcd_dvd_right (2 * A) B)
  have hpne2 : p ≠ 2 := by
    intro h2
    rw [h2] at hpB
    have h0 : B % 2 = 0 := Nat.dvd_iff_mod_eq_zero.mp hpB
    omega
  rcases (Nat.Prime.dvd_mul hpp).mp hp2A with h2 | hA
  · rcases (Nat.dvd_prime (Nat.prime_two)).mp h2 with h | h
    · exact hpp.ne_one h
    · exact hpne2 h
  · have hgc : p ∣ Nat.gcd A B := Nat.dvd_gcd hA hpB
    rw [hAB] at hgc
    exact Nat.Prime.not_dvd_one hpp hgc

/-- A divisor of `2` that divides an odd number is `1`. -/
lemma eq_one_of_dvd_two {d u : ℕ} (hdvd : d ∣ 2) (hu : Odd u) (hdu : d ∣ u) : d = 1 := by
  have hle : d ≤ 2 := Nat.le_of_dvd (by norm_num) hdvd
  have hpos : 0 < d := Nat.pos_of_dvd_of_pos hdvd (by norm_num)
  have hu1 : u % 2 = 1 := Nat.odd_iff.mp hu
  interval_cases d
  · rfl
  · exfalso
    have h0 : u % 2 = 0 := Nat.dvd_iff_mod_eq_zero.mp hdu
    omega

/-- `2*A - B` is odd when `B` is odd. -/
lemma odd_two_mul_sub {A B : ℕ} (hle : B ≤ 2 * A) (hB : Odd B) : Odd (2 * A - B) := by
  obtain ⟨k, hk⟩ := hB
  refine ⟨A - k - 1, by omega⟩

/-! ## Every ambiguous reduced form comes from a coprime factorisation -/

theorem exists_factorPair_of_ambig {n : ℕ} (hn8 : n % 8 = 3) {F : ℤ × ℤ × ℤ}
    (hF : F ∈ A343099.reducedPrimFormTriples n) (hamb : Ambig F) :
    ∃ p ∈ A343099.Boundary.factorPairs n, F = A343099.Boundary.gForm p.1 p.2 := by
  obtain ⟨hApos, hBleA, hAleC, hdisc, hAodd, hBodd, hCodd, hprim, hAint, hCint, hBint⟩ :=
    basic hn8 hF
  have hAodd' : cA F % 2 = 1 := Nat.odd_iff.mp hAodd
  have hBodd' : cB F % 2 = 1 := Nat.odd_iff.mp hBodd
  rw [A343099.reducedPrimFormTriples, Finset.mem_filter] at hF
  obtain ⟨-, -, -, -, hconv1, hconv2, -⟩ := hF
  rcases hamb with hamb | hamb
  · -- case `|b| = a`
    have hnn : 0 ≤ F.2.1 := hconv1 hamb.symm
    have hBA : cB F = cA F := by
      have h : (cB F : ℤ) = (cA F : ℤ) := by rw [hBint, hamb, hAint]
      exact_mod_cast h
    have hbF : F.2.1 = F.1 := by
      have h1 : F.2.1 = |F.2.1| := (abs_of_nonneg hnn).symm
      have h2 : |F.2.1| = (cA F : ℤ) := by rw [← hBint, hBA]
      have h3 : (cA F : ℤ) = F.1 := hAint
      linarith
    have hdiscA : 4 * cA F * cC F = cA F ^ 2 + n := hBA ▸ hdisc
    have hprod : cA F * (4 * cC F - cA F) = n := by
      have hZ : 4 * (cA F : ℤ) * (cC F : ℤ) = (cA F : ℤ) ^ 2 + (n : ℤ) := by
        have h : ((4 * cA F * cC F : ℕ) : ℤ) = ((cA F ^ 2 + n : ℕ) : ℤ) := by rw [hdiscA]
        push_cast at h ⊢
        linarith [h]
      have hkey : ((cA F * (4 * cC F - cA F) : ℕ) : ℤ) = (n : ℤ) := by
        push_cast [le_four_mul hAleC]
        linarith [hZ]
      exact_mod_cast hkey
    have hvpos : 0 < 4 * cC F - cA F := lt_four_mul_sub hApos hAleC
    have hleuv : cA F ≤ 4 * cC F - cA F := le_four_mul_sub hAleC
    have hcopAC : Nat.gcd (cA F) (cC F) = 1 := by
      have h := hprim
      rw [hBA, Nat.gcd_self] at h
      exact h
    have hcop4 : Nat.gcd (cA F) (4 * cC F) = 1 := gcd_four_mul_eq_one hcopAC hAodd'
    have hcop : Nat.gcd (cA F) (4 * cC F - cA F) = 1 := by
      have h1 : Nat.gcd (cA F) (4 * cC F - cA F) ∣ cA F := Nat.gcd_dvd_left _ _
      have h2 : Nat.gcd (cA F) (4 * cC F - cA F) ∣ 4 * cC F := by
        have hd : Nat.gcd (cA F) (4 * cC F - cA F) ∣ (4 * cC F - cA F) :=
          Nat.gcd_dvd_right _ _
        have hd' : Nat.gcd (cA F) (4 * cC F - cA F) ∣ (4 * cC F - cA F) + cA F :=
          Nat.dvd_add hd h1
        rwa [Nat.sub_add_cancel (le_four_mul hAleC)] at hd'
      have hboth : Nat.gcd (cA F) (4 * cC F - cA F) ∣ Nat.gcd (cA F) (4 * cC F) :=
        Nat.dvd_gcd h1 h2
      rw [hcop4] at hboth
      exact Nat.dvd_one.mp hboth
    have hmem : (cA F, 4 * cC F - cA F) ∈ A343099.Boundary.factorPairs n := by
      rw [A343099.Boundary.factorPairs, Finset.mem_filter, Finset.mem_product,
        Finset.mem_range, Finset.mem_range]
      exact ⟨⟨Nat.lt_succ_of_le (le_of_mul_eq_left hprod hvpos),
        Nat.lt_succ_of_le (le_of_mul_eq_right hprod hApos)⟩, hleuv, hprod, hcop⟩
    refine ⟨(cA F, 4 * cC F - cA F), hmem, ?_⟩
    have hgf : A343099.Boundary.gForm (cA F) (4 * cC F - cA F)
        = A343099.Boundary.gForm1 (cA F) (4 * cC F - cA F) := by
      simp [A343099.Boundary.gForm, three_mul_le_sub hAleC]
    have hsum : (cA F + (4 * cC F - cA F)) / 4 = cC F := by
      rw [add_sub_four (le_four_mul hAleC), four_mul_div_four]
    rw [hgf]
    show F = ((cA F : ℤ), (cA F : ℤ), (((cA F + (4 * cC F - cA F)) / 4 : ℕ) : ℤ))
    refine Prod.ext hAint.symm (Prod.ext ?_ ?_)
    · rw [hbF]; exact hAint.symm
    · rw [hsum]; exact hCint.symm
  · -- case `a = c`
    have hnn : 0 ≤ F.2.1 := hconv2 hamb
    have hCA : cC F = cA F := by
      have h : (cC F : ℤ) = (cA F : ℤ) := by rw [hCint, ← hamb, ← hAint]
      exact_mod_cast h
    have hbF : F.2.1 = (cB F : ℤ) := by
      have h1 : F.2.1 = |F.2.1| := (abs_of_nonneg hnn).symm
      linarith [hBint]
    have hdiscC : 4 * cA F * cA F = cB F ^ 2 + n := hCA ▸ hdisc
    have hprod : (2 * cA F - cB F) * (2 * cA F + cB F) = n := by
      have hZ : 4 * (cA F : ℤ) * (cA F : ℤ) = (cB F : ℤ) ^ 2 + (n : ℤ) := by
        have h : ((4 * cA F * cA F : ℕ) : ℤ) = ((cB F ^ 2 + n : ℕ) : ℤ) := by rw [hdiscC]
        push_cast at h ⊢
        linarith [h]
      have hle : cB F ≤ 2 * cA F := ble_two_mul hBleA
      have hkey : (((2 * cA F - cB F) * (2 * cA F + cB F) : ℕ) : ℤ) = (n : ℤ) := by
        push_cast [hle]
        linarith [hZ]
      exact_mod_cast hkey
    have hu : 0 < 2 * cA F - cB F := lt_two_mul_sub hApos hBleA
    have hleuv : 2 * cA F - cB F ≤ 2 * cA F + cB F := two_mul_sub_le_add _ _
    have hcopAB : Nat.gcd (cA F) (cB F) = 1 := by
      have hthis : Nat.gcd (Nat.gcd (cA F) (cB F)) (cA F) = 1 := by
        have h := hprim
        rw [hCA] at h
        exact h
      have h1 : Nat.gcd (cA F) (cB F) ∣ Nat.gcd (Nat.gcd (cA F) (cB F)) (cA F) :=
        Nat.dvd_gcd (Nat.dvd_refl _) (Nat.gcd_dvd_left _ _)
      rw [hthis] at h1
      exact Nat.dvd_one.mp h1
    have hcop2AB : Nat.gcd (2 * cA F) (cB F) = 1 := gcd_two_mul_eq_one hcopAB hBodd'
    have hgu : Nat.gcd (2 * cA F - cB F) (2 * cA F + cB F) ∣ 4 * cA F := by
      have h1 : Nat.gcd (2 * cA F - cB F) (2 * cA F + cB F) ∣ (2 * cA F - cB F) :=
        Nat.gcd_dvd_left _ _
      have h2 : Nat.gcd (2 * cA F - cB F) (2 * cA F + cB F) ∣ (2 * cA F + cB F) :=
        Nat.gcd_dvd_right _ _
      have h3 := Nat.dvd_add h1 h2
      rwa [sub_add_two (ble_two_mul hBleA)] at h3
    have hgv : Nat.gcd (2 * cA F - cB F) (2 * cA F + cB F) ∣ 2 * cB F := by
      have h1 : Nat.gcd (2 * cA F - cB F) (2 * cA F + cB F) ∣ (2 * cA F - cB F) :=
        Nat.gcd_dvd_left _ _
      have h2 : Nat.gcd (2 * cA F - cB F) (2 * cA F + cB F) ∣ (2 * cA F + cB F) :=
        Nat.gcd_dvd_right _ _
      have h3 : Nat.gcd (2 * cA F - cB F) (2 * cA F + cB F)
          ∣ (2 * cA F + cB F) - (2 * cA F - cB F) := Nat.dvd_sub h2 h1
      rwa [add_sub_two (ble_two_mul hBleA)] at h3
    have hg : Nat.gcd (4 * cA F) (2 * cB F) = 2 := by
      have h2 : (4 * cA F) = 2 * (2 * cA F) := by ring
      rw [h2, Nat.gcd_mul_left, hcop2AB, Nat.mul_one]
    have hdiv2 : Nat.gcd (2 * cA F - cB F) (2 * cA F + cB F) ∣ 2 := by
      have h := Nat.dvd_gcd hgu hgv
      rwa [hg] at h
    have huodd : Odd (2 * cA F - cB F) := odd_two_mul_sub (ble_two_mul hBleA) hBodd
    have hcop : Nat.gcd (2 * cA F - cB F) (2 * cA F + cB F) = 1 :=
      eq_one_of_dvd_two hdiv2 huodd (Nat.gcd_dvd_left _ _)
    have hmem : (2 * cA F - cB F, 2 * cA F + cB F) ∈ A343099.Boundary.factorPairs n := by
      rw [A343099.Boundary.factorPairs, Finset.mem_filter, Finset.mem_product,
        Finset.mem_range, Finset.mem_range]
      exact ⟨⟨Nat.lt_succ_of_le (le_of_mul_eq_left hprod (by omega)),
        Nat.lt_succ_of_le (le_of_mul_eq_right hprod hu)⟩, hleuv, hprod, hcop⟩
    refine ⟨(2 * cA F - cB F, 2 * cA F + cB F), hmem, ?_⟩
    have hdivA : ((2 * cA F - cB F) + (2 * cA F + cB F)) / 4 = cA F := by
      rw [sub_add_two (ble_two_mul hBleA), four_mul_div_four]
    have hdivB : ((2 * cA F + cB F) - (2 * cA F - cB F)) / 2 = cB F := by
      rw [add_sub_two (ble_two_mul hBleA), two_mul_div_two]
    by_cases hcase : cB F = cA F
    · have hgf : A343099.Boundary.gForm (2 * cA F - cB F) (2 * cA F + cB F)
          = A343099.Boundary.gForm1 (2 * cA F - cB F) (2 * cA F + cB F) := by
        simp [A343099.Boundary.gForm, three_le_of_eq hcase]
      have huA : 2 * cA F - cB F = cA F := two_mul_sub_eq_left hcase
      rw [hgf]
      show F = (((2 * cA F - cB F : ℕ) : ℤ), ((2 * cA F - cB F : ℕ) : ℤ),
        ((((2 * cA F - cB F) + (2 * cA F + cB F)) / 4 : ℕ) : ℤ))
      refine Prod.ext ?_ (Prod.ext ?_ ?_)
      · rw [huA]; exact hAint.symm
      · rw [hbF, huA, hcase]
      · rw [hdivA, ← hCint, hCA]
    · have hlt : cB F < cA F := lt_of_le_of_ne hBleA hcase
      have hgf : A343099.Boundary.gForm (2 * cA F - cB F) (2 * cA F + cB F)
          = A343099.Boundary.gForm2 (2 * cA F - cB F) (2 * cA F + cB F) := by
        simp [A343099.Boundary.gForm, not_three_le_of_lt hlt]
      rw [hgf]
      show F = (((((2 * cA F - cB F) + (2 * cA F + cB F)) / 4 : ℕ) : ℤ),
        ((((2 * cA F + cB F) - (2 * cA F - cB F)) / 2 : ℕ) : ℤ),
        ((((2 * cA F - cB F) + (2 * cA F + cB F)) / 4 : ℕ) : ℤ))
      refine Prod.ext ?_ (Prod.ext ?_ ?_)
      · rw [hdivA]; exact hAint.symm
      · rw [hdivB]; exact hbF
      · rw [hdivA, ← hCint, hCA]

/-! ## The boundary family is exactly the set of ambiguous forms -/

theorem gForm_ambig {n u v : ℕ} (hn8 : n % 8 = 3) (huv : u * v = n)
    (hcop : Nat.Coprime u v) (hu : 0 < u) (hv : 0 < v) (hle : u ≤ v) :
    Ambig (A343099.Boundary.gForm u v) := by
  unfold A343099.Boundary.gForm
  by_cases h : 3 * u ≤ v
  · rw [if_pos h]
    left
    simp only [A343099.Boundary.gForm1, Ambig]
    rw [abs_of_nonneg (by positivity : (0 : ℤ) ≤ (u : ℤ))]
  · rw [if_neg h]
    right
    simp only [A343099.Boundary.gForm2, Ambig]

/-- **The ambiguous reduced forms are exactly the boundary forms**: for
`n ≡ 3 (mod 8)` the reduced primitive forms of discriminant `-n` with `|b| = a`
or `a = c` are precisely the `gForm`-images of the coprime factorisations of `n`. -/
theorem card_ambig {n : ℕ} (hn8 : n % 8 = 3) :
    ((A343099.reducedPrimFormTriples n).filter Ambig).card
      = (A343099.Boundary.factorPairs n).card := by
  have himg : (A343099.reducedPrimFormTriples n).filter Ambig
      = (A343099.Boundary.factorPairs n).image
          (fun p : ℕ × ℕ => A343099.Boundary.gForm p.1 p.2) := by
    apply Finset.Subset.antisymm
    · intro F hF
      rw [Finset.mem_filter] at hF
      obtain ⟨hmem, hamb⟩ := hF
      obtain ⟨p, hp, hpe⟩ := exists_factorPair_of_ambig hn8 hmem hamb
      exact Finset.mem_image.mpr ⟨p, hp, hpe.symm⟩
    · intro F hF
      obtain ⟨p, hp, hpe⟩ := Finset.mem_image.mp hF
      have hgood : A343099.Boundary.gForm p.1 p.2 ∈
          (A343099.reducedPrimFormTriples n).filter Ambig := by
        obtain ⟨-, hle, huv, hcop⟩ := Finset.mem_filter.mp hp
        have hu : 0 < p.1 := Nat.pos_of_ne_zero (by intro h; rw [h] at huv; omega)
        have hv : 0 < p.2 := Nat.pos_of_ne_zero (by intro h; rw [h] at huv; omega)
        exact Finset.mem_filter.mpr ⟨A343099.Boundary.gForm_mem hn8 huv hcop hu hv hle,
          gForm_ambig hn8 huv hcop hu hv hle⟩
      exact hpe ▸ hgood
  rw [himg, Finset.card_image_of_injOn]
  intro p hp q hq hpq
  exact A343099.Boundary.gForm_inj hn8 hp hq hpq

/-- **Exact decomposition of `hPrim`**: for `n ≡ 3 (mod 8)` the reduced primitive
forms of discriminant `-n` split into the `Boundary.factorPairs n`-many boundary
(ambiguous) forms and the strictly interior forms. -/
theorem hPrim_eq_card_add_interior {n : ℕ} (hn8 : n % 8 = 3) :
    A343099.hPrim n = (A343099.Boundary.factorPairs n).card
      + ((A343099.reducedPrimFormTriples n).filter StrictInt).card := by
  have hsplit := Finset.card_filter_add_card_filter_not
    (s := A343099.reducedPrimFormTriples n) (p := Ambig)
  have hcompl : (A343099.reducedPrimFormTriples n).filter (fun F => ¬ Ambig F)
      = (A343099.reducedPrimFormTriples n).filter StrictInt := by
    apply Finset.filter_congr
    intro F hF
    obtain ⟨hApos, hBleA, hAleC, hdisc, hAodd, hBodd, hCodd, hprim, hAint, hCint, hBint⟩ :=
      basic hn8 hF
    have habs : |F.2.1| = (cB F : ℤ) := hBint.symm
    constructor
    · intro h
      have hA : cB F ≠ cA F := by
        intro he
        exact h (Or.inl (by rw [habs, ← hAint, he]))
      have hC : cA F ≠ cC F := by
        intro he
        exact h (Or.inr (by rw [← hAint, ← hCint, he]))
      have hlt1 : cB F < cA F := lt_of_le_of_ne hBleA hA
      have hlt2 : cA F < cC F := lt_of_le_of_ne hAleC hC
      unfold StrictInt
      rw [habs, ← hAint, ← hCint]
      exact ⟨by exact_mod_cast hlt1, by exact_mod_cast hlt2⟩
    · intro h
      obtain ⟨h1, h2⟩ := h
      unfold Ambig
      rw [habs, ← hAint, ← hCint]
      rintro (hcon | hcon)
      · have h' : cB F = cA F := by exact_mod_cast hcon
        omega
      · have h' : cA F = cC F := by exact_mod_cast hcon
        omega
  rw [A343099.hPrim, ← hsplit, hcompl, card_ambig hn8]

end A343099.Ambig

/-! ## Sanity checks of the exact decomposition -/

#print axioms A343099.Ambig.hPrim_eq_card_add_interior
#print axioms A343099.Ambig.card_ambig
#print axioms A343099.Ambig.exists_factorPair_of_ambig

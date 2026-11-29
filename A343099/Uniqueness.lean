import A343099.Reduction
import A343099.Structural

set_option maxHeartbeats 1000000

/-!
# `A343099Red.ReducedUnique` is a *theorem*
-/

namespace A343099Red

/-- `4 a (a x² + b x y + c y²) = (2 a x + b y)² - disc · y²`. -/
theorem four_mul_q (F : ℤ × ℤ × ℤ) (x y : ℤ) :
    4 * F.1 * q F x y = (2 * F.1 * x + F.2.1 * y) ^ 2 - disc F * y ^ 2 := by
  simp only [q, disc]
  ring

/-- A reduced form with `a > 0` satisfies `3 a² ≤ -disc`. -/
theorem three_mul_sq_le_neg_disc (F : ℤ × ℤ × ℤ) (hF : ReducedBoxed F) (h : 0 < F.1) :
    3 * F.1 ^ 2 ≤ - disc F := by
  obtain ⟨⟨hb, hac⟩, -, -⟩ := hF
  have h1 : F.2.1 ^ 2 ≤ F.1 ^ 2 := by
    have h2 := abs_le.mp hb
    nlinarith [h2.1, h2.2]
  have h3 : 4 * F.1 ^ 2 ≤ 4 * F.1 * F.2.2 := by nlinarith
  simp only [disc]
  nlinarith [h1, h3]

/-- **Key bound.**  In a reduced form with `a > 0`, every vector whose value is
the minimum `a` has second coordinate `±1` or `0`. -/
theorem abs_le_one_of_q_eq (F : ℤ × ℤ × ℤ) (hF : ReducedBoxed F) (h : 0 < F.1)
    {x y : ℤ} (hxy : q F x y = F.1) : |y| ≤ 1 := by
  have h3 := three_mul_sq_le_neg_disc F hF h
  have hkey := four_mul_q F x y
  rw [hxy] at hkey
  have h1 : -disc F * y ^ 2 ≤ 4 * F.1 ^ 2 := by
    nlinarith [sq_nonneg (2 * F.1 * x + F.2.1 * y)]
  have h2 : 3 * F.1 ^ 2 * y ^ 2 ≤ 4 * F.1 ^ 2 := by nlinarith [h1, h3, sq_nonneg y]
  have ha2 : (0 : ℤ) < F.1 ^ 2 := by positivity
  have hy : y ^ 2 < 2 := by nlinarith
  have hy1 : y ^ 2 ≤ 1 := by omega
  refine abs_le.mpr ⟨?_, ?_⟩
  · nlinarith [sq_nonneg (y + 1)]
  · nlinarith [sq_nonneg (y - 1)]

/-- If `b` and `b' = b + 2 a k` are both `≤ a` in absolute value and both obey
the boundary sign convention, then `k = 0`. -/
theorem eq_zero_of_shift {a b b' k : ℤ} (ha : 0 < a)
    (hb : |b| ≤ a) (hb' : |b'| ≤ a)
    (hbd : a = |b| → 0 ≤ b) (hbd' : a = |b'| → 0 ≤ b')
    (hk : |k| ≤ 1) (hshift : b' = b + 2 * a * k) : k = 0 := by
  have hk1 : k = -1 ∨ k = 0 ∨ k = 1 := by
    have h := abs_le.mp hk
    omega
  rcases hk1 with rfl | rfl | rfl
  · have h1 := abs_le.mp hb
    have h2 := abs_le.mp hb'
    have hbeq : b = a := by omega
    have hb'eq : b' = -a := by omega
    have hcon : a = |b'| := by rw [hb'eq, abs_neg, abs_of_pos ha]
    have := hbd' hcon
    rw [hb'eq] at this
    omega
  · rfl
  · have h1 := abs_le.mp hb
    have h2 := abs_le.mp hb'
    have hbeq : b = -a := by omega
    have hcon : a = |b| := by rw [hbeq, abs_neg, abs_of_pos ha]
    have := hbd hcon
    rw [hbeq] at this
    omega

/-- **Uniqueness of the reduced form, matrix form.** -/
theorem eq_of_reduced_of_act (F : ℤ × ℤ × ℤ) (M : Mat)
    (hF : ReducedBoxed F) (hG : ReducedBoxed (act M F))
    (ha : F.1 = (act M F).1) (hdet : M.det = 1) : F = act M F := by
  obtain ⟨a, b, c⟩ := F
  obtain ⟨⟨hb, hac⟩, hFbd, hFcd⟩ := hF
  obtain ⟨⟨hGb, hGac⟩, hGbd, hGcd⟩ := hG
  -- put the components in terms of `a`, `b`, `c` (definitionally equal projections)
  dsimp only at hb hac hFbd hFcd hGb hGac hGbd hGcd ha
  have hd : M.p * M.s - M.q * M.r = 1 := by simpa [Mat.det] using hdet
  have e1 : (act M (a, b, c)).1 = a * M.p ^ 2 + b * M.p * M.r + c * M.r ^ 2 := rfl
  have e2 : (act M (a, b, c)).2.1
      = 2 * a * M.p * M.q + b * (M.p * M.s + M.q * M.r) + 2 * c * M.r * M.s := rfl
  have e3 : (act M (a, b, c)).2.2 = a * M.q ^ 2 + b * M.q * M.s + c * M.s ^ 2 := rfl
  have ha1 : (act M (a, b, c)).1 = a := ha.symm
  have hBb : |(act M (a, b, c)).2.1| ≤ a := le_trans hGb (le_of_eq ha1)
  have hCc : a ≤ (act M (a, b, c)).2.2 := le_trans (le_of_eq ha1.symm) hGac
  have hBnd : a = |(act M (a, b, c)).2.1| → 0 ≤ (act M (a, b, c)).2.1 := by
    intro hh
    apply hGbd
    rw [ha1]
    exact hh
  have hCnd : a = (act M (a, b, c)).2.2 → 0 ≤ (act M (a, b, c)).2.1 := by
    intro hh
    apply hGcd
    rw [ha1]
    exact hh
  have hsplit : ∀ X Y : ℤ, q (act M (a, b, c)) X Y
      = q (a, b, c) (M.p * X + M.q * Y) (M.r * X + M.s * Y) := fun X Y => q_act M (a, b, c) X Y
  have hback : ∀ x y : ℤ, q (a, b, c) x y
      = q (act M (a, b, c)) (M.s * x - M.q * y) (-(M.r * x) + M.p * y) := by
    intro x y
    rw [hsplit]
    have h1 : M.p * (M.s * x - M.q * y) + M.q * (-(M.r * x) + M.p * y) = x := by
      have h1' : M.p * (M.s * x - M.q * y) + M.q * (-(M.r * x) + M.p * y)
          = (M.p * M.s - M.q * M.r) * x := by ring
      rw [h1', hd, one_mul]
    have h2 : M.r * (M.s * x - M.q * y) + M.s * (-(M.r * x) + M.p * y) = y := by
      have h2' : M.r * (M.s * x - M.q * y) + M.s * (-(M.r * x) + M.p * y)
          = (M.p * M.s - M.q * M.r) * y := by ring
      rw [h2', hd, one_mul]
    rw [h1, h2]
  have ha0 : 0 ≤ a := le_trans (abs_nonneg b) hb
  rcases eq_or_lt_of_le ha0 with haz | hapos
  · have hza : a = 0 := haz.symm
    have hb0 : b = 0 := by
      have h1 : |b| ≤ 0 := by rw [← hza]; exact hb
      exact abs_eq_zero.mp (le_antisymm h1 (abs_nonneg b))
    have hA0 : (act M (a, b, c)).1 = 0 := by rw [ha1, hza]
    have hcr : c * M.r ^ 2 = 0 := by
      rw [hA0, hza, hb0] at e1
      linarith
    rcases eq_or_ne c 0 with hc0 | hcne
    · have hBz : (act M (a, b, c)).2.1 = 0 := by rw [e2, hza, hb0, hc0]; ring
      have hCz : (act M (a, b, c)).2.2 = 0 := by rw [e3, hza, hb0, hc0]; ring
      refine Prod.ext ?_ (Prod.ext ?_ ?_)
      · rw [hA0]; exact hza
      · rw [hBz]; exact hb0
      · rw [hCz]; exact hc0
    · have hr0 : M.r = 0 := by
        rcases mul_eq_zero.mp hcr with h | h
        · exact absurd h hcne
        · rw [pow_two] at h
          exact mul_self_eq_zero.mp h
      have hps : M.p * M.s = 1 := by rw [hr0] at hd; simpa using hd
      have hBz : (act M (a, b, c)).2.1 = 0 := by rw [e2, hza, hb0, hr0]; ring
      have hCz : (act M (a, b, c)).2.2 = c * M.s ^ 2 := by rw [e3, hza, hb0]; ring
      rcases Int.eq_one_or_neg_one_of_mul_eq_one' hps with ⟨hp, hs⟩ | ⟨hp, hs⟩
      · refine Prod.ext ?_ (Prod.ext ?_ ?_)
        · rw [hA0]; exact hza
        · rw [hBz]; exact hb0
        · rw [hCz, hs]; ring
      · refine Prod.ext ?_ (Prod.ext ?_ ?_)
        · rw [hA0]; exact hza
        · rw [hBz]; exact hb0
        · rw [hCz, hs]; ring
  · -- ## `a > 0`
    set B := (act M (a, b, c)).2.1 with hBdef
    set C := (act M (a, b, c)).2.2 with hCdef
    have hF' : ReducedBoxed (a, b, c) := ⟨⟨hb, hac⟩, hFbd, hFcd⟩
    have hBb : |B| ≤ a := le_trans hGb (le_of_eq ha1)
    have hCc : a ≤ C := le_trans (le_of_eq ha1.symm) hGac
    have hBnd : a = |B| → 0 ≤ B := by
      intro hh
      apply hGbd
      rw [ha1]
      exact hh
    have hCnd : a = C → 0 ≤ B := by
      intro hh
      apply hGcd
      rw [ha1]
      exact hh
    have hqr : q (a, b, c) M.p M.r = a := by
      show a * M.p ^ 2 + b * M.p * M.r + c * M.r ^ 2 = a
      rw [← e1]
      exact ha1
    have hr1 : |M.r| ≤ 1 := abs_le_one_of_q_eq (a, b, c) hF' hapos hqr
    have hdiscG : B ^ 2 - 4 * a * C = b ^ 2 - 4 * a * c := by
      have h := disc_act_of_det M (a, b, c) (Or.inl hdet)
      simp only [disc] at h
      rw [← hBdef, ← hCdef, ha1] at h
      exact h
    have hC_of_B : B = b → C = c := by
      intro hB
      rw [hB] at hdiscG
      have h2 : a * C = a * c := by linarith
      exact mul_left_cancel₀ (ne_of_gt hapos) h2
    have hfin : B = b → (a, b, c) = act M (a, b, c) := by
      intro hB
      refine Prod.ext ha1.symm (Prod.ext ?_ ?_)
      · exact hB.symm
      · exact (hC_of_B hB).symm
    rcases eq_or_ne M.r 0 with hr0 | hrne
    · -- ## `r = 0`
      have hps : M.p * M.s = 1 := by rw [hr0] at hd; simpa using hd
      have hB0 : B = b + 2 * a * (M.p * M.q) := by
        rw [e2, hr0, hps]; ring
      have hk : |M.p * M.q| ≤ 1 := by
        have h1 := abs_le.mp hBb
        have h2 := abs_le.mp hb
        have h3 : B = b + 2 * a * (M.p * M.q) := hB0
        rw [h3] at h1
        rw [abs_le] at *
        constructor <;> nlinarith
      have hk0 : M.p * M.q = 0 :=
        eq_zero_of_shift hapos hb hBb hFbd hBnd hk (by rw [hB0])
      rcases Int.eq_one_or_neg_one_of_mul_eq_one' hps with ⟨hp, hs⟩ | ⟨hp, hs⟩
      · have hq0 : M.q = 0 := by rw [hp] at hk0; simpa using hk0
        refine hfin ?_
        rw [hB0, hq0]; ring
      · have hq0 : M.q = 0 := by rw [hp] at hk0; simpa using hk0
        refine hfin ?_
        rw [hB0, hq0]; ring
    · -- ## `r ≠ 0`
      have hrpos : 0 < |M.r| := abs_pos.mpr hrne
      have hr1' : |M.r| = 1 := le_antisymm hr1 hrpos
      have hr2 : M.r ^ 2 = 1 := by rw [← sq_abs, hr1']; norm_num
      have hrrm : M.r * M.r = 1 := by rw [← pow_two]; exact hr2
      have hnorm1 : a * M.p ^ 2 + b * (M.p * M.r) + c = a := by
        have h := ha1.symm.trans e1
        rw [hr2] at h
        ring_nf at h ⊢
        linarith only [h]
      have hb10 : q (act M (a, b, c)) M.s (-M.r) = a := by
        have h := hback 1 0
        have h1 : q (a, b, c) 1 0 = a := by simp [q]
        rw [h1] at h
        have h2 : M.s * 1 - M.q * 0 = M.s := by ring
        have h3 : -(M.r * 1) + M.p * 0 = -M.r := by ring
        rw [h2, h3] at h
        exact h.symm
      have hnorm2 : a * M.s ^ 2 + B * (M.s * -M.r) + C = a := by
        have h := hb10
        simp only [q] at h
        rw [ha1] at h
        ring_nf at h ⊢
        rw [hr2] at h
        linarith only [h]
      have hbpr_abs : |b * (M.p * M.r)| ≤ a * |M.p| := by
        have h3 : |b * (M.p * M.r)| = |b| * |M.p| * |M.r| := by
          rw [abs_mul, abs_mul]; ring
        have h4 : |b| * |M.p| * |M.r| = |b| * |M.p| := by rw [hr1']; ring
        rw [h3, h4]
        exact mul_le_mul_of_nonneg_right hb (abs_nonneg _)
      have hp1 : |M.p| ≤ 1 := by
        have hb2 := abs_le.mp hbpr_abs
        have h4 : a * M.p ^ 2 ≤ a * |M.p| := by linarith only [hnorm1, hb2.1, hb2.2, hac]
        have h5 : M.p ^ 2 ≤ |M.p| := by nlinarith only [h4, hapos]
        rw [← sq_abs] at h5
        have h5' : |M.p| * |M.p| ≤ |M.p| := by rw [pow_two] at h5; exact h5
        rcases eq_or_lt_of_le (abs_nonneg M.p) with h0 | h0
        · rw [← h0]; norm_num
        · nlinarith only [h5', h0]
      have hBsr_abs : |B * (M.s * -M.r)| ≤ a * |M.s| := by
        have h3 : |B * (M.s * -M.r)| = |B| * |M.s| * |M.r| := by
          rw [abs_mul, abs_mul, abs_neg]; ring
        have h4 : |B| * |M.s| * |M.r| = |B| * |M.s| := by rw [hr1']; ring
        rw [h3, h4]
        exact mul_le_mul_of_nonneg_right hBb (abs_nonneg _)
      have hs1 : |M.s| ≤ 1 := by
        have hBsr2 := abs_le.mp hBsr_abs
        have h4 : a * M.s ^ 2 ≤ a * |M.s| := by linarith only [hnorm2, hBsr2.1, hBsr2.2, hCc]
        have h5 : M.s ^ 2 ≤ |M.s| := by nlinarith only [h4, hapos]
        rw [← sq_abs] at h5
        have h5' : |M.s| * |M.s| ≤ |M.s| := by rw [pow_two] at h5; exact h5
        rcases eq_or_lt_of_le (abs_nonneg M.s) with h0 | h0
        · rw [← h0]; norm_num
        · nlinarith only [h5', h0]
      have hscases : M.s = -1 ∨ M.s = 0 ∨ M.s = 1 := by
        have h := abs_le.mp hs1
        omega
      rcases eq_or_ne M.p 0 with hp0 | hpne
      · -- ### `p = 0`
        have hca : c = a := by
          have h : c * M.r ^ 2 = a := by
            have h2 := e1
            rw [ha1, hp0] at h2
            linarith only [h2]
          rw [hr2] at h
          linarith only [h]
        have hq : M.q = -M.r := by
          have hd0 : M.q * M.r = -1 := by rw [hp0] at hd; linarith only [hd]
          have hrval : M.r = 1 ∨ M.r = -1 := by
            have h := abs_le.mp hr1
            omega
          rcases hrval with hr | hr <;> rw [hr] at hd0 ⊢ <;> linarith only [hd0]
        have hB : B = -b + 2 * a * (M.r * M.s) := by
          have h := e2
          rw [hp0, hq] at h
          have h2 : B = -b * (M.r * M.r) + 2 * c * (M.r * M.s) := by rw [h]; ring
          rw [h2, hrrm, hca]; ring
        have habs_rs : |M.r * M.s| ≤ 1 := by
          rw [abs_mul, hr1', one_mul]; exact hs1
        have hrs3 : M.r * M.s = -1 ∨ M.r * M.s = 0 ∨ M.r * M.s = 1 := by
          have h := abs_le.mp habs_rs
          omega
        rcases hrs3 with hrs | hrs | hrs
        · have h1 := (abs_le.mp hBb).1
          have h2 : B = -b - 2 * a := by rw [hB, hrs]; ring
          have h3 : 0 ≤ b := hFcd hca.symm
          rw [h2] at h1
          omega
        · have hB' : B = -b := by rw [hB, hrs]; ring
          have hCval : C = a := by
            have h := hdiscG
            rw [hB', hca] at h
            have h2 : a * C = a * a := by linarith
            exact mul_left_cancel₀ (ne_of_gt hapos) h2
          have hb_nonneg : 0 ≤ b := hFcd hca.symm
          have hb_nonpos : 0 ≤ -b := by
            have hh := hCnd hCval.symm
            rw [hB'] at hh
            exact hh
          have hb0 : b = 0 := by omega
          refine hfin ?_
          rw [hB', hb0]; ring
        · have h1 := (abs_le.mp hBb).2
          have h2 := (abs_le.mp hb).2
          have h3 : B = -b + 2 * a := by rw [hB, hrs]; ring
          rw [h3] at h1
          have hba : b = a := by omega
          refine hfin ?_
          rw [h3, hba]; ring
      · -- ### `p ≠ 0`
        have hpa : M.p = -1 ∨ M.p = 1 := by
          have h := abs_le.mp hp1
          omega
        have hpabs : |M.p| = 1 := by
          rcases hpa with h | h <;> rw [h] <;> norm_num
        have hp2 : M.p ^ 2 = 1 := by rw [← sq_abs, hpabs]; norm_num
        have hnorm1' : a * M.p ^ 2 = a := by rw [hp2]; ring
        have hbpr_eq : b * (M.p * M.r) = -c := by linarith only [hnorm1, hnorm1']
        have hca : c = a := by
          have h1 : |b * (M.p * M.r)| ≤ a := by
            have h := hbpr_abs
            have h2 : a * |M.p| ≤ a := by nlinarith only [hp1, hapos]
            linarith only [h, h2]
          have h2 : |c| = |b * (M.p * M.r)| := by rw [hbpr_eq, abs_neg]
          have h3 : |c| ≤ a := by rw [h2]; exact h1
          have h4 := (abs_le.mp h3).2
          omega
        have hba : b = a := by
          have h1 : |b * (M.p * M.r)| = a := by
            rw [hbpr_eq, hca, abs_neg, abs_of_pos hapos]
          have h2 : |b * (M.p * M.r)| = |b| * |M.p * M.r| := by rw [abs_mul]
          have h3 : |M.p * M.r| = 1 := by rw [abs_mul, hr1', hpabs, one_mul]
          have h4 : |b| = a := by rw [h2, h3, mul_one] at h1; exact h1
          have h5 : 0 ≤ b := hFcd hca.symm
          rw [abs_of_nonneg h5] at h4
          exact h4
        have hpr : M.p * M.r = -1 := by
          have h1 : b * (M.p * M.r) = -a := by rw [hbpr_eq, hca]
          rw [hba] at h1
          have h2 : a * (M.p * M.r + 1) = 0 := by linarith only [h1]
          rcases mul_eq_zero.mp h2 with h | h
          · exact absurd h (ne_of_gt hapos)
          · linarith only [h]
        rcases hpa with hpa | hpa
        · -- `p = -1`, hence `r = 1`
          have hrp : M.r = 1 := by rw [hpa] at hpr; linarith
          have hq : M.q = -1 - M.s := by
            rw [hpa, hrp] at hd
            omega
          rcases hscases with hs | hs | hs
          · have hBv : B = -a := by
              rw [e2, hba, hca, hpa, hrp, hq, hs]; ring
            have hcon : a = |B| := by rw [hBv, abs_neg, abs_of_pos hapos]
            have := hBnd hcon
            rw [hBv] at this
            omega
          · have hBv : B = a := by
              rw [e2, hba, hca, hpa, hrp, hq, hs]; ring
            refine hfin ?_
            rw [hBv, hba]
          · have hBv : B = 3 * a := by
              rw [e2, hba, hca, hpa, hrp, hq, hs]; ring
            have h1 := abs_le.mp hBb
            rw [hBv] at h1
            omega
        · -- `p = 1`, hence `r = -1`
          have hrp : M.r = -1 := by rw [hpa] at hpr; linarith
          have hq : M.q = 1 - M.s := by
            rw [hpa, hrp] at hd
            omega
          rcases hscases with hs | hs | hs
          · have hBv : B = 3 * a := by
              rw [e2, hba, hca, hpa, hrp, hq, hs]; ring
            have h1 := abs_le.mp hBb
            rw [hBv] at h1
            omega
          · have hBv : B = a := by
              rw [e2, hba, hca, hpa, hrp, hq, hs]; ring
            refine hfin ?_
            rw [hBv, hba]
          · have hBv : B = -a := by
              rw [e2, hba, hca, hpa, hrp, hq, hs]; ring
            have hcon : a = |B| := by rw [hBv, abs_neg, abs_of_pos hapos]
            have := hBnd hcon
            rw [hBv] at this
            omega

/-! ## `ReducedUnique` holds -/

/-- **The uniqueness half of reduction theory**, unconditionally: two reduced
forms of the same discriminant and the same leading coefficient that are
properly equivalent coincide.  (Neither primitivity nor a negative discriminant
is needed: reducedness with `a > 0` already forces `disc < 0`.) -/
theorem reducedUnique_holds : ReducedUnique := by
  intro F G hF hG hd ha hM
  obtain ⟨M, hMdet, hMact⟩ := hM
  subst hMact
  exact eq_of_reduced_of_act F M hF hG ha hMdet

/-- **Unconditional form of `eq_of_propEquiv_of_reducedUnique`**. -/
theorem eq_of_propEquiv_of_reduced {F G : ℤ × ℤ × ℤ} (hF : ReducedBoxed F)
    (hG : ReducedBoxed G) (hd : disc F = disc G) (ha : F.1 = G.1)
    (heq : ∃ M : Mat, M.det = 1 ∧ G = act M F) : F = G :=
  reducedUnique_holds F G hF hG hd ha heq

#print axioms reducedUnique_holds
#print axioms eq_of_propEquiv_of_reduced

/-! ## The minimum of a reduced form is its leading coefficient -/

/-- **The minimum.**  For a reduced form with `a > 0` the value `a` is the
minimum of `q F` on the nonzero vectors. -/
theorem fst_le_q (F : ℤ × ℤ × ℤ) (hF : ReducedBoxed F) (h : 0 < F.1) {x y : ℤ}
    (hne : x ≠ 0 ∨ y ≠ 0) : F.1 ≤ q F x y := by
  obtain ⟨⟨hb, hac⟩, -, -⟩ := hF
  have hq : q F x y = F.1 * x ^ 2 + F.2.1 * x * y + F.2.2 * y ^ 2 := rfl
  have hstep : -(F.1 * |x| * |y|) ≤ F.2.1 * x * y := by
    have h0 : -(|F.2.1| * (|x| * |y|)) ≤ F.2.1 * x * y := by
      have h2 : -(F.2.1 * (x * y)) ≤ |F.2.1 * (x * y)| := by
        have h3 := le_abs_self (-(F.2.1 * (x * y)))
        rwa [abs_neg] at h3
      have h4 : |F.2.1 * (x * y)| = |F.2.1| * (|x| * |y|) := by
        rw [abs_mul, abs_mul]
      have h5 : F.2.1 * x * y = F.2.1 * (x * y) := by ring
      rw [h5]
      linarith only [h2, h4]
    have h6 : |F.2.1| * (|x| * |y|) ≤ F.1 * (|x| * |y|) :=
      mul_le_mul_of_nonneg_right hb (mul_nonneg (abs_nonneg _) (abs_nonneg _))
    have h7 : F.1 * (|x| * |y|) = F.1 * |x| * |y| := by ring
    linarith only [h0, h6, h7]
  have hc2 : F.1 * y ^ 2 ≤ F.2.2 * y ^ 2 := by
    have h0 : (0:ℤ) ≤ y ^ 2 := sq_nonneg y
    nlinarith only [hac, h0]
  have hkey : 1 ≤ |x| ^ 2 - |x| * |y| + |y| ^ 2 := by
    rcases lt_or_ge |x| |y| with hltl | hle
    · rcases eq_or_ne y 0 with hy0 | hy0
      · rw [hy0, abs_zero] at hltl
        have hx0 : x = 0 := abs_eq_zero.mp (le_antisymm (le_of_lt hltl) (abs_nonneg x))
        rcases hne with h1 | h1
        · exact absurd hx0 h1
        · exact absurd hy0 h1
      · have hy1 : 1 ≤ |y| := Int.one_le_abs hy0
        have h9 : 1 ≤ |y| - |x| := by omega
        have h8 : |y| * 1 ≤ |y| * (|y| - |x|) :=
          mul_le_mul_of_nonneg_left h9 (abs_nonneg y)
        have h8' : |x| * |y| = |y| * |x| := by ring
        nlinarith only [h8, h8', hy1, abs_nonneg x, abs_nonneg y]
    · rcases eq_or_ne x 0 with hx0 | hx0
      · rcases hne with h1 | h1
        · exact absurd hx0 h1
        · rw [hx0, abs_zero] at hle
          have hy0 : y = 0 := abs_eq_zero.mp (le_antisymm hle (abs_nonneg y))
          exact absurd hy0 h1
      · have hx1 : 1 ≤ |x| := Int.one_le_abs hx0
        rcases eq_or_ne y 0 with hy0 | hy0
        · rw [hy0, abs_zero]
          nlinarith only [hx1]
        · have hy1 : 1 ≤ |y| := Int.one_le_abs hy0
          have h8 : |x| * |y| ≤ |x| * |x| :=
            mul_le_mul_of_nonneg_left hle (abs_nonneg _)
          nlinarith only [hy1, h8, abs_nonneg x, abs_nonneg y]
  rw [hq]
  nlinarith only [hstep, hc2, hkey, h, sq_abs x, sq_abs y]

/-! ## Equal leading coefficients, without assuming it -/

/-- The inverse-matrix relation: `F` evaluated at `(x,y)` is `M · F` evaluated
at the inverse image. -/
theorem q_back (F : ℤ × ℤ × ℤ) (M : Mat) (hdet : M.det = 1) (x y : ℤ) :
    q F x y = q (act M F) (M.s * x - M.q * y) (-(M.r * x) + M.p * y) := by
  have hd : M.p * M.s - M.q * M.r = 1 := by simpa [Mat.det] using hdet
  rw [q_act]
  have h1 : M.p * (M.s * x - M.q * y) + M.q * (-(M.r * x) + M.p * y) = x := by
    have h1' : M.p * (M.s * x - M.q * y) + M.q * (-(M.r * x) + M.p * y)
        = (M.p * M.s - M.q * M.r) * x := by ring
    rw [h1', hd, one_mul]
  have h2 : M.r * (M.s * x - M.q * y) + M.s * (-(M.r * x) + M.p * y) = y := by
    have h2' : M.r * (M.s * x - M.q * y) + M.s * (-(M.r * x) + M.p * y)
        = (M.p * M.s - M.q * M.r) * y := by ring
    rw [h2', hd, one_mul]
  rw [h1, h2]

/-- **Leading coefficients of properly equivalent reduced forms agree**, as long
as `F.1 > 0`: both are the minimum of the class. -/
theorem fst_eq_of_pos (F : ℤ × ℤ × ℤ) (M : Mat) (hF : ReducedBoxed F)
    (hG : ReducedBoxed (act M F)) (hpos : 0 < F.1) (hdet : M.det = 1) :
    F.1 = (act M F).1 := by
  have hd : M.p * M.s - M.q * M.r = 1 := by simpa [Mat.det] using hdet
  have he1 : (act M F).1 = q F M.p M.r := rfl
  have hne1 : M.p ≠ 0 ∨ M.r ≠ 0 := by
    rcases eq_or_ne M.p 0 with h | h
    · right
      intro hr
      rw [h, hr] at hd
      linarith only [hd]
    · exact Or.inl h
  have hne2 : M.s ≠ 0 ∨ -M.r ≠ 0 := by
    rcases eq_or_ne M.s 0 with h | h
    · right
      intro hr
      have hr0 : M.r = 0 := by linarith only [hr]
      rw [h, hr0] at hd
      linarith only [hd]
    · exact Or.inl h
  have h1 : F.1 ≤ (act M F).1 := by
    rw [he1]
    exact fst_le_q F hF hpos hne1
  have hGA : 0 < (act M F).1 := lt_of_lt_of_le hpos h1
  have h2 : (act M F).1 ≤ F.1 := by
    have hmin : (act M F).1 ≤ q (act M F) M.s (-M.r) := fst_le_q (act M F) hG hGA hne2
    have hthis : q F 1 0 = q (act M F) M.s (-M.r) := by
      rw [q_back F M hdet 1 0]
      have h2 : M.s * 1 - M.q * 0 = M.s := by ring
      have h3 : -(M.r * 1) + M.p * 0 = -M.r := by ring
      rw [h2, h3]
    have hq10 : q F 1 0 = F.1 := by simp [q]
    rw [← hthis, hq10] at hmin
    exact hmin
  exact le_antisymm h1 h2

/-- **Uniqueness of the reduced representative, with no leading-coefficient
hypothesis** (only a negative discriminant, which is what the A343099
application has). -/
theorem eq_of_reduced_of_act_of_disc_neg (F : ℤ × ℤ × ℤ) (M : Mat)
    (hF : ReducedBoxed F) (hG : ReducedBoxed (act M F)) (hneg : disc F < 0)
    (hdet : M.det = 1) : F = act M F := by
  obtain ⟨⟨hb, hac⟩, hFbd, hFcd⟩ := hF
  have ha0 : 0 ≤ F.1 := le_trans (abs_nonneg F.2.1) hb
  have hpos : 0 < F.1 := by
    rcases eq_or_lt_of_le ha0 with h | h
    · exfalso
      have hza : F.1 = 0 := h.symm
      have hb0 : F.2.1 = 0 := by
        have h1 : |F.2.1| ≤ 0 := by rw [← hza]; exact hb
        exact abs_eq_zero.mp (le_antisymm h1 (abs_nonneg _))
      rw [disc, hza, hb0] at hneg
      simp at hneg
    · exact h
  exact eq_of_reduced_of_act F M ⟨⟨hb, hac⟩, hFbd, hFcd⟩ hG
    (fst_eq_of_pos F M ⟨⟨hb, hac⟩, hFbd, hFcd⟩ hG hpos hdet) hdet

/-- **Uniqueness of the reduced representative in a proper class**, with no
leading-coefficient hypothesis and no primitivity hypothesis: for a negative
discriminant, membership in a proper class determines the reduced form. -/
theorem eq_of_reduced_of_disc_neg {F G : ℤ × ℤ × ℤ} (hF : ReducedBoxed F)
    (hG : ReducedBoxed G) (hd : disc F = disc G) (hneg : disc F < 0)
    (heq : ∃ M : Mat, M.det = 1 ∧ G = act M F) : F = G := by
  obtain ⟨M, hdet, hMG⟩ := heq
  subst hMG
  exact eq_of_reduced_of_act_of_disc_neg F M hF hG hneg hdet

/-- **`reducedPrimFormTriples` is a set of representatives.**  Two members of
`A343099.reducedPrimFormTriples n` (`n > 0`) that are properly equivalent are
equal: the finset counts proper classes, not just reduced forms.  Together with
`A343099Red.reducedPrimFormTriples_complete` (every reduced primitive form of
discriminant `-n` lies in the finset) this is exactly the injectivity half of
the classical correspondence, with no hypothesis left over. -/
theorem eq_of_mem_reducedPrimFormTriples {n : ℕ} {F G : ℤ × ℤ × ℤ}
    (hF : F ∈ A343099.reducedPrimFormTriples n)
    (hG : G ∈ A343099.reducedPrimFormTriples n)
    (heq : ∃ M : Mat, M.det = 1 ∧ G = act M F) : F = G := by
  simp only [A343099.reducedPrimFormTriples, Finset.mem_filter, Finset.mem_product,
    Finset.mem_Icc] at hF hG
  obtain ⟨⟨⟨ha1F, hanF⟩, -, -⟩, hdF, hbF, hcF, hs1F, hs2F, -⟩ := hF
  obtain ⟨⟨⟨ha1G, hanG⟩, -, -⟩, hdG, hbG, hcG, hs1G, hs2G, -⟩ := hG
  have hboxF : ReducedBoxed F := ⟨⟨hbF, hcF⟩, hs1F, hs2F⟩
  have hboxG : ReducedBoxed G := ⟨⟨hbG, hcG⟩, hs1G, hs2G⟩
  have hn1 : 0 < n := by omega
  have hneg : disc F < 0 := by
    simp only [disc]
    rw [hdF]
    have hnn : (0:ℤ) < (n:ℤ) := by exact_mod_cast hn1
    linarith only [hnn]
  have hdFG : disc F = disc G := by
    simp only [disc]
    rw [hdF, hdG]
  exact eq_of_reduced_of_disc_neg hboxF hboxG hdFG hneg heq

#print axioms fst_le_q
#print axioms fst_eq_of_pos
#print axioms eq_of_reduced_of_act_of_disc_neg
#print axioms eq_of_reduced_of_disc_neg
#print axioms eq_of_mem_reducedPrimFormTriples

end A343099Red

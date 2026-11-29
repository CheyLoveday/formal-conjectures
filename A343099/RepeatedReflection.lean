import A343099.AmbiguousForms
import A343099.BasisChange
import A343099.HalvedReduced
import A343099.InteriorReduction
import A343099.StructuralComparison

/-!
# A343099: repeated absolute coordinates force a boundary form

Structural half of the strict-interior witness: a primitive three-square
representation of `n ≡ 3 (mod 8)` with two coordinates equal in absolute value
can never produce a *strictly interior* reduced primitive form of discriminant
`-n`.

Mechanism.  Let `v` be a primitive vector of norm `n`, `(u,w)` a normalized
basis of `v^⊥` with `u × w = v`, and `F = (|u|²/2, u·w, |w|²/2)` the halved
Gram form.  A coordinate reflection `S` fixing `v` (possible exactly when two
coordinates of `v` agree in absolute value) maps `(u,w)` to another pair
`(u',w')` with the *same* Gram matrix but with `u' × w' = -v`.  Comparing the
two bases gives an integral `2 × 2` matrix `N` with `Nᵗ G N = G` and
`det N = -1`: an *improper self-equivalence* of `F`.  Hence the proper class of
`F` is ambiguous; the reduced representative `t` of that class satisfies
`t ~ t⁻¹` properly.  But for a strictly interior reduced form `t` the mirror
`(a,-b,c)` is again reduced, and uniqueness of reduced representatives forces
`t = (a,-b,c)`, i.e. `b = 0`, impossible for odd discriminant.
-/

set_option maxRecDepth 100000
set_option maxHeartbeats 4000000

namespace A343099Rep

open A343099.GaussBasis A343099Red

/-! ## 1. Vector algebra for the halved Gram form -/

lemma nrm_add_smul (u w : ℤ × ℤ × ℤ) (x y : ℤ) :
    nrm (vadd (vsmul x u) (vsmul y w))
      = x ^ 2 * nrm u + 2 * x * y * dot u w + y ^ 2 * nrm w := by
  simp only [nrm, dot, vadd, vsmul]; ring

/-- Recombination of coefficients in the basis `(u,w)`. -/
lemma combine_vsmul (u w : ℤ × ℤ × ℤ) (α β γ δ x y : ℤ) :
    vadd (vsmul (α * x + γ * y) u) (vsmul (β * x + δ * y) w)
      = vadd (vsmul x (vadd (vsmul α u) (vsmul β w)))
          (vsmul y (vadd (vsmul γ u) (vsmul δ w))) := by
  simp only [vadd, vsmul]
  refine Prod.ext ?_ (Prod.ext ?_ ?_) <;> ring

/-- The halved Gram form, doubled, is the norm of the corresponding vector. -/
lemma two_mul_q_halved {u w : ℤ × ℤ × ℤ} (h2u : 2 ∣ nrm u) (h2w : 2 ∣ nrm w) (x y : ℤ) :
    2 * q (nrm u / 2, dot u w, nrm w / 2) x y
      = nrm (vadd (vsmul x u) (vsmul y w)) := by
  set A : ℤ := nrm u / 2 with hA
  set C : ℤ := nrm w / 2 with hC
  have hu : nrm u = 2 * A := by rw [hA]; exact A343099.BasisChange.eq_two_mul_ediv_two h2u
  have hw : nrm w = 2 * C := by rw [hC]; exact A343099.BasisChange.eq_two_mul_ediv_two h2w
  rw [nrm_add_smul, hu, hw]
  simp only [q]
  ring

/-! ## 2. Coordinate reflections -/

/-- Componentwise negation. -/
def neg3 (a : ℤ × ℤ × ℤ) : ℤ × ℤ × ℤ := (-a.1, -a.2.1, -a.2.2)

/-- The mirror matrix `diag(1,-1)`. -/
def Dm : Mat := ⟨1, 0, 0, -1⟩

lemma Dm_det : Dm.det = -1 := by simp only [Dm, Mat.det]; ring

lemma Dm_act (G : ℤ × ℤ × ℤ) : act Dm G = (G.1, -G.2.1, G.2.2) := by
  refine Prod.ext ?_ (Prod.ext ?_ ?_) <;> simp only [Dm, act] <;> ring

/-- Reflection interchanging coordinates `1,2` (with sign twist `σ`). -/
def ref12 (σ : ℤ) (a : ℤ × ℤ × ℤ) : ℤ × ℤ × ℤ := (σ * a.2.1, σ * a.1, a.2.2)

/-- Reflection interchanging coordinates `1,3` (with sign twist `σ`). -/
def ref13 (σ : ℤ) (a : ℤ × ℤ × ℤ) : ℤ × ℤ × ℤ := (σ * a.2.2, a.2.1, σ * a.1)

/-- Reflection interchanging coordinates `2,3` (with sign twist `σ`). -/
def ref23 (σ : ℤ) (a : ℤ × ℤ × ℤ) : ℤ × ℤ × ℤ := (a.1, σ * a.2.2, σ * a.2.1)

lemma eq_one_or_neg_one {σ : ℤ} (h : σ * σ = 1) : σ = 1 ∨ σ = -1 := by
  have h0 : (σ - 1) * (σ + 1) = 0 := by nlinarith [h]
  rcases mul_eq_zero.mp h0 with h1 | h1 <;> omega

lemma dot_ref12 {σ : ℤ} (hσ : σ * σ = 1) (a b : ℤ × ℤ × ℤ) :
    dot (ref12 σ a) (ref12 σ b) = dot a b := by
  rcases eq_one_or_neg_one hσ with rfl | rfl <;> simp only [ref12, dot] <;> ring

lemma dot_ref13 {σ : ℤ} (hσ : σ * σ = 1) (a b : ℤ × ℤ × ℤ) :
    dot (ref13 σ a) (ref13 σ b) = dot a b := by
  rcases eq_one_or_neg_one hσ with rfl | rfl <;> simp only [ref13, dot] <;> ring

lemma dot_ref23 {σ : ℤ} (hσ : σ * σ = 1) (a b : ℤ × ℤ × ℤ) :
    dot (ref23 σ a) (ref23 σ b) = dot a b := by
  rcases eq_one_or_neg_one hσ with rfl | rfl <;> simp only [ref23, dot] <;> ring

lemma cross_ref12 {σ : ℤ} (hσ : σ * σ = 1) (a b : ℤ × ℤ × ℤ) :
    cross (ref12 σ a) (ref12 σ b) = neg3 (ref12 σ (cross a b)) := by
  rcases eq_one_or_neg_one hσ with rfl | rfl <;>
    refine Prod.ext ?_ (Prod.ext ?_ ?_) <;>
    simp only [ref12, cross, neg3] <;> ring

lemma cross_ref13 {σ : ℤ} (hσ : σ * σ = 1) (a b : ℤ × ℤ × ℤ) :
    cross (ref13 σ a) (ref13 σ b) = neg3 (ref13 σ (cross a b)) := by
  rcases eq_one_or_neg_one hσ with rfl | rfl <;>
    refine Prod.ext ?_ (Prod.ext ?_ ?_) <;>
    simp only [ref13, cross, neg3] <;> ring

lemma cross_ref23 {σ : ℤ} (hσ : σ * σ = 1) (a b : ℤ × ℤ × ℤ) :
    cross (ref23 σ a) (ref23 σ b) = neg3 (ref23 σ (cross a b)) := by
  rcases eq_one_or_neg_one hσ with rfl | rfl <;>
    refine Prod.ext ?_ (Prod.ext ?_ ?_) <;>
    simp only [ref23, cross, neg3] <;> ring

/-- The mirror data package: same Gram data, opposite orientation. -/
structure MirrorData (u w v u' w' : ℤ × ℤ × ℤ) : Prop where
  dot_left : dot u' v = 0
  dot_right : dot w' v = 0
  cross_eq : cross u' w' = neg3 v
  nrm_left : nrm u' = nrm u
  dot_mid : dot u' w' = dot u w
  nrm_right : nrm w' = nrm w

lemma mirror12 {σ : ℤ} (hσ : σ * σ = 1) {v u w : ℤ × ℤ × ℤ} (hfix : ref12 σ v = v)
    (hu : dot u v = 0) (hw : dot w v = 0) (hcross : cross u w = v) :
    MirrorData u w v (ref12 σ u) (ref12 σ w) := by
  have hv : v = ref12 σ v := hfix.symm
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · rw [hv, dot_ref12 hσ]; exact hu
  · rw [hv, dot_ref12 hσ]; exact hw
  · rw [cross_ref12 hσ, hcross, hfix]
  · exact dot_ref12 hσ u u
  · exact dot_ref12 hσ u w
  · exact dot_ref12 hσ w w

lemma mirror13 {σ : ℤ} (hσ : σ * σ = 1) {v u w : ℤ × ℤ × ℤ} (hfix : ref13 σ v = v)
    (hu : dot u v = 0) (hw : dot w v = 0) (hcross : cross u w = v) :
    MirrorData u w v (ref13 σ u) (ref13 σ w) := by
  have hv : v = ref13 σ v := hfix.symm
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · rw [hv, dot_ref13 hσ]; exact hu
  · rw [hv, dot_ref13 hσ]; exact hw
  · rw [cross_ref13 hσ, hcross, hfix]
  · exact dot_ref13 hσ u u
  · exact dot_ref13 hσ u w
  · exact dot_ref13 hσ w w

lemma mirror23 {σ : ℤ} (hσ : σ * σ = 1) {v u w : ℤ × ℤ × ℤ} (hfix : ref23 σ v = v)
    (hu : dot u v = 0) (hw : dot w v = 0) (hcross : cross u w = v) :
    MirrorData u w v (ref23 σ u) (ref23 σ w) := by
  have hv : v = ref23 σ v := hfix.symm
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · rw [hv, dot_ref23 hσ]; exact hu
  · rw [hv, dot_ref23 hσ]; exact hw
  · rw [cross_ref23 hσ, hcross, hfix]
  · exact dot_ref23 hσ u u
  · exact dot_ref23 hσ u w
  · exact dot_ref23 hσ w w

/-! ## 3. The core algebraic step -/

/-- **A mirror pair yields an improper self-equivalence.**  If `(u',w')` spans
the same complement lattice with the same Gram data but the opposite
orientation (`u' × w' = -v`), then the halved form `F` is improperly
self-equivalent, so no strictly interior reduced form can be a proper transform
of `act M F`. -/
theorem not_strictInt_of_mirror {n : ℕ} (hn8 : n % 8 = 3)
    {v u w u' w' : ℤ × ℤ × ℤ} {M : Mat}
    (hprim : Int.gcd v.1 (Int.gcd v.2.1 v.2.2) = 1) (hv : nrm v = (n : ℤ))
    (hu : dot u v = 0) (hw : dot w v = 0) (hcross : cross u w = v)
    (hd : MirrorData u w v u' w')
    (hM : M.det = 1)
    (ht : act M (nrm u / 2, dot u w, nrm w / 2) ∈ A343099.reducedPrimFormTriples n) :
    ¬ A343099.Ambig.StrictInt (act M (nrm u / 2, dot u w, nrm w / 2)) := by
  obtain ⟨hu', hw', hcross', hnu, hdw, hnw⟩ := hd
  have hn0 : 0 < n := by omega
  have hvne : v ≠ 0 := ne_zero_of_primitive hprim
  have h2u : 2 ∣ nrm u := even_nrm_of_orth hn8 hv hu
  have h2w : 2 ∣ nrm w := even_nrm_of_orth hn8 hv hw
  -- `(u',w')` lies in the span of `(u,w)`
  obtain ⟨α, β, hu'eq⟩ := (span_eq_orthogonal_of_cross v hprim hcross u').mp hu'
  obtain ⟨γ, δ, hw'eq⟩ := (span_eq_orthogonal_of_cross v hprim hcross w').mp hw'
  -- the base change has determinant `-1`
  have hcrossdet : vsmul (α * δ - β * γ) v = neg3 v := by
    have h' := hcross'
    rw [hu'eq, hw'eq, cross_vadd_vsmul] at h'
    rwa [hcross] at h'
  have hdetN : α * δ - β * γ = -1 := by
    have e1 : (α * δ - β * γ) * v.1 = -v.1 := by
      have h := congrArg Prod.fst hcrossdet; simpa only [vsmul, neg3] using h
    have e2 : (α * δ - β * γ) * v.2.1 = -v.2.1 := by
      have h := congrArg (fun p : ℤ × ℤ × ℤ => p.2.1) hcrossdet
      simpa only [vsmul, neg3] using h
    have e3 : (α * δ - β * γ) * v.2.2 = -v.2.2 := by
      have h := congrArg (fun p : ℤ × ℤ × ℤ => p.2.2) hcrossdet
      simpa only [vsmul, neg3] using h
    have key : ∀ r : ℤ, (α * δ - β * γ) * r = -r → r ≠ 0 → α * δ - β * γ = -1 := by
      intro r hr hr0
      have hzero : (α * δ - β * γ + 1) * r = 0 := by rw [add_mul, one_mul, hr]; ring
      rcases mul_eq_zero.mp hzero with h | h
      · linarith
      · exact absurd h hr0
    rcases eq_or_ne v.1 0 with h1 | h1
    · rcases eq_or_ne v.2.1 0 with h2 | h2
      · refine key v.2.2 e3 ?_
        intro h3
        exact hvne (Prod.ext h1 (Prod.ext h2 h3))
      · exact key v.2.1 e2 h2
    · exact key v.1 e1 h1
  set F : ℤ × ℤ × ℤ := (nrm u / 2, dot u w, nrm w / 2) with hF
  change ¬ A343099.Ambig.StrictInt (act M F)
  set N : Mat := ⟨α, γ, β, δ⟩ with hN
  have hNdet : N.det = -1 := by simp only [hN, Mat.det]; linarith
  -- the halved form is self-equivalent through the determinant `-1` matrix `N`
  have hNF : act N F = F := by
    apply ext_of_q
    intro x y
    rw [q_act]
    show q F (α * x + γ * y) (β * x + δ * y) = q F x y
    have hcombine : vadd (vsmul (α * x + γ * y) u) (vsmul (β * x + δ * y) w)
        = vadd (vsmul x u') (vsmul y w') := by
      rw [hu'eq, hw'eq, combine_vsmul]
    have hgram : nrm (vadd (vsmul x u') (vsmul y w'))
        = nrm (vadd (vsmul x u) (vsmul y w)) := by
      rw [nrm_add_smul, nrm_add_smul, hnu, hdw, hnw]
    have key : 2 * q (nrm u / 2, dot u w, nrm w / 2) (α * x + γ * y) (β * x + δ * y)
        = 2 * q (nrm u / 2, dot u w, nrm w / 2) x y := by
      rw [two_mul_q_halved h2u h2w, two_mul_q_halved h2u h2w, hcombine, hgram]
    linarith
  have hinv : act (A343099Red.inv M) (act M F) = F := by
    rw [act_act, A343099Red.mul_inv M (Or.inl hM), act_id]
  have hdetInv : (A343099Red.inv M).det = 1 := by
    rw [A343099.BasisChange.det_inv, hM]; ring
  -- the mirror of `act M F` is a proper transform of `act M F`
  have hmirror : ((act M F).1, -(act M F).2.1, (act M F).2.2)
      = act (Mat.mul (A343099Red.inv M) (Mat.mul N (Mat.mul M Dm))) (act M F) := by
    calc ((act M F).1, -(act M F).2.1, (act M F).2.2)
        = act Dm (act M F) := (Dm_act _).symm
      _ = act (Mat.mul M Dm) F := act_act Dm M F
      _ = act (Mat.mul M Dm) (act N F) := by rw [hNF]
      _ = act (Mat.mul N (Mat.mul M Dm)) F := act_act (Mat.mul M Dm) N F
      _ = act (Mat.mul N (Mat.mul M Dm)) (act (A343099Red.inv M) (act M F)) := by
            rw [hinv]
      _ = act (Mat.mul (A343099Red.inv M) (Mat.mul N (Mat.mul M Dm))) (act M F) :=
            act_act (Mat.mul N (Mat.mul M Dm)) (A343099Red.inv M) (act M F)
  have hKdet : (Mat.mul (A343099Red.inv M) (Mat.mul N (Mat.mul M Dm))).det = 1 := by
    rw [Mat.det_mul, Mat.det_mul, Mat.det_mul, hdetInv, hNdet, hM, Dm_det]; ring
  rintro ⟨hb1, hb2⟩
  -- the reduced box of `act M F`
  have htbox : ReducedBoxed (act M F) := by
    simp only [A343099.reducedPrimFormTriples, Finset.mem_filter, Finset.mem_product,
      Finset.mem_Icc] at ht
    obtain ⟨-, -, hb, hac, hs1, hs2, -⟩ := ht
    exact ⟨⟨hb, hac⟩, hs1, hs2⟩
  have htdisc : disc (act M F) = -(n : ℤ) := by
    simp only [A343099.reducedPrimFormTriples, Finset.mem_filter, Finset.mem_product,
      Finset.mem_Icc] at ht
    obtain ⟨-, hd', -⟩ := ht
    exact hd'
  -- the mirror is reduced as well
  have hmirbox : ReducedBoxed ((act M F).1, -(act M F).2.1, (act M F).2.2) := by
    refine ⟨⟨?_, ?_⟩, ?_, ?_⟩
    · show |(-(act M F).2.1)| ≤ (act M F).1
      rw [abs_neg]; linarith
    · show (act M F).1 ≤ (act M F).2.2
      linarith
    · show (act M F).1 = |(-(act M F).2.1)| → 0 ≤ -(act M F).2.1
      intro h
      rw [abs_neg] at h
      omega
    · show (act M F).1 = (act M F).2.2 → 0 ≤ -(act M F).2.1
      intro h
      omega
  have hmirdisc : disc ((act M F).1, -(act M F).2.1, (act M F).2.2) = disc (act M F) := by
    conv_lhs => rw [(Dm_act (act M F)).symm]
    rw [disc_act, Dm_det]
    norm_num
  have hneg : disc (act M F) < 0 := by
    rw [htdisc]
    have : (0 : ℤ) < (n : ℤ) := by exact_mod_cast hn0
    linarith
  have heqform : act M F = ((act M F).1, -(act M F).2.1, (act M F).2.2) :=
    eq_of_reduced_of_disc_neg htbox hmirbox hmirdisc.symm hneg
      ⟨_, hKdet, hmirror⟩
  -- hence the middle coefficient vanishes, so `n` is divisible by `4`
  have hbzero : (act M F).2.1 = 0 := by
    have h := congrArg (fun p : ℤ × ℤ × ℤ => p.2.1) heqform
    simp only at h
    linarith
  have h4 : (4 : ℤ) * ((act M F).1 * (act M F).2.2) = (n : ℤ) := by
    have h := htdisc
    simp only [disc] at h
    rw [hbzero] at h
    linarith
  have h4dvd : (4 : ℕ) ∣ n := by
    have hz : (4 : ℤ) ∣ (n : ℤ) := ⟨(act M F).1 * (act M F).2.2, by linarith [h4]⟩
    exact Int.natCast_dvd_natCast.mp hz
  obtain ⟨k, hk⟩ := h4dvd
  omega


/-! ## 4. From a repeated absolute coordinate to the mirror data -/

/-- **Repeated absolute coordinates force a non-interior class.**
For a primitive representation `v` of `n ≡ 3 (mod 8)` and any normalized
complementary pair, if two coordinates of `v` agree in absolute value then no
strictly interior reduced form can be a proper transform of the halved Gram
form. -/
theorem not_strictInt_of_repeated {n : ℕ} (hn8 : n % 8 = 3)
    {v u w : ℤ × ℤ × ℤ} {M : Mat}
    (hprim : Int.gcd v.1 (Int.gcd v.2.1 v.2.2) = 1) (hv : nrm v = (n : ℤ))
    (hu : dot u v = 0) (hw : dot w v = 0) (hcross : cross u w = v)
    (hM : M.det = 1)
    (ht : act M (nrm u / 2, dot u w, nrm w / 2) ∈ A343099.reducedPrimFormTriples n)
    (hrep : v.1 ^ 2 = v.2.1 ^ 2 ∨ v.2.1 ^ 2 = v.2.2 ^ 2 ∨ v.1 ^ 2 = v.2.2 ^ 2) :
    ¬ A343099.Ambig.StrictInt (act M (nrm u / 2, dot u w, nrm w / 2)) := by
  have hσ : (1 : ℤ) * 1 = 1 := by norm_num
  have hσ' : (-1 : ℤ) * (-1) = 1 := by norm_num
  rcases hrep with h | h | h
  · have hfac : (v.1 - v.2.1) * (v.1 + v.2.1) = 0 := by nlinarith [h]
    rcases mul_eq_zero.mp hfac with hz | hz
    · have hfix : ref12 1 v = v := by
        refine Prod.ext ?_ (Prod.ext ?_ ?_)
        · show (1 : ℤ) * v.2.1 = v.1
          rw [one_mul]; linarith
        · show (1 : ℤ) * v.1 = v.2.1
          rw [one_mul]; linarith
        · rfl
      exact not_strictInt_of_mirror hn8 hprim hv hu hw hcross
        (mirror12 hσ hfix hu hw hcross) hM ht
    · have hfix : ref12 (-1) v = v := by
        refine Prod.ext ?_ (Prod.ext ?_ ?_)
        · show (-1 : ℤ) * v.2.1 = v.1
          rw [neg_one_mul]; linarith
        · show (-1 : ℤ) * v.1 = v.2.1
          rw [neg_one_mul]; linarith
        · rfl
      exact not_strictInt_of_mirror hn8 hprim hv hu hw hcross
        (mirror12 hσ' hfix hu hw hcross) hM ht
  · have hfac : (v.2.1 - v.2.2) * (v.2.1 + v.2.2) = 0 := by nlinarith [h]
    rcases mul_eq_zero.mp hfac with hz | hz
    · have hfix : ref23 1 v = v := by
        refine Prod.ext ?_ (Prod.ext ?_ ?_)
        · rfl
        · show (1 : ℤ) * v.2.2 = v.2.1
          rw [one_mul]; linarith
        · show (1 : ℤ) * v.2.1 = v.2.2
          rw [one_mul]; linarith
      exact not_strictInt_of_mirror hn8 hprim hv hu hw hcross
        (mirror23 hσ hfix hu hw hcross) hM ht
    · have hfix : ref23 (-1) v = v := by
        refine Prod.ext ?_ (Prod.ext ?_ ?_)
        · rfl
        · show (-1 : ℤ) * v.2.2 = v.2.1
          rw [neg_one_mul]; linarith
        · show (-1 : ℤ) * v.2.1 = v.2.2
          rw [neg_one_mul]; linarith
      exact not_strictInt_of_mirror hn8 hprim hv hu hw hcross
        (mirror23 hσ' hfix hu hw hcross) hM ht
  · have hfac : (v.1 - v.2.2) * (v.1 + v.2.2) = 0 := by nlinarith [h]
    rcases mul_eq_zero.mp hfac with hz | hz
    · have hfix : ref13 1 v = v := by
        refine Prod.ext ?_ (Prod.ext ?_ ?_)
        · show (1 : ℤ) * v.2.2 = v.1
          rw [one_mul]; linarith
        · rfl
        · show (1 : ℤ) * v.1 = v.2.2
          rw [one_mul]; linarith
      exact not_strictInt_of_mirror hn8 hprim hv hu hw hcross
        (mirror13 hσ hfix hu hw hcross) hM ht
    · have hfix : ref13 (-1) v = v := by
        refine Prod.ext ?_ (Prod.ext ?_ ?_)
        · show (-1 : ℤ) * v.2.2 = v.1
          rw [neg_one_mul]; linarith
        · rfl
        · show (-1 : ℤ) * v.1 = v.2.2
          rw [neg_one_mul]; linarith
      exact not_strictInt_of_mirror hn8 hprim hv hu hw hcross
        (mirror13 hσ' hfix hu hw hcross) hM ht

/-- The same statement with the complementary pair existentially quantified:
the assignment `v ↦` reduced form of its halved complement form is *never*
strictly interior on representations with a repeated absolute coordinate. -/
theorem not_strictInt_of_class_mem {n : ℕ} (hn8 : n % 8 = 3)
    {v : ℤ × ℤ × ℤ} (hprim : Int.gcd v.1 (Int.gcd v.2.1 v.2.2) = 1)
    (hv : nrm v = (n : ℤ))
    (hrep : v.1 ^ 2 = v.2.1 ^ 2 ∨ v.2.1 ^ 2 = v.2.2 ^ 2 ∨ v.1 ^ 2 = v.2.2 ^ 2)
    {t : ℤ × ℤ × ℤ} (ht : t ∈ A343099.reducedPrimFormTriples n)
    (hclass : ∃ u w M, dot u v = 0 ∧ dot w v = 0 ∧ cross u w = v ∧ M.det = 1 ∧
      t = act M (nrm u / 2, dot u w, nrm w / 2)) :
    ¬ A343099.Ambig.StrictInt t := by
  obtain ⟨u, w, M, hu, hw, hcross, hM, rfl⟩ := hclass
  exact not_strictInt_of_repeated hn8 hprim hv hu hw hcross hM ht hrep

/-- **A repeated absolute coordinate produces an ambiguous (boundary) class**,
in the project's own vocabulary: `|b| = a` or `a = c` for the reduced
representative. -/
theorem ambig_of_repeated {n : ℕ} (hn8 : n % 8 = 3)
    {v u w : ℤ × ℤ × ℤ} {M : Mat}
    (hprim : Int.gcd v.1 (Int.gcd v.2.1 v.2.2) = 1) (hv : nrm v = (n : ℤ))
    (hu : dot u v = 0) (hw : dot w v = 0) (hcross : cross u w = v)
    (hM : M.det = 1)
    (ht : act M (nrm u / 2, dot u w, nrm w / 2) ∈ A343099.reducedPrimFormTriples n)
    (hrep : v.1 ^ 2 = v.2.1 ^ 2 ∨ v.2.1 ^ 2 = v.2.2 ^ 2 ∨ v.1 ^ 2 = v.2.2 ^ 2) :
    A343099.Ambig.Ambig (act M (nrm u / 2, dot u w, nrm w / 2)) := by
  have h := not_strictInt_of_repeated hn8 hprim hv hu hw hcross hM ht hrep
  have hbox : |(act M (nrm u / 2, dot u w, nrm w / 2)).2.1|
      ≤ (act M (nrm u / 2, dot u w, nrm w / 2)).1 ∧
      (act M (nrm u / 2, dot u w, nrm w / 2)).1
      ≤ (act M (nrm u / 2, dot u w, nrm w / 2)).2.2 := by
    simp only [A343099.reducedPrimFormTriples, Finset.mem_filter, Finset.mem_product,
      Finset.mem_Icc] at ht
    obtain ⟨-, -, hb, hac, -, -, -⟩ := ht
    exact ⟨hb, hac⟩
  simp only [A343099.Ambig.StrictInt, not_and_or, not_lt] at h
  rcases h with h | h
  · exact Or.inl (le_antisymm hbox.1 h)
  · exact Or.inr (le_antisymm hbox.2 h)

/-- **A strictly interior class can only be realised with pairwise distinct
absolute coordinates.**  Standalone form of the key consequence used in
`interiorRepWitness_of_classRealization`. -/
theorem distinct_of_strictInt {n : ℕ} (hn8 : n % 8 = 3)
    {v : ℤ × ℤ × ℤ} (hprim : Int.gcd v.1 (Int.gcd v.2.1 v.2.2) = 1)
    (hv : nrm v = (n : ℤ))
    {t : ℤ × ℤ × ℤ} (ht : t ∈ A343099.reducedPrimFormTriples n)
    (hclass : ∃ u w M, dot u v = 0 ∧ dot w v = 0 ∧ cross u w = v ∧ M.det = 1 ∧
      t = act M (nrm u / 2, dot u w, nrm w / 2))
    (hstrict : A343099.Ambig.StrictInt t) :
    ¬ (v.1 ^ 2 = v.2.1 ^ 2 ∨ v.2.1 ^ 2 = v.2.2 ^ 2 ∨ v.1 ^ 2 = v.2.2 ^ 2) := by
  intro hrep
  exact not_strictInt_of_class_mem hn8 hprim hv hrep ht hclass hstrict

/-! ## 5. The remaining gap, and its consequence -/

/-- **The exactly remaining classical input.**  Every strictly interior reduced
primitive form of discriminant `-n`, `n ≡ 3 (mod 8)`, is the reduced
representative of the proper class attached to some primitive three-square
representation of `n`.  This is the strict-interior half of Gauss's
correspondence (equivalently: every binary form of discriminant `-n` embeds in
the standard ternary lattice).  It is the only unproved ingredient below. -/
def ClassRealization : Prop :=
  ∀ (n : ℕ), n % 8 = 3 → ∀ t : ℤ × ℤ × ℤ,
    t ∈ (A343099.reducedPrimFormTriples n).filter A343099.Ambig.StrictInt →
    ∃ v : ℤ × ℤ × ℤ, Int.gcd v.1 (Int.gcd v.2.1 v.2.2) = 1 ∧ nrm v = (n : ℤ) ∧
      ∃ u w M, dot u v = 0 ∧ dot w v = 0 ∧ cross u w = v ∧ M.det = 1 ∧
        t = act M (nrm u / 2, dot u w, nrm w / 2)

/-- **Main result.**  `ClassRealization` implies the strict-interior witness
`A343099.BadUpper.InteriorRepWitness`: distinctness of the three absolute
coordinates is forced by the structural theorem above. -/
theorem interiorRepWitness_of_classRealization (hCR : ClassRealization) :
    A343099.BadUpper.InteriorRepWitness := by
  intro n hn8 t ht
  have ht' : t ∈ A343099.reducedPrimFormTriples n ∧ A343099.Ambig.StrictInt t := by
    simpa only [Finset.mem_filter] using ht
  have h1 : t ∈ A343099.reducedPrimFormTriples n := ht'.1
  have h2 : A343099.Ambig.StrictInt t := ht'.2
  obtain ⟨v, hprim, hv, u, w, M, hu, hw, hcross, hM, hcls⟩ :=
    hCR n hn8 t (by simpa only [Finset.mem_filter] using ht')
  -- `v` has no repeated absolute coordinate
  have hnodup : ¬ (v.1 ^ 2 = v.2.1 ^ 2 ∨ v.2.1 ^ 2 = v.2.2 ^ 2 ∨ v.1 ^ 2 = v.2.2 ^ 2) := by
    intro hrep
    exact not_strictInt_of_class_mem hn8 hprim hv hrep h1
      ⟨u, w, M, hu, hw, hcross, hM, hcls⟩ h2
  have hsum : v.1 ^ 2 + v.2.1 ^ 2 + v.2.2 ^ 2 = (n : ℤ) := by
    rw [← nrm_eq]; exact hv
  obtain ⟨ho1, ho2, ho3⟩ := A343099.odd_natAbs_of_three_mod_eight hn8 hsum
  have e : ∀ x : ℤ, x ^ 2 = ((x.natAbs : ℤ)) ^ 2 := by
    intro x
    rw [← Int.natAbs_sq]
  have hd12 : v.1.natAbs ≠ v.2.1.natAbs := by
    intro h
    apply hnodup
    left
    have hcast : ((v.1.natAbs : ℤ)) = ((v.2.1.natAbs : ℤ)) := by exact_mod_cast h
    rw [e v.1, e v.2.1, hcast]
  have hd23 : v.2.1.natAbs ≠ v.2.2.natAbs := by
    intro h
    apply hnodup
    right; left
    have hcast : ((v.2.1.natAbs : ℤ)) = ((v.2.2.natAbs : ℤ)) := by exact_mod_cast h
    rw [e v.2.1, e v.2.2, hcast]
  have hd13 : v.1.natAbs ≠ v.2.2.natAbs := by
    intro h
    apply hnodup
    right; right
    have hcast : ((v.1.natAbs : ℤ)) = ((v.2.2.natAbs : ℤ)) := by exact_mod_cast h
    rw [e v.1, e v.2.2, hcast]
  have hsum' : v.1.natAbs ^ 2 + v.2.1.natAbs ^ 2 + v.2.2.natAbs ^ 2 = n :=
    A343099.three_squares_natAbs_eq v.1 v.2.1 v.2.2 hsum
  have hrepr : A343099.Representable n := by
    have h := A343099.Orbit.repr_of_distinct_odd (Nat.odd_iff.mp ho1) (Nat.odd_iff.mp ho2)
      (Nat.odd_iff.mp ho3) hd12 hd13 hd23
    rwa [hsum'] at h
  obtain ⟨a, b, c, hab, hbc, hsum2⟩ := hrepr
  exact ⟨2 * a + 1, 2 * b + 1, 2 * c + 1, by omega, by omega, by omega,
    ⟨a, by ring⟩, ⟨b, by ring⟩, ⟨c, by ring⟩, hsum2.symm⟩

/-! ## 6. The witness is exactly the universal upper bound -/

/-- An interior member of `reducedPrimFormTriples n` forces `n > 3`. -/
lemma three_lt_of_mem_interior {n : ℕ} {t : ℤ × ℤ × ℤ}
    (ht : t ∈ (A343099.reducedPrimFormTriples n).filter A343099.Ambig.StrictInt) :
    3 < n := by
  have ht' : t ∈ A343099.reducedPrimFormTriples n ∧ A343099.Ambig.StrictInt t := by
    simpa only [Finset.mem_filter] using ht
  obtain ⟨h1, h2⟩ := ht'.2
  have hmem : t ∈ A343099.reducedPrimFormTriples n := ht'.1
  simp only [A343099.reducedPrimFormTriples, Finset.mem_filter, Finset.mem_product,
    Finset.mem_Icc] at hmem
  obtain ⟨⟨⟨ha1, -⟩, ⟨-, -⟩, ⟨-, -⟩⟩, hd, hb, hac, -, -, -⟩ := hmem
  have hlt := abs_lt.mp h1
  have hsq : t.2.1 ^ 2 < t.1 ^ 2 := by nlinarith [hlt.1, hlt.2]
  have hpos : (0 : ℤ) < t.1 := by linarith
  have hc : t.1 * t.1 < t.1 * t.2.2 := by nlinarith
  nlinarith [hd, hsq, hc]

/-- **The strict-interior witness is exactly the universal bad upper bound.**
Together with `A343099.BadUpper.target_of_interior_witness` this shows that
`InteriorRepWitness` is not weaker than the target bound: the two are
equivalent. -/
theorem interiorRepWitness_iff_target :
    A343099.BadUpper.InteriorRepWitness ↔
      (∀ n : ℕ, A343099.Bad n → 3 < n →
        A343099.hPrim n ≤ 2 ^ (n.primeFactors.card - 1)) := by
  constructor
  · exact A343099.BadUpper.target_of_interior_witness
  · intro hT n hn8 t ht
    by_cases hbad : A343099.Bad n
    · exfalso
      have h3 : 3 < n := three_lt_of_mem_interior ht
      have hzero : ((A343099.reducedPrimFormTriples n).filter A343099.Ambig.StrictInt).card
          = 0 := (A343099.Final.hPrim_le_iff_interior_card hn8).mp (hT n hbad h3)
      have hpos : 0 < ((A343099.reducedPrimFormTriples n).filter
          A343099.Ambig.StrictInt).card := Finset.card_pos.mpr ⟨t, ht⟩
      omega
    · have hrep : A343099.Representable n := by
        by_contra hcon
        exact hbad ⟨hn8, hcon⟩
      obtain ⟨a, b, c, hab, hbc, hsum⟩ := hrep
      exact ⟨2 * a + 1, 2 * b + 1, 2 * c + 1, by omega, by omega, by omega,
        ⟨a, by ring⟩, ⟨b, by ring⟩, ⟨c, by ring⟩, hsum.symm⟩

/-- **Gauss's one-sided count implies the strict-interior witness.**  The
remaining open input of the project (`A343099.OneSidedGauss`) therefore also
discharges `InteriorRepWitness`; the two gaps are the same gap. -/
theorem interiorRepWitness_of_oneSidedGauss (hG : A343099.OneSidedGauss) :
    A343099.BadUpper.InteriorRepWitness :=
  interiorRepWitness_iff_target.mpr fun n hb hn => A343099.hPrim_upper_of_bad hG hb hn

/-! ## 6. Kernel-checked instances (non-vacuity audit) -/

/-- Sanity check: the mirror data of `v = (3,5,5)` (repeated coordinates `2,3`)
with complement basis `u = (5,-3,0)`, `w = (0,1,-1)` really is satisfied — the
structural hypothesis of the main theorem is not vacuous. -/
example : MirrorData (5, -3, 0) (0, 1, -1) ((3, 5, 5) : ℤ × ℤ × ℤ)
    (5, 0, -3) (0, -1, 1) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp only [dot, cross, nrm, neg3] <;> norm_num

/-- End-to-end check at `n = 59`: the primitive representation `v = (3,5,5)` of
`59` has the repeated absolute coordinate `5 = 5`; with the complement basis
`u = (5,-3,0)`, `w = (0,1,-1)` the halved form is `(17,-3,1)`, and the
determinant-one change of variables `⟨0,-1,1,-1⟩` reduces it to `(1,1,15)`.
The main theorem then rules out strict interiority of `(1,1,15)`. -/
example : ¬ A343099.Ambig.StrictInt
    (act (⟨0, -1, 1, -1⟩ : Mat) (nrm (5, -3, 0) / 2, dot (5, -3, 0) (0, 1, -1),
      nrm (0, 1, -1) / 2)) := by
  have hact : act (⟨0, -1, 1, -1⟩ : Mat)
      (nrm (5, -3, 0) / 2, dot (5, -3, 0) (0, 1, -1), nrm (0, 1, -1) / 2)
      = ((1 : ℤ), (1 : ℤ), (15 : ℤ)) := by
    norm_num [act, nrm, dot]
  have hmem0 : ((1 : ℤ), (1 : ℤ), (15 : ℤ)) ∈ A343099.reducedPrimFormTriples 59 := by
    have h0 := A343099.boundary_one_mem (n := 59) (by norm_num)
    simpa using h0
  have hmem : act (⟨0, -1, 1, -1⟩ : Mat)
      (nrm (5, -3, 0) / 2, dot (5, -3, 0) (0, 1, -1), nrm (0, 1, -1) / 2)
      ∈ A343099.reducedPrimFormTriples 59 := by
    rw [hact]; exact hmem0
  exact not_strictInt_of_repeated (n := 59) (by norm_num)
    (v := ((3 : ℤ), (5 : ℤ), (5 : ℤ))) (u := ((5 : ℤ), (-3 : ℤ), (0 : ℤ)))
    (w := ((0 : ℤ), (1 : ℤ), (-1 : ℤ))) (M := (⟨0, -1, 1, -1⟩ : Mat))
    (by decide) (by decide) (by decide) (by decide) (by decide) (by decide)
    hmem (by decide)

/-- Non-vacuity audit of the remaining input: at `n = 59` the strictly interior
triple `(3,-1,5)` *is* the reduced class of the primitive representation
`v = (1,3,7)` (complement basis `u = (3,-1,0)`, `w = (7,0,-1)`, reducing matrix
`⟨2,1,-1,0⟩`), so the hypothesis `ClassRealization` is satisfiable on a real
strictly interior form and the reduction above is not vacuous. -/
example : ∃ v u w : ℤ × ℤ × ℤ, ∃ M : Mat,
    Int.gcd v.1 (Int.gcd v.2.1 v.2.2) = 1 ∧ nrm v = (59 : ℤ) ∧
      dot u v = 0 ∧ dot w v = 0 ∧ cross u w = v ∧ M.det = 1 ∧
      ((3 : ℤ), (-1 : ℤ), (5 : ℤ)) = act M (nrm u / 2, dot u w, nrm w / 2) := by
  refine ⟨((1 : ℤ), (3 : ℤ), (7 : ℤ)), ((3 : ℤ), (-1 : ℤ), (0 : ℤ)),
    ((7 : ℤ), (0 : ℤ), (-1 : ℤ)), (⟨2, 1, -1, 0⟩ : Mat), ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · decide
  · decide
  · decide
  · decide
  · decide
  · decide
  · norm_num [act, nrm, dot]

/-- The conclusion computed explicitly: `(1,1,15)` is a boundary form. -/
example : A343099.Ambig.StrictInt ((1 : ℤ), (1 : ℤ), (15 : ℤ)) = False := by
  simp only [A343099.Ambig.StrictInt]
  norm_num

end A343099Rep

#print axioms A343099Rep.nrm_add_smul
#print axioms A343099Rep.not_strictInt_of_mirror
#print axioms A343099Rep.not_strictInt_of_repeated
#print axioms A343099Rep.not_strictInt_of_class_mem
#print axioms A343099Rep.ambig_of_repeated
#print axioms A343099Rep.distinct_of_strictInt
#print axioms A343099Rep.interiorRepWitness_of_classRealization
#print axioms A343099Rep.three_lt_of_mem_interior
#print axioms A343099Rep.interiorRepWitness_iff_target
#print axioms A343099Rep.interiorRepWitness_of_oneSidedGauss

import A343099.GaussFamilies

/-!
# A343099 / m5 (d7): the sign-rotation orbit count, and `OneSidedGauss` without the `24`

`A343099.GaussFamilies` proves that the `24` maps `(k,b) ↦ signOf b * v ∘ rot k`
act *freely* on the primitive representations of `n ≡ 3 (mod 8)`, `n > 3`
(`fam_inj`, `famSet_card`), but it never identifies the orbits: the `24`-element
families are used only one at a time, and `GaussFormSelection` therefore has to
carry a pairwise-disjointness condition.

This file supplys the missing closure step and derives the orbit count

  `r3prim n = 24 * (number of sign/rotation orbits of primRepTriples n)`,

i.e. `A343099Audit.famSet`-classes partition the primitive representations.  Two
consequences, both for arbitrary `n`:

* `oneSidedGauss_iff_hPrim_le_orbits` — `OneSidedGauss` is *equivalent* to the
  `24`-free statement that the number of reduced primitive forms of discriminant
  `-n` is at most the number of sign/rotation orbits;
* `hPrim_le_orbits_of_oneSidedGauss` — the forward direction on its own.

The point is structural.  The canonical map "representation ↦ proper class of its
halved complementary form" is *not* onto the reduced classes
(`A343099.BasisChange.not_surjective_at_51`), so `OneSidedGauss` cannot be proved
by a canonical-form argument; the orbit form above shows exactly what is needed
instead: an injection from reduced forms into orbits, which is a genuine
correspondence statement and not a bookkeeping lemma.
-/

namespace A343099Orbit

open Finset A343099Audit

/-- The rotations compose: `rot k ∘ rot k' = rot (k + k')`. -/
lemma rot_rot (k k' i : Fin 3) : rot k (rot k' i) = rot (k + k') i := by
  fin_cases k <;> fin_cases k' <;> fin_cases i <;> rfl

/-- `signOf` is multiplicative through the `Bool` equality bit. -/
lemma signOf_mul_signOf (b b' : Bool) : signOf b * signOf b' = signOf (b == b') := by
  cases b <;> cases b' <;> rfl

/-- The `24`-family operation is a group action: applying `fam` twice is applying
it once with the composed rotation and the composed sign pattern. -/
lemma fam_fam (v : Fin 3 → ℤ) (k : Fin 3) (b : Fin 3 → Bool) (k' : Fin 3)
    (b' : Fin 3 → Bool) :
    fam (fam v k b) k' b' = fam v (k + k') (fun i => (b' i == b (rot k' i))) := by
  funext i
  simp only [fam, rot_rot]
  rw [← signOf_mul_signOf]
  ring

/-- The family of a member is the family itself, as a subset. -/
lemma famSet_fam_subset {n : ℕ} {v : Fin 3 → ℤ}
    (_hv : tripleOf v ∈ primRepTriples n) (k : Fin 3) (b : Fin 3 → Bool) :
    famSet (fam v k b) ⊆ famSet v := by
  intro x hx
  obtain ⟨p, -, hp⟩ := mem_image.mp hx
  obtain ⟨k', b'⟩ := p
  rw [← hp]
  refine mem_image.mpr ⟨(k + k', fun i => (b' i == b (rot k' i))), mem_univ _, ?_⟩
  rw [fam_fam]

/-- **Closure of the family.**  For a primitive representation of `n ≡ 3 (mod 8)`,
`n > 3`, the family of any member of the family is the family itself. -/
lemma famSet_fam {n : ℕ} (hn8 : n % 8 = 3) (hn3 : 3 < n) {v : Fin 3 → ℤ}
    (hv : tripleOf v ∈ primRepTriples n) (k : Fin 3) (b : Fin 3 → Bool) :
    famSet (fam v k b) = famSet v := by
  refine eq_of_subset_of_card_le (famSet_fam_subset hv k b) ?_
  rw [famSet_card hn8 hn3 hv, famSet_card hn8 hn3 (by simpa using fam_prim hv k b)]

/-- A primitive representation lying in the family of `v` generates the same
family. -/
lemma famSet_eq_of_mem {n : ℕ} (hn8 : n % 8 = 3) (hn3 : 3 < n) {v w : Fin 3 → ℤ}
    (hv : tripleOf v ∈ primRepTriples n) (_hw : tripleOf w ∈ primRepTriples n)
    (hmem : tripleOf w ∈ famSet v) : famSet w = famSet v := by
  obtain ⟨p, -, hp⟩ := mem_image.mp hmem
  obtain ⟨k, b⟩ := p
  have hw' : w = fam v k b := by
    have h := congrArg vecOf hp
    simpa using h.symm
  rw [hw']
  exact famSet_fam hn8 hn3 hv k b

/-- The set of distinct sign/rotation orbits inside `primRepTriples n`, each
represented by its `24`-element family. -/
def famClasses (n : ℕ) : Finset (Finset (ℤ × ℤ × ℤ)) :=
  (primRepTriples n).image (fun t => famSet (vecOf t))

lemma mem_famClasses {n : ℕ} {S : Finset (ℤ × ℤ × ℤ)} :
    S ∈ famClasses n ↔ ∃ t ∈ primRepTriples n, famSet (vecOf t) = S := by
  simp [famClasses]

lemma self_mem_famSet {t : ℤ × ℤ × ℤ} : t ∈ famSet (vecOf t) := by
  refine mem_image.mpr ⟨(0, fun _ => true), mem_univ _, ?_⟩
  have h : fam (vecOf t) 0 (fun _ => true) = vecOf t := by
    funext i
    simp [fam, signOf]
  rw [h, tripleOf_vecOf]

lemma famClasses_card_eq {n : ℕ} (hn8 : n % 8 = 3) (hn3 : 3 < n)
    {S : Finset (ℤ × ℤ × ℤ)} (hS : S ∈ famClasses n) : S.card = 24 := by
  obtain ⟨t, ht, rfl⟩ := mem_famClasses.mp hS
  exact famSet_card hn8 hn3 ht

lemma famClasses_subset {n : ℕ} {S : Finset (ℤ × ℤ × ℤ)} (hS : S ∈ famClasses n) :
    S ⊆ primRepTriples n := by
  obtain ⟨t, ht, rfl⟩ := mem_famClasses.mp hS
  intro x hx
  obtain ⟨p, -, hp⟩ := mem_image.mp hx
  obtain ⟨k, b⟩ := p
  rw [← hp]
  exact fam_prim ht k b

lemma famClasses_disjoint {n : ℕ} (hn8 : n % 8 = 3) (hn3 : 3 < n)
    {S S' : Finset (ℤ × ℤ × ℤ)} (hS : S ∈ famClasses n) (hS' : S' ∈ famClasses n)
    (hne : S ≠ S') : Disjoint S S' := by
  rw [disjoint_iff_inter_eq_empty, ← not_nonempty_iff_eq_empty]
  rintro ⟨x, hx⟩
  rw [mem_inter] at hx
  obtain ⟨t, ht, hSt⟩ := mem_famClasses.mp hS
  obtain ⟨t', ht', hSt'⟩ := mem_famClasses.mp hS'
  rw [← hSt] at hx
  rw [← hSt'] at hx
  have hxt : tripleOf (vecOf x) ∈ primRepTriples n := by
    have h := famClasses_subset (mem_famClasses.mpr ⟨t, ht, rfl⟩) hx.1
    simpa using h
  have h1 : tripleOf (vecOf x) ∈ famSet (vecOf t) := by simpa using hx.1
  have h2 : tripleOf (vecOf x) ∈ famSet (vecOf t') := by simpa using hx.2
  have e1 := famSet_eq_of_mem hn8 hn3 (v := vecOf t) (w := vecOf x) (by simpa using ht) hxt h1
  have e2 := famSet_eq_of_mem hn8 hn3 (v := vecOf t') (w := vecOf x) (by simpa using ht') hxt h2
  exact hne (hSt.symm.trans (e1.symm.trans (e2.trans hSt')))

/-- **Orbit count.**  The `24`-element sign/rotation families partition the
primitive representations of `n ≡ 3 (mod 8)`, `n > 3`, so
`r3prim n = 24 * (number of orbits)`. -/
theorem r3prim_eq_24_mul_card_famClasses {n : ℕ} (hn8 : n % 8 = 3) (hn3 : 3 < n) :
    r3prim n = 24 * (famClasses n).card := by
  have hPD : ((famClasses n) : Set (Finset (ℤ × ℤ × ℤ))).PairwiseDisjoint id :=
    fun S hS S' hS' hne => famClasses_disjoint hn8 hn3 hS hS' hne
  have hUnion : (famClasses n).biUnion id = primRepTriples n := by
    refine le_antisymm ?_ ?_
    · intro x hx
      obtain ⟨S, hS, hxS⟩ := mem_biUnion.mp hx
      exact famClasses_subset hS hxS
    · intro t ht
      exact mem_biUnion.mpr ⟨famSet (vecOf t), mem_famClasses.mpr ⟨t, ht, rfl⟩,
        self_mem_famSet⟩
  have hsum := card_biUnion hPD
  have hcard : ∀ S ∈ famClasses n, (id S : Finset (ℤ × ℤ × ℤ)).card = 24 :=
    fun S hS => famClasses_card_eq hn8 hn3 hS
  rw [hUnion, sum_congr rfl hcard, sum_const, smul_eq_mul] at hsum
  show (primRepTriples n).card = 24 * (famClasses n).card
  rw [hsum, Nat.mul_comm]

/-- **`OneSidedGauss` without the `24`.**  On `n ≡ 3 (mod 8)`, `n > 3`, the
one-sided Gauss inequality holds iff the number of reduced primitive forms of
discriminant `-n` is at most the number of sign/rotation orbits of primitive
representations of `n`.  This is the exact combinatorial content that a
correspondence has to supply. -/
theorem oneSidedGauss_iff_hPrim_le_orbits :
    OneSidedGauss ↔
      ∀ n : ℕ, n % 8 = 3 → 3 < n → hPrim n ≤ (famClasses n).card := by
  constructor
  · intro hG n hn8 hn3
    have h1 : 24 * hPrim n ≤ 24 * (famClasses n).card := by
      have h := hG n hn8 hn3
      rwa [r3prim_eq_24_mul_card_famClasses hn8 hn3] at h
    exact Nat.le_of_mul_le_mul_left h1 (by norm_num)
  · intro h n hn8 hn3
    have h2 : hPrim n ≤ (famClasses n).card := h n hn8 hn3
    rw [r3prim_eq_24_mul_card_famClasses hn8 hn3]
    exact Nat.mul_le_mul_left 24 h2

/-- The forward direction in the form a correspondence has to match: one reduced
primitive form per orbit is more than enough. -/
theorem hPrim_le_orbits_of_oneSidedGauss (hG : OneSidedGauss) {n : ℕ}
    (hn8 : n % 8 = 3) (hn3 : 3 < n) : hPrim n ≤ (famClasses n).card :=
  oneSidedGauss_iff_hPrim_le_orbits.mp hG n hn8 hn3

#print axioms A343099Orbit.fam_fam
#print axioms A343099Orbit.famSet_fam
#print axioms A343099Orbit.famSet_eq_of_mem
#print axioms A343099Orbit.famClasses_disjoint
#print axioms A343099Orbit.r3prim_eq_24_mul_card_famClasses
#print axioms A343099Orbit.oneSidedGauss_iff_hPrim_le_orbits
#print axioms A343099Orbit.hPrim_le_orbits_of_oneSidedGauss

/-! ## The Gauss selection hypothesis is equivalent to `OneSidedGauss`

`A343099.GaussFamilies` reduces `OneSidedGauss` to `A343099Audit.GaussFormSelection`:
one primitive representation per reduced primitive form of discriminant `-n`, with
pairwise disjoint `24`-element families.  With the orbit count above the converse also
holds, so that reduction carries no slack: `GaussFormSelection ↔ OneSidedGauss`.

Consequences for the closure routes: the *canonical* map is unavailable
(`A343099.BasisChange.not_surjective_at_51`), and this equivalence shows that no weaker
selection statement can replace `OneSidedGauss` either: the choice has to be
non-canonical, and its existence is exactly the classical inequality.
-/
open Finset A343099Audit

/-- **The converse reduction.**  `GaussFormSelection` is equivalent to
`OneSidedGauss`; the forward implication is
`A343099.oneSidedGauss_of_gaussFormSelection`. -/
theorem gaussFormSelection_iff_oneSidedGauss :
    A343099Audit.GaussFormSelection ↔ OneSidedGauss := by
  refine ⟨A343099.oneSidedGauss_of_gaussFormSelection, ?_⟩
  intro hG n hn8 hn3
  classical
  have hle : (reducedPrimFormTriples n).card ≤ (famClasses n).card := by
    have h := hPrim_le_orbits_of_oneSidedGauss hG hn8 hn3
    simpa [hPrim] using h
  -- an injection from the reduced forms into the orbits, from the cardinality bound
  let g : ↥(reducedPrimFormTriples n) → ↥(famClasses n) :=
    fun x => (famClasses n).equivFin.symm
      (Fin.castLE hle ((reducedPrimFormTriples n).equivFin x))
  have ginj : Function.Injective g := by
    intro x y hxy
    have h1 := (famClasses n).equivFin.symm.injective hxy
    have h2 := Fin.castLE_injective hle h1
    exact (reducedPrimFormTriples n).equivFin.injective h2
  let f : ↥(reducedPrimFormTriples n) ↪ ↥(famClasses n) := ⟨g, ginj⟩
  -- a representative integer triple in each selected class
  have hpos : ∀ S : ↥(famClasses n), 0 < S.1.card := by
    intro S
    rw [famClasses_card_eq hn8 hn3 S.2]
    norm_num
  let rep : ↥(famClasses n) → (ℤ × ℤ × ℤ) :=
    fun S => Classical.choose (Finset.card_pos.mp (hpos S))
  have hrep : ∀ S : ↥(famClasses n), rep S ∈ S.1 :=
    fun S => Classical.choose_spec (Finset.card_pos.mp (hpos S))
  -- the selected class of each reduced form is the family of its representative
  have hfam : ∀ S : ↥(famClasses n), famSet (vecOf (rep S)) = S.1 := by
    intro S
    obtain ⟨t, ht, hSt⟩ := mem_famClasses.mp S.2
    have hmem0 : rep S ∈ famSet (vecOf t) := by
      have h := hrep S
      rw [← hSt] at h
      exact h
    have hmem : tripleOf (vecOf (rep S)) ∈ famSet (vecOf t) := by
      simpa using hmem0
    have hxt : tripleOf (vecOf (rep S)) ∈ primRepTriples n := by
      have h := famClasses_subset S.2 (hrep S)
      simpa using h
    exact (famSet_eq_of_mem hn8 hn3 (by simpa using ht) hxt hmem).trans hSt
  let φ : (ℤ × ℤ × ℤ) → Fin 3 → ℤ :=
    fun t => if h : t ∈ reducedPrimFormTriples n then vecOf (rep (f ⟨t, h⟩)) else 0
  have hφ : ∀ (t : ℤ × ℤ × ℤ) (ht : t ∈ reducedPrimFormTriples n),
      φ t = vecOf (rep (f ⟨t, ht⟩)) := by
    intro t ht
    show (if h : t ∈ reducedPrimFormTriples n then vecOf (rep (f ⟨t, h⟩)) else 0) = _
    simp only [dif_pos ht]
  refine ⟨φ, ?_, ?_⟩
  · intro t ht
    rw [hφ t ht]
    have : tripleOf (vecOf (rep (f ⟨t, ht⟩))) = rep (f ⟨t, ht⟩) := tripleOf_vecOf _
    rw [this]
    exact famClasses_subset (f ⟨t, ht⟩).2 (hrep (f ⟨t, ht⟩))
  · intro t ht t' ht' hne
    rw [hφ t ht, hφ t' ht']
    have hSS : f ⟨t, ht⟩ ≠ f ⟨t', ht'⟩ := by
      intro h
      exact hne (congrArg Subtype.val (f.injective h))
    rw [hfam, hfam]
    exact famClasses_disjoint hn8 hn3 (f ⟨t, ht⟩).2 (f ⟨t', ht'⟩).2 (by simpa using hSS)

#print axioms A343099Orbit.gaussFormSelection_iff_oneSidedGauss


end A343099Orbit

#check @A343099Orbit.r3prim_eq_24_mul_card_famClasses
#check @A343099Orbit.oneSidedGauss_iff_hPrim_le_orbits
#check @A343099Orbit.gaussFormSelection_iff_oneSidedGauss

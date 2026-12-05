import Mathlib.Data.Finset.Card
import Mathlib.Data.Fintype.Fin
import Mathlib.Data.Nat.Prime.Basic

/-!
# Deletion of a private prime in Grimm's matching problem

The incidence relation is fixed. Its restriction to the surviving sites
determines which labels are private. A deleted label has no other incident
surviving site, so the state records only the sites.

Research draft for Lean 4.33.1 and Mathlib
`0df444a360eaa60ab8c11dca51a86af692955474`. Native verification is pending.
-/

namespace Grimm.PrivatePrime

variable {Site : Type*} [DecidableEq Site]

/-- Every selected site is assigned an incident label, injectively on the selected sites. -/
def Matchable (edge : Site → ℕ → Prop) (sites : Finset Site) : Prop :=
  ∃ f : Site → ℕ, (∀ x ∈ sites, edge x (f x)) ∧
    (∀ ⦃x y⦄, x ∈ sites → y ∈ sites → f x = f y → x = y)

/-- The label is incident to precisely this site among the surviving sites. -/
def Private (edge : Site → ℕ → Prop) (sites : Finset Site) (x : Site) (p : ℕ) : Prop :=
  x ∈ sites ∧ edge x p ∧ ∀ ⦃y⦄, y ∈ sites → edge y p → y = x

/-- Restriction keeps a matching. A matching of the rest extends by the private label. -/
theorem matchable_iff_erase {edge : Site → ℕ → Prop} {sites : Finset Site}
    {x : Site} {p : ℕ} (hp : Private edge sites x p) :
    Matchable edge sites ↔ Matchable edge (sites.erase x) := by
  constructor
  · rintro ⟨f, he, hi⟩
    refine ⟨f, ?_, ?_⟩
    · intro y hy
      exact he y (Finset.mem_erase.mp hy).2
    · intro y z hy hz heq
      exact hi (Finset.mem_erase.mp hy).2 (Finset.mem_erase.mp hz).2 heq
  · rintro ⟨f, he, hi⟩
    rcases hp with ⟨_, hxp, hunique⟩
    let g : Site → ℕ := fun y => if y = x then p else f y
    have noReuse : ∀ y ∈ sites.erase x, f y ≠ p := by
      intro y hy heq
      have hpy : edge y p := by simpa only [heq] using he y hy
      exact (Finset.mem_erase.mp hy).1 (hunique (Finset.mem_erase.mp hy).2 hpy)
    refine ⟨g, ?_, ?_⟩
    · intro y hy
      by_cases hyx : y = x
      · subst y
        simpa only [g, if_pos rfl] using hxp
      · simpa only [g, if_neg hyx] using he y (Finset.mem_erase.mpr ⟨hyx, hy⟩)
    · intro y z hy hz heq
      by_cases hyx : y = x
      · by_cases hzx : z = x
        · exact hyx.trans hzx.symm
        · have hz' := Finset.mem_erase.mpr ⟨hzx, hz⟩
          have heqp : f z = p := by
            simpa only [g, if_pos hyx, if_neg hzx] using heq.symm
          exact (noReuse z hz' heqp).elim
      · have hy' := Finset.mem_erase.mpr ⟨hyx, hy⟩
        by_cases hzx : z = x
        · have heqp : f y = p := by
            simpa only [g, if_neg hyx, if_pos hzx] using heq
          exact (noReuse y hy' heqp).elim
        · have hz' := Finset.mem_erase.mpr ⟨hzx, hz⟩
          have heq' : f y = f z := by
            simpa only [g, if_neg hyx, if_neg hzx] using heq
          exact hi hy' hz' heq'

def CanDelete (edge : Site → ℕ → Prop) (sites : Finset Site) (x : Site) : Prop :=
  ∃ p, Private edge sites x p

def Terminal (edge : Site → ℕ → Prop) (sites : Finset Site) : Prop :=
  ∀ x, ¬CanDelete edge sites x

/-- Finite sequences of legal deletions. -/
inductive Reaches (edge : Site → ℕ → Prop) : Finset Site → Finset Site → Prop where
  | refl (sites : Finset Site) : Reaches edge sites sites
  | cons {sites survivor : Finset Site} {x : Site} :
      CanDelete edge sites x →
      Reaches edge (sites.erase x) survivor →
      Reaches edge sites survivor

theorem Reaches.subset {edge : Site → ℕ → Prop} {sites survivor : Finset Site}
    (h : Reaches edge sites survivor) : survivor ⊆ sites := by
  induction h with
  | refl _ => intro y hy; exact hy
  | cons _ _ ih => intro y hy; exact (Finset.mem_erase.mp (ih hy)).2

theorem Reaches.matchable_iff {edge : Site → ℕ → Prop} {sites survivor : Finset Site}
    (h : Reaches edge sites survivor) : Matchable edge sites ↔ Matchable edge survivor := by
  induction h with
  | refl _ => exact Iff.rfl
  | cons hx _ ih =>
    obtain ⟨p, hp⟩ := hx
    exact (matchable_iff_erase hp).trans ih

/-- A terminal subset of the starting sites survives every legal deletion. -/
theorem Reaches.terminal_subset_survives {edge : Site → ℕ → Prop}
    {sites survivor : Finset Site} (h : Reaches edge sites survivor) :
    ∀ {core : Finset Site}, Terminal edge core → core ⊆ sites → core ⊆ survivor := by
  induction h with
  | refl _ =>
    intro core _ hsub
    exact hsub
  | cons hx _ ih =>
    obtain ⟨p, _, hxp, hunique⟩ := hx
    intro core hcore hsub
    apply ih hcore
    intro y hy
    refine Finset.mem_erase.mpr ⟨?_, hsub hy⟩
    intro hyx
    subst y
    apply hcore _
    refine ⟨p, hy, hxp, ?_⟩
    intro z hz hzp
    exact hunique (hsub hz) hzp

/-- All complete deletion traces from the same sites end at the same set. -/
theorem terminal_survivor_eq {edge : Site → ℕ → Prop} {sites s t : Finset Site}
    (hs : Reaches edge sites s) (ht : Reaches edge sites t)
    (hs₀ : Terminal edge s) (ht₀ : Terminal edge t) : s = t :=
  Finset.Subset.antisymm (ht.terminal_subset_survives hs₀ hs.subset)
    (hs.terminal_subset_survives ht₀ ht.subset)

/-- A terminal set can always be reached, by strict decrease of the finite site set. -/
theorem exists_terminal (edge : Site → ℕ → Prop) (sites : Finset Site) :
    ∃ survivor, Reaches edge sites survivor ∧ Terminal edge survivor := by
  classical
  refine Finset.strongInductionOn
    (p := fun s => ∃ t, Reaches edge s t ∧ Terminal edge t) sites ?_
  intro s ih
  by_cases hs : Terminal edge s
  · exact ⟨s, .refl s, hs⟩
  · have hex : ∃ x, CanDelete edge s x := by
      apply Classical.byContradiction
      intro hnone
      exact hs (fun x hx => hnone ⟨x, hx⟩)
    obtain ⟨x, p, hp⟩ := hex
    obtain ⟨t, hst, ht⟩ := ih (s.erase x) (Finset.erase_ssubset hp.1)
    exact ⟨t, .cons ⟨p, hp⟩ hst, ht⟩

/-- The exact incidence relation for the catalogue's indices and prime labels. -/
def divisorEdge (n : ℕ) {k : ℕ} (i : Fin k) (p : ℕ) : Prop :=
  p.Prime ∧ p ∣ n + i.val

theorem divisor_matchable_univ_iff (n k : ℕ) :
    Matchable (divisorEdge n) (Finset.univ : Finset (Fin k)) ↔
      ∃ ps : Fin k ↪ ℕ, ∀ i : Fin k, (ps i).Prime ∧ ps i ∣ n + i.val := by
  constructor
  · rintro ⟨f, he, hi⟩
    refine ⟨⟨f, ?_⟩, ?_⟩
    · intro i j hij
      exact hi (Finset.mem_univ i) (Finset.mem_univ j) hij
    · intro i
      exact he i (Finset.mem_univ i)
  · rintro ⟨ps, he⟩
    refine ⟨ps, ?_, ?_⟩
    · intro i _
      exact he i
    · intro i j _ _ hij
      exact ps.injective hij

end Grimm.PrivatePrime

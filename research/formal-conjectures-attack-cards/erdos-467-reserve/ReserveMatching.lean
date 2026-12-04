import Std

/-!
A fixed-stage criterion for Erdős 467. A hole includes its team, so equal
positions on opposite teams are different obligations. The proof uses only
the interval and the size of each reserve modulus; primality is unnecessary.
-/

namespace Erdos467.Reserve

structure Hole where
  team : Bool
  pos : Nat
deriving DecidableEq, Repr

/-- The choice encodes the team and the residue representative for a modulus. -/
def Hits (p : Nat) (choice h : Hole) : Prop :=
  h.team = choice.team ∧ h.pos % p = choice.pos % p

instance (p : Nat) (a b : Hole) : Decidable (Hits p a b) := by
  unfold Hits
  infer_instance

def Covers (ps : List Nat) (hs : List Hole) : Prop :=
  ∃ f : Nat → Hole, ∀ h ∈ hs, ∃ p ∈ ps, Hits p (f p) h

def Edge (p : Nat) (a b : Hole) : Prop :=
  a.team = b.team ∧ (a.pos + p = b.pos ∨ b.pos + p = a.pos)

private theorem edge_symm {p a b} (h : Edge p a b) : Edge p b a :=
  ⟨h.1.symm, h.2.symm⟩

private theorem hits_other {p a b} (e : Edge p a b) : Hits p a b := by
  refine ⟨e.1.symm, ?_⟩
  rcases e.2 with h | h
  · rw [← h, Nat.add_mod_right]
  · rw [← h, Nat.add_mod_right]

/-- A rainbow matching lists two tagged endpoints for each chosen modulus.
    The unused moduli stay in their initial order. -/
inductive Packing : List Nat → List Hole → List Nat → Nat → Prop where
  | nil : Packing [] [] [] 0
  | skip (p) : Packing ps used free k → Packing (p :: ps) used (p :: free) k
  | pair : Edge p a b → Packing ps used free k →
      Packing (p :: ps) (a :: b :: used) free (k + 1)

def HasMatching (ps : List Nat) (hs : List Hole) (k : Nat) : Prop :=
  ∃ used free rest, Packing ps used free k ∧ hs.Perm (used ++ rest)

private theorem Packing.sizes {ps used free k} (s : Packing ps used free k) :
    used.length = 2*k ∧ free.length + k = ps.length := by
  induction s with
  | nil => decide
  | skip _ _ ih => simp only [List.length_cons]; omega
  | pair _ _ ih => simp only [List.length_cons]; omega

private theorem perm_split (f : Hole → Bool) (hs : List Hole) :
    hs.Perm (hs.filter f ++ hs.filter (fun a => !(f a))) := by
  induction hs with
  | nil => simp
  | cons a hs ih =>
    cases h : f a with
    | false => simpa [h] using List.perm_cons_append_cons a ih
    | true => simpa [h] using ih.cons a

private theorem hit_two_positions {p : Nat} {c h : Hole}
    (hh : h.pos < p+p) (hit : Hits p c h) :
    h = ⟨c.team, c.pos % p⟩ ∨ h = ⟨c.team, c.pos % p + p⟩ := by
  obtain ⟨ht, hm⟩ := hit
  cases h with
  | mk side n =>
    change side = c.team at ht
    change n % p = c.pos % p at hm
    change n < p+p at hh
    by_cases hn : n < p
    · rw [Nat.mod_eq_of_lt hn] at hm
      exact Or.inl (by simp [ht, hm])
    · rw [Nat.mod_eq_sub_mod (by omega : p ≤ n), Nat.mod_eq_of_lt (by omega)] at hm
      exact Or.inr (by congr 1 <;> first | assumption | omega)

private inductive Piece (p : Nat) : List Hole → Prop where
  | nil : Piece p []
  | single (a) : Piece p [a]
  | double : Edge p a b → Piece p [a,b]

private theorem piece_of_two {p : Nat} {lo hi : Hole} {l : List Hole}
    (nd : l.Nodup) (inside : ∀ h ∈ l, h = lo ∨ h = hi)
    (edge : Edge p lo hi) : Piece p l := by
  match l with
  | [] => exact .nil
  | [a] => exact .single a
  | [a,b] =>
    apply Piece.double
    have ha := inside a (by simp)
    have hb := inside b (by simp)
    have ne : a ≠ b := by simpa using nd
    rcases ha with rfl | rfl <;> rcases hb with rfl | rfl
    · exact False.elim (ne rfl)
    · exact edge
    · exact edge_symm edge
    · exact False.elim (ne rfl)
  | a :: b :: c :: t =>
    have ha := inside a (by simp)
    have hb := inside b (by simp)
    have hc := inside c (by simp)
    simp only [List.nodup_cons, List.mem_cons, not_or] at nd
    grind

private theorem extract {x : Nat} (ps : List Nat) (hs : List Hole)
    (nd : hs.Nodup) (bounded : ∀ h ∈ hs, h.pos < x)
    (large : ∀ p ∈ ps, x ≤ p+p) (cover : Covers ps hs) :
    ∃ used free rest k, Packing ps used free k ∧ hs.Perm (used ++ rest) ∧
      rest.length ≤ free.length := by
  induction ps generalizing hs with
  | nil =>
    obtain ⟨f, hf⟩ := cover
    cases hs with
    | nil => exact ⟨[],[],[],0,.nil,.nil,by decide⟩
    | cons a l => simpa using hf a (by simp)
  | cons p ps ih =>
    obtain ⟨f, hf⟩ := cover
    let fits := fun a => decide (Hits p (f p) a)
    let selected := hs.filter fits
    let remaining := hs.filter (fun a => !(fits a))
    have split : hs.Perm (selected ++ remaining) := perm_split fits hs
    have remSub : ∀ h ∈ remaining, h ∈ hs := fun _ hm => (List.mem_filter.mp hm).1
    have tail : Covers ps remaining := by
      refine ⟨f, fun h hm => ?_⟩
      obtain ⟨q, hq, hit⟩ := hf h (remSub h hm)
      rcases List.mem_cons.mp hq with rfl | hq
      · have hmiss := (List.mem_filter.mp hm).2
        simp [fits, hit] at hmiss
      · exact ⟨q,hq,hit⟩
    obtain ⟨used,free,rest,k,pack,perm,num⟩ := ih remaining
      (nd.filter _) (fun h hm => bounded h (remSub h hm))
      (fun q hq => large q (List.mem_cons_of_mem _ hq)) tail
    have singleClass : Piece p selected := by
      apply piece_of_two (lo := ⟨(f p).team, (f p).pos % p⟩)
        (hi := ⟨(f p).team, (f p).pos % p + p⟩) (nd.filter _)
      · intro h hm
        obtain ⟨mem, hit⟩ := List.mem_filter.mp hm
        have hx := bounded h mem
        have hp := large p (by simp)
        exact hit_two_positions (by omega) (of_decide_eq_true hit)
      · exact ⟨rfl, Or.inl rfl⟩
    generalize heq : selected = chosen at singleClass split
    cases singleClass with
    | nil =>
      exact ⟨used,p::free,rest,k,.skip p pack, (by simpa using split.trans perm),by simp; omega⟩
    | single a =>
      refine ⟨used,p::free,a::rest,k,.skip p pack,?_,by simpa using num⟩
      exact split.trans (List.perm_cons_append_cons a perm)
    | double e =>
      exact ⟨_,free,rest,k+1,.pair e pack,split.trans ((perm.cons _).cons _),num⟩

private theorem add_choice {ps : List Nat} {p : Nat} {hs : List Hole}
    (fresh : p ∉ ps) (c : Hole) (f : Nat → Hole)
    (hit : ∀ a ∈ hs, Hits p c a ∨ ∃ q ∈ ps, Hits q (f q) a) :
    Covers (p::ps) hs := by
  refine ⟨fun q => if q=p then c else f q, fun a ha => ?_⟩
  rcases hit a ha with hp | ⟨q,hq,h⟩
  · exact ⟨p,by simp,by simpa using hp⟩
  · have ne : q ≠ p := fun he => fresh (he ▸ hq)
    exact ⟨q,List.mem_cons_of_mem _ hq,by simpa [ne] using h⟩

private theorem Packing.complete {ps used free k} (pack : Packing ps used free k)
    (nd : ps.Nodup) (rest : List Hole) (count : rest.length ≤ free.length) :
    Covers ps (used ++ rest) := by
  induction pack generalizing rest with
  | nil =>
    have hr : rest = [] := by simpa using count
    subst rest
    exact ⟨fun _ => ⟨false,0⟩, by simp⟩
  | @skip p ps used free k _ ih =>
    obtain ⟨fresh, tail⟩ := List.nodup_cons.mp nd
    cases rest with
    | nil =>
      obtain ⟨f,hf⟩ := ih tail [] (by simp)
      exact add_choice fresh ⟨false,0⟩ f (fun a h => Or.inr (hf a h))
    | cons a rest =>
      obtain ⟨f,hf⟩ := ih tail rest (by simpa using count)
      apply add_choice fresh a f
      intro h mem
      rcases List.mem_append.mp mem with hu | hr
      · exact Or.inr (hf h (List.mem_append_left _ hu))
      · rcases List.mem_cons.mp hr with rfl | hr
        · exact Or.inl ⟨rfl,rfl⟩
        · exact Or.inr (hf h (List.mem_append_right _ hr))
  | @pair p a b ps used free k e _ ih =>
    obtain ⟨fresh,tail⟩ := List.nodup_cons.mp nd
    obtain ⟨f,hf⟩ := ih tail rest count
    apply add_choice fresh a f
    intro h mem
    simp only [List.cons_append, List.mem_cons] at mem
    rcases mem with rfl | rfl | hu
    · exact Or.inl ⟨rfl,rfl⟩
    · exact Or.inl (hits_other e)
    · exact Or.inr (hf h hu)

/-- A fixed set of tagged holes can be covered exactly when a matching saves
    enough moduli. Writing H ≤ R+k includes H≤R and the empty cases. -/
theorem cover_iff_matching {x : Nat} {ps : List Nat} {hs : List Hole}
    (primesDistinct : ps.Nodup) (holesDistinct : hs.Nodup)
    (bounded : ∀ h ∈ hs, h.pos < x) (large : ∀ p ∈ ps, x ≤ p+p) :
    Covers ps hs ↔ ∃ k, HasMatching ps hs k ∧ hs.length ≤ ps.length + k := by
  constructor
  · intro hc
    obtain ⟨u,f,r,k,pack,perm,n⟩ := extract ps hs holesDistinct bounded large hc
    have hsizes := pack.sizes
    have hp := perm.length_eq
    simp only [List.length_append] at hp
    exact ⟨k,⟨u,f,r,pack,perm⟩,by omega⟩
  · rintro ⟨k,⟨u,f,r,pack,perm⟩,n⟩
    have hsizes := pack.sizes
    have hp := perm.length_eq
    simp only [List.length_append] at hp
    obtain ⟨choices,hc⟩ := pack.complete primesDistinct r (by omega)
    exact ⟨choices, fun h hm => hc h (perm.mem_iff.mp hm)⟩


private def sites : Nat → List Hole
  | 0 => []
  | x+1 => ⟨false,x⟩ :: ⟨true,x⟩ :: sites x

@[simp] private theorem mem_sites (h : Hole) (x : Nat) :
    h ∈ sites x ↔ h.pos < x := by
  induction x with
  | zero => simp [sites]
  | succ x ih =>
    obtain ⟨team,n⟩ := h
    cases team <;> simp [sites, ih] <;> omega

private theorem sites_nodup (x : Nat) : (sites x).Nodup := by
  induction x with
  | zero => simp [sites]
  | succ x ih => simp [sites, List.nodup_cons, ih]

def holes (x : Nat) (small : List Nat) (fixed : Nat → Hole) : List Hole :=
  (sites x).filter (fun h => !(small.any (fun p => decide (Hits p (fixed p) h))))

private theorem mem_holes {h : Hole} {x small fixed} :
    h ∈ holes x small fixed ↔ h.pos < x ∧ ∀ p ∈ small, ¬ Hits p (fixed p) h := by
  simp [holes]

/-- Extend a fixed choice on the small moduli to one choice for each modulus.
    Quantifying over both tags at each position encodes the two covers. -/
def HasExtension (x : Nat) (small ps : List Nat) (fixed : Nat → Hole) : Prop :=
  ∃ choices : Nat → Hole, (∀ p ∈ small, choices p = fixed p) ∧
    ∀ h : Hole, h.pos < x → ∃ p ∈ small ++ ps, Hits p (choices p) h

private theorem extension_iff_cover {x small ps fixed}
    (disjoint : ∀ p ∈ ps, p ∉ small) :
    HasExtension x small ps fixed ↔ Covers ps (holes x small fixed) := by
  constructor
  · rintro ⟨choices, agree, cover⟩
    refine ⟨choices, fun h hm => ?_⟩
    obtain ⟨bound,miss⟩ := mem_holes.mp hm
    obtain ⟨p,pm,hit⟩ := cover h bound
    rcases List.mem_append.mp pm with sm | big
    · rw [agree p sm] at hit
      exact False.elim (miss p sm hit)
    · exact ⟨p,big,hit⟩
  · rintro ⟨reserve,cover⟩
    refine ⟨fun p => if p ∈ small then fixed p else reserve p, (fun p hp => by simp [hp]), fun h bound => ?_⟩
    by_cases found : ∃ p ∈ small, Hits p (fixed p) h
    · obtain ⟨p,pm,hit⟩ := found
      exact ⟨p,List.mem_append_left _ pm,by simpa [pm] using hit⟩
    · have miss : h ∈ holes x small fixed :=
        mem_holes.mpr ⟨bound,fun p pm hit => found ⟨p,pm,hit⟩⟩
      obtain ⟨p,pm,hit⟩ := cover h miss
      exact ⟨p,List.mem_append_right _ pm,by simpa [disjoint p pm] using hit⟩

/-- The criterion with the actual two-team residual list constructed from the
    fixed small-prime choices. No externally supplied hole list is required. -/
theorem extension_iff_matching {x small ps fixed} (nd : ps.Nodup)
    (disjoint : ∀ p ∈ ps, p ∉ small) (large : ∀ p ∈ ps, x ≤ p+p) :
    HasExtension x small ps fixed ↔
      ∃ k, HasMatching ps (holes x small fixed) k ∧
        (holes x small fixed).length ≤ ps.length + k := by
  exact (extension_iff_cover disjoint).trans (cover_iff_matching nd
    ((sites_nodup x).filter _) (fun _ hm => (mem_holes.mp hm).1) large)

/-- Once 2 is assigned, an odd reserve distance cannot connect two holes
    on the team owning 2. -/
theorem edge_avoids_team_of_two {x small fixed p a b} (two : 2 ∈ small)
    (odd : p % 2 = 1) (ha : a ∈ holes x small fixed) (hb : b ∈ holes x small fixed)
    (edge : Edge p a b) : a.team ≠ (fixed 2).team := by
  intro same
  have ma := (mem_holes.mp ha).2 2 two
  have mb := (mem_holes.mp hb).2 2 two
  have fa : a.pos % 2 ≠ (fixed 2).pos % 2 := fun e => ma ⟨same,e⟩
  have fb : b.pos % 2 ≠ (fixed 2).pos % 2 := fun e => mb ⟨edge.1.symm.trans same,e⟩
  rcases edge.2 with d | d <;> omega

private theorem Packing.other_team {x small fixed ps used free k} (two : 2 ∈ small)
    (pack : Packing ps used free k) (odd : ∀ p ∈ ps, p % 2 = 1)
    (members : ∀ h ∈ used, h ∈ holes x small fixed) :
    ∀ h ∈ used, h.team ≠ (fixed 2).team := by
  induction pack with
  | nil => simp
  | skip p _ ih =>
    exact ih (fun q hq => odd q (List.mem_cons_of_mem p hq)) members
  | @pair p a b ps used free k e _ ih =>
    have ne := edge_avoids_team_of_two two (odd p (by simp))
      (members a (by simp)) (members b (by simp)) e
    intro h hm
    rcases List.mem_cons.mp hm with rfl | hm
    · exact ne
    rcases List.mem_cons.mp hm with rfl | hm
    · simpa only [← e.1] using ne
    · exact ih (fun q hq => odd q (List.mem_cons_of_mem p hq))
        (fun z hz => members z (by simp [hz])) h hm

/-- All endpoints may be taken from the other team, while the threshold
    still counts *both* teams' holes and the common reserve pool. -/
theorem extension_iff_other_team_matching {x small ps fixed} (nd : ps.Nodup)
    (disjoint : ∀ p ∈ ps, p ∉ small) (large : ∀ p ∈ ps, x ≤ p+p)
    (two : 2 ∈ small) (odd : ∀ p ∈ ps, p % 2 = 1) :
    let hs := holes x small fixed
    let other := fun h : Hole => h.team != (fixed 2).team
    HasExtension x small ps fixed ↔
      ∃ k, HasMatching ps (hs.filter other) k ∧ hs.length ≤ ps.length + k := by
  dsimp only
  rw [extension_iff_matching nd disjoint large]
  let hs := holes x small fixed
  let other := fun h : Hole => h.team != (fixed 2).team
  constructor
  · rintro ⟨k,⟨used,free,rest,pack,perm⟩,count⟩
    have ne := pack.other_team two odd (fun h hm => perm.mem_iff.mpr (List.mem_append_left rest hm))
    have allOther : used.filter other = used := List.filter_eq_self.mpr (by simpa [other] using ne)
    exact ⟨k,⟨used,free,rest.filter other,pack,by
      simpa only [List.filter_append, allOther] using perm.filter other⟩,count⟩
  · rintro ⟨k,⟨used,free,rest,pack,perm⟩,count⟩
    let own := hs.filter (fun h => !(other h))
    refine ⟨k,⟨used,free,rest ++ own,pack,?_⟩,count⟩
    exact (perm_split other hs).trans (by simpa [List.append_assoc,own] using perm.append_right own)

end Erdos467.Reserve

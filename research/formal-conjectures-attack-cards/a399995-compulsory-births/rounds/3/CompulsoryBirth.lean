import FirstVisits

/-! A certificate can forget position order while retaining distinct positions. -/
namespace OeisA399995.CompulsoryBirth

theorem pairs_perm {xs ys : List Nat} (h : xs.Perm ys) (p : Nat) :
    pairCount xs p = pairCount ys p := by
  induction h with
  | nil => rfl
  | cons a h ih =>
    simp only [pairCount, h.countP_eq, ih]
  | swap a b tail =>
    simp only [pairCount, List.countP_cons]
    rw [Nat.add_comm b a]
    omega
  | trans _ _ left right => exact left.trans right

theorem pairs_sublist {xs ys : List Nat} (h : xs.Sublist ys) (p : Nat) :
    pairCount xs p ≤ pairCount ys p := by
  induction h with
  | slnil => exact Nat.le_refl _
  | cons a _ ih =>
    simp only [pairCount]
    omega
  | cons_cons a h ih =>
    have hb := h.countP_le (p := fun v => a+v == p)
    simp only [pairCount]
    omega

/-- The certificate tokens can be put in chronological order as a sublist
    of the true positive positions. Reordering tokens preserves the count. -/
def EmbedsTokens (tokens available : List Nat) : Prop :=
  ∃ chronological, tokens.Perm chronological ∧ chronological.Sublist available

theorem compulsory {tokens available : List Nat}
    (witness : EmbedsTokens tokens available) (p : Nat) :
    pairCount tokens p ≤ pairCount available p := by
  obtain ⟨ordered, same, present⟩ := witness
  rw [pairs_perm same]
  exact pairs_sublist present p

/-- Either possible latest row forces an underpayment. Each list contains
    positive positions and r, k are their respective visit ranks. -/
theorem latest_either {u v p q r k child next : Nat} {X Y A B : List Nat}
    (one : EmbedsTokens X A ∨ EmbedsTokens Y B)
    (left : child < 2*r + pairCount X p) (right : next < 2*k + pairCount Y q)
    (at_p : u = 2*r + pairCount A p) (at_q : v = 2*k + pairCount B q) :
    child < u ∨ next < v := by
  rcases one with h | h
  · have := compulsory h p
    left
    omega
  · have := compulsory h q
    right
    omega

end OeisA399995.CompulsoryBirth

import FirstVisits

/-! Pair accounting for two distinct completed departures. The inputs to the
    positive-pair application below are lists of positive positions. -/
namespace OeisA399995.CrossParent

/-- Count old-new pairs, retaining the multiplicity of each endpoint. -/
def cross : List Nat → List Nat → Nat → Nat
  | [], _, _ => 0
  | x :: xs, ys, s => ys.countP (fun y => x + y == s) + cross xs ys s

theorem pair_append (old fresh : List Nat) (s : Nat) :
    pairCount (old ++ fresh) s = pairCount old s + cross old fresh s + pairCount fresh s := by
  induction old with
  | nil => simp [cross, pairCount]
  | cons a xs ih =>
    simp only [List.cons_append, pairCount, List.countP_append, cross, ih]
    omega

theorem cross_append (old left right : List Nat) (s : Nat) :
    cross old (left ++ right) s = cross old left s + cross old right s := by
  induction old with
  | nil => simp [cross]
  | cons a xs ih =>
    simp only [cross, List.countP_append, ih]
    omega

/-- Positions occupied by the selected children can have the same numerical label. -/
theorem two_child_bound (old before between after : List Nat) (x y s : Nat) :
    pairCount old s + cross old [x] s + cross old [y] s ≤
      pairCount (old ++ (before ++ [x] ++ between ++ [y] ++ after)) s := by
  rw [pair_append]
  simp only [cross_append]
  omega

/-- When every zero-cost choice from either duty requires the same sole
    position, different child positions force a gain over the frozen count. -/
theorem shared_free_slot {ι : Type} (old before between after : List Nat) (x y s : Nat)
    (left right free : ι) (different : left ≠ right)
    (hleft : cross old [x] s = 0 → left = free)
    (hright : cross old [y] s = 0 → right = free) :
    pairCount old s + 1 ≤
      pairCount (old ++ (before ++ [x] ++ between ++ [y] ++ after)) s := by
  have bound := two_child_bound old before between after x y s
  by_cases hx : cross old [x] s = 0
  · have hy : cross old [y] s ≠ 0 := fun h => different ((hleft hx).trans (hright h).symm)
    omega
  · omega

end OeisA399995.CrossParent

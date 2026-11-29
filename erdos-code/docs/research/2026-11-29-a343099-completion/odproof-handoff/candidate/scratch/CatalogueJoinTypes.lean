import CatalogueJoin

namespace A343099.ExpectedJoin

theorem registered_from_cores (h : ∀ d : ℕ, Squarefree d → d % 8 = 3 → ¬ (∃ a b c : ℕ, a < b ∧ b < c ∧
      d = (2 * a + 1)^2 + (2 * b + 1)^2 + (2 * c + 1)^2) →
      d ∈ ({3, 11, 19, 43, 51, 67, 123, 163, 187, 267, 627} : Finset ℕ)) :
    ∀ n : ℕ, n % 8 = 3 →
      ((∃ a b c : ℕ, a < b ∧ b < c ∧
      n = (2 * a + 1)^2 + (2 * b + 1)^2 + (2 * c + 1)^2) ↔ n ∉ ({3, 11, 19, 27, 43, 51, 67, 99, 123, 163, 187, 267, 627} : Finset ℕ)) := by
  exact CatalogueClosure.registered_from_cores (fun d hs hb => h d hs hb.1 hb.2)

theorem registered_from_catalogue (h : ∀ d : ℕ, Squarefree d → d % 8 = 3 → ¬ (∃ a b c : ℕ, a < b ∧ b < c ∧
      d = (2 * a + 1)^2 + (2 * b + 1)^2 + (2 * c + 1)^2) →
      d ∈ ({3, 4, 7, 8, 11, 12, 16, 19, 27, 28, 43, 67, 163, 15, 20, 24, 32, 35, 36, 40, 48, 51, 52, 60, 64, 72, 75, 88, 91, 99, 100, 112, 115, 123, 147, 148, 187, 232, 235, 267, 403, 427, 84, 96, 120, 132, 160, 168, 180, 192, 195, 228, 240, 280, 288, 312, 315, 340, 352, 372, 408, 435, 448, 483, 520, 532, 555, 595, 627, 708, 715, 760, 795, 928, 1012, 1435, 420, 480, 660, 672, 840, 960, 1092, 1120, 1155, 1248, 1320, 1380, 1428, 1540, 1632, 1848, 1995, 2080, 3003, 3040, 3315, 3360, 5280, 5460, 7392} : Finset ℕ)) :
    ∀ n : ℕ, n % 8 = 3 →
      ((∃ a b c : ℕ, a < b ∧ b < c ∧
      n = (2 * a + 1)^2 + (2 * b + 1)^2 + (2 * c + 1)^2) ↔ n ∉ ({3, 11, 19, 27, 43, 51, 67, 99, 123, 163, 187, 267, 627} : Finset ℕ)) := by
  exact CatalogueClosure.registered_from_catalogue (fun d hs hb => h d hs hb.1 hb.2)

-- These two literal forms expose Bad's conjunction as separate binders.
-- They are semantic correspondence checks, not exact-binder comparators
-- for the candidate functions (whose hypothesis uses Bad).
theorem cores_exact (h : ∀ d : ℕ, Squarefree d →
    (d % 8 = 3 ∧ ¬ (∃ a b c : ℕ, a < b ∧ b < c ∧
      d = (2 * a + 1)^2 + (2 * b + 1)^2 + (2 * c + 1)^2)) → d ∈ ({3, 11, 19, 43, 51, 67, 123, 163, 187, 267, 627} : Finset ℕ)) :
    ∀ n : ℕ, n % 8 = 3 →
      ((∃ a b c : ℕ, a < b ∧ b < c ∧
      n = (2 * a + 1)^2 + (2 * b + 1)^2 + (2 * c + 1)^2) ↔ n ∉ ({3, 11, 19, 27, 43, 51, 67, 99, 123, 163, 187, 267, 627} : Finset ℕ)) := by
  exact CatalogueClosure.registered_from_cores h

theorem catalogue_exact (h : ∀ d : ℕ, Squarefree d →
    (d % 8 = 3 ∧ ¬ (∃ a b c : ℕ, a < b ∧ b < c ∧
      d = (2 * a + 1)^2 + (2 * b + 1)^2 + (2 * c + 1)^2)) → d ∈ ({3, 4, 7, 8, 11, 12, 16, 19, 27, 28, 43, 67, 163, 15, 20, 24, 32, 35, 36, 40, 48, 51, 52, 60, 64, 72, 75, 88, 91, 99, 100, 112, 115, 123, 147, 148, 187, 232, 235, 267, 403, 427, 84, 96, 120, 132, 160, 168, 180, 192, 195, 228, 240, 280, 288, 312, 315, 340, 352, 372, 408, 435, 448, 483, 520, 532, 555, 595, 627, 708, 715, 760, 795, 928, 1012, 1435, 420, 480, 660, 672, 840, 960, 1092, 1120, 1155, 1248, 1320, 1380, 1428, 1540, 1632, 1848, 1995, 2080, 3003, 3040, 3315, 3360, 5280, 5460, 7392} : Finset ℕ)) :
    ∀ n : ℕ, n % 8 = 3 →
      ((∃ a b c : ℕ, a < b ∧ b < c ∧
      n = (2 * a + 1)^2 + (2 * b + 1)^2 + (2 * c + 1)^2) ↔ n ∉ ({3, 11, 19, 27, 43, 51, 67, 99, 123, 163, 187, 267, 627} : Finset ℕ)) := by
  exact CatalogueClosure.registered_from_catalogue h

end A343099.ExpectedJoin

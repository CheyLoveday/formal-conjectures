import A343099.ChunkSieve

namespace A343099

/-- Literal low-range candidates, without constructing or filtering the wheel. -/
def lowSurvivors : List ℕ :=
  lowWheelCandidates.filter fun n ↦
    decide (n < sieveActivation) && necessarySieveBoolFast n

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem lowSurvivors_subset : lowSurvivors ⊆ sieve39n := by decide

/-- The literal low-range component used by the generic assembly. -/
theorem low_covered : LowCovered := by
  intro n hn hnmod hgood
  apply lowSurvivors_subset
  rw [lowSurvivors, List.mem_filter]
  exact ⟨mem_lowWheelCandidates hnmod hn,
    by simp [hn, necessarySieveBoolFast_eq_true.mpr hgood]⟩

end A343099

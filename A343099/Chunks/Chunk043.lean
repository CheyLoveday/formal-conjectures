import A343099.ChunkSieve

namespace A343099

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem chunk_043_subset : chunkSurvivors 43 ⊆ sieve39n := by decide

theorem chunk_043_covered : ChunkCovered 43 :=
  covered_of_chunk_subset chunk_043_subset

end A343099

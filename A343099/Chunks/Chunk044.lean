import A343099.ChunkSieve

namespace A343099

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem chunk_044_subset : chunkSurvivors 44 ⊆ sieve39n := by decide

theorem chunk_044_covered : ChunkCovered 44 :=
  covered_of_chunk_subset chunk_044_subset

end A343099

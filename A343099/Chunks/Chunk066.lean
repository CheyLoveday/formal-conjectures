import A343099.ChunkSieve

namespace A343099

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem chunk_066_subset : chunkSurvivors 66 ⊆ sieve39n := by decide

theorem chunk_066_covered : ChunkCovered 66 :=
  covered_of_chunk_subset chunk_066_subset

end A343099

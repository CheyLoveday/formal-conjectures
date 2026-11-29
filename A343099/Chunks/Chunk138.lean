import A343099.ChunkSieve

namespace A343099

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem chunk_138_subset : chunkSurvivors 138 ⊆ sieve39n := by decide

theorem chunk_138_covered : ChunkCovered 138 :=
  covered_of_chunk_subset chunk_138_subset

end A343099

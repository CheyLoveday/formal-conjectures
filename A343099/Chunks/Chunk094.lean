import A343099.ChunkSieve

namespace A343099

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem chunk_094_subset : chunkSurvivors 94 ⊆ sieve39n := by decide

theorem chunk_094_covered : ChunkCovered 94 :=
  covered_of_chunk_subset chunk_094_subset

end A343099

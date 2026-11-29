import A343099.ChunkSieve

namespace A343099

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem chunk_124_subset : chunkSurvivors 124 ⊆ sieve39n := by decide

theorem chunk_124_covered : ChunkCovered 124 :=
  covered_of_chunk_subset chunk_124_subset

end A343099

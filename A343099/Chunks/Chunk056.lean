import A343099.ChunkSieve

namespace A343099

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem chunk_056_subset : chunkSurvivors 56 ⊆ sieve39n := by decide

theorem chunk_056_covered : ChunkCovered 56 :=
  covered_of_chunk_subset chunk_056_subset

end A343099

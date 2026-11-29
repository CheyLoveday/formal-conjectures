import A343099.ChunkSieve

namespace A343099

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem chunk_102_subset : chunkSurvivors 102 ⊆ sieve39n := by decide

theorem chunk_102_covered : ChunkCovered 102 :=
  covered_of_chunk_subset chunk_102_subset

end A343099

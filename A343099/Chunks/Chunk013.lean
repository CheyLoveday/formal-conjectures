import A343099.ChunkSieve

namespace A343099

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem chunk_013_subset : chunkSurvivors 13 ⊆ sieve39n := by decide

theorem chunk_013_covered : ChunkCovered 13 :=
  covered_of_chunk_subset chunk_013_subset

end A343099

import A343099.ChunkSieve

namespace A343099

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem chunk_109_subset : chunkSurvivors 109 ⊆ sieve39n := by decide

theorem chunk_109_covered : ChunkCovered 109 :=
  covered_of_chunk_subset chunk_109_subset

end A343099

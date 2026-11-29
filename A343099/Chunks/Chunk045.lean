import A343099.ChunkSieve

namespace A343099

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem chunk_045_subset : chunkSurvivors 45 ⊆ sieve39n := by decide

theorem chunk_045_covered : ChunkCovered 45 :=
  covered_of_chunk_subset chunk_045_subset

end A343099

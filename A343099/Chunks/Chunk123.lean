import A343099.ChunkSieve

namespace A343099

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem chunk_123_subset : chunkSurvivors 123 ⊆ sieve39n := by decide

theorem chunk_123_covered : ChunkCovered 123 :=
  covered_of_chunk_subset chunk_123_subset

end A343099

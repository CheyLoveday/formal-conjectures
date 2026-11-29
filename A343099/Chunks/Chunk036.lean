import A343099.ChunkSieve

namespace A343099

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem chunk_036_subset : chunkSurvivors 36 ⊆ sieve39n := by decide

theorem chunk_036_covered : ChunkCovered 36 :=
  covered_of_chunk_subset chunk_036_subset

end A343099

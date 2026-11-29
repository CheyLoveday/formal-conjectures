import A343099.ChunkSieve

namespace A343099

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem chunk_030_subset : chunkSurvivors 30 ⊆ sieve39n := by decide

theorem chunk_030_covered : ChunkCovered 30 :=
  covered_of_chunk_subset chunk_030_subset

end A343099
